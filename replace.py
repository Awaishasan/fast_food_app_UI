import os

def replace_in_file(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Replace imports
    content = content.replace("import '../models/product_model.dart';", "import '../models/food_model.dart';")
    content = content.replace("import '../../models/product_model.dart';", "import '../../models/food_model.dart';")
    
    # Replace class name
    content = content.replace("Product ", "FoodModel ")
    content = content.replace("Product(", "FoodModel(")
    content = content.replace("<Product>", "<FoodModel>")
    content = content.replace("Product,", "FoodModel,")
    content = content.replace("Product.", "FoodModel.")
    content = content.replace("Product p", "FoodModel p")
    
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)

base_dir = r"e:\flutter projects\fast_food_shop_app\lib"
for root, dirs, files in os.walk(base_dir):
    for file in files:
        if file.endswith('.dart'):
            replace_in_file(os.path.join(root, file))

print("Replacement complete.")
