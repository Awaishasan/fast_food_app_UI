import os

def replace_in_file(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Replace class name
    content = content.replace("Order ", "OrderModel ")
    content = content.replace("Order(", "OrderModel(")
    content = content.replace("<Order>", "<OrderModel>")
    
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)

base_dir = r"e:\flutter projects\fast_food_shop_app\lib"
for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith('.dart'):
            replace_in_file(os.path.join(root, file))

print("Replacement complete.")
