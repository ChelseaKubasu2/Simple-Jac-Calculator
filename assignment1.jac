import from byllm { Model }

# model instance
glob llm = Model(model_name="gpt-4o");

# Define possible operations
enum Operation {
    ADD,
    SUBTRACT,
    MULTIPLY,
    DIVIDE
}

# calculator function
def calculate(num1: float, num2: float, op: Operation) -> float by llm();

with entry {
    # Sample inputs
    num1 = 10;
    num2 = 5;
    op = Operation.ADD;
    
    result = calculate(num1, num2, op);
    
    print(f"Result of {op} between {num1} and {num2} is {result}");
}