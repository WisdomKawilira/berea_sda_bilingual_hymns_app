import os
import json

def check_json_files():
    hymn_dir = "assets/hymns/"
    for filename in os.listdir(hymn_dir):
        if filename.endswith(".json"):
            filepath = os.path.join(hymn_dir, filename)
            try:
                with open(filepath, 'r') as f:
                    content = f.read().strip()
                    if not content:
                        print(f"{filename}: EMPTY - creating basic structure")
                        with open(filepath, 'w') as fw:
                            fw.write('[]')
                    else:
                        json.loads(content)
                        print(f"{filename}: ✅ Valid JSON")
            except json.JSONDecodeError as e:
                print(f"{filename}: ❌ Invalid JSON - {e}")
                # Create basic structure
                with open(filepath, 'w') as fw:
                    fw.write('[]')
            except Exception as e:
                print(f"{filename}: ❌ Error - {e}")

if __name__ == "__main__":
    check_json_files()
