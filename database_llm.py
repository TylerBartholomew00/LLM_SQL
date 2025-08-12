import re
import getpass
import paramiko
from llama_cpp import Llama

ILAB_HOST = "basic.cs.rutgers.edu"
ILAB_SCRIPT = "/common/home/fak41/CS336/ilab_script.py"
MODEL_PATH = "Phi-3.5-mini-instruct-Q4_K_M.gguf"


def extract_sql_query(llm_response):
    print(f"LLM Response: {llm_response}")
    match = re.search(r"```sql\s*(SELECT.*?)\s*```", llm_response, re.DOTALL | re.IGNORECASE)
    if match:
        x = re.sub(r'\n+', ' ', match.group(1))
        # return x.strip()
        return x.strip()
    
    match = re.search(r"(SELECT.*?)(;|\Z)", llm_response, re.DOTALL | re.IGNORECASE)
    if match:
        x = re.sub(r'\n+', ' ', match.group(1))
        # return x.strip()
        return x.strip()

    return llm_response.strip()





def execute_remote_query(query, username, password):
    """Execute query on ILAB via SSH using stdin to pass the query"""
    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

    try:
        print("Connecting to ILAB...")
        client.connect(ILAB_HOST, username=username, password=password)

        # Run the script without passing the query as an argument
        command = f'python3 {ILAB_SCRIPT}'

        print("Executing query...")
        stdin, stdout, stderr = client.exec_command(command)

        # Send the query via stdin
        #Extra Credit
        stdin.write(query + "\n")
        stdin.flush()
        stdin.channel.shutdown_write()

        result = stdout.read().decode()
        error = stderr.read().decode()

        if error:
            print(f"Error: {error}")

        return result

    finally:
        client.close()


def load_schema():
    with open("db.sql", "r") as f:
        return f.read()


def setup_llm():
    print("Loading local LLM...")
    llm = Llama(
        model_path=MODEL_PATH,
        n_ctx=2150,
        n_threads=4,
        n_gpu_layers=24,
    )

    def call_llm(prompt, max_tokens=200, stop=None, echo=False):
        result = llm(
            prompt,
            max_tokens=max_tokens,
            stop=stop,
            echo=echo
        )
        print(f"LLM Result: {result}")
        return {
            "choices": [{
                "text": result["choices"][0]["text"]
            }]
        }

    return call_llm


def create_prompt(schema, question):
    return f"""Write a SQL query in response to
the following schema and question"
Schema:{schema}
Question:{question}
Return only the SQL query, nothing else.
```sql
"""


def main():
    username = input("Enter your Rutgers NetID: ")
    password = getpass.getpass("Enter your Rutgers password: ")

    
    schema = load_schema()
    llm = setup_llm()
    
    print("\nNatural Language SQL Query System")
    print("Type 'exit' to quit\n")
    
    while True:
        question = input("\nEnter your question: ")
        
        if question.lower() == "exit":
            print("Exiting...")
            break
        
        prompt = create_prompt(schema, question)
        print("Generating SQL query...")
        
        response = llm(
            prompt,
            max_tokens=200,
            stop=["```"],
            echo=False
        )
        
        llm_output = response["choices"][0]["text"]
        sql_query = extract_sql_query(llm_output)
        
        print(f"\nGenerated SQL query:\n{sql_query}\n")
        result = execute_remote_query(sql_query, username, password)
        
        print("\nQuery Result:")
        print(result)


if __name__ == "__main__":
    main()
