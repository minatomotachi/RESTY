import os
import yaml
import re

SOURCE_DIR = "pocs"
DEST_DIR = "pocs_sh"
HTTPIE_CMD = "./bin/httpie.exe"

def random_int(min_val, max_val):
    return "$(( $RANDOM % ({max_val} - {min_val}) + {min_val} ))"

def parse_set_vars(set_dict):
    lines = []
    if not set_dict: return lines, {}
    
    vars_map = {}
    for k, v in set_dict.items():
        if isinstance(v, str):
            match = re.match(r'randomInt\((\d+),\s*(\d+)\)', v)
            if match:
                mn, mx = match.groups()
                lines.append(f"{k}=$(( $RANDOM % ({mx} - {mn}) + {mn} ))")
                vars_map[k] = f"${k}"
                continue
        lines.append(f"{k}=\"{v}\"")
        vars_map[k] = f"${k}"
    return lines, vars_map

def replace_vars(text, vars_map):
    if not isinstance(text, str): return text
    for k, v in vars_map.items():
        text = text.replace(f"{{{{{k}}}}}", v)
    return text

def convert_poc(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        try:
            doc = yaml.safe_load(f)
        except Exception as e:
            print(f"Error parsing {filepath}: {e}")
            return

    filename = os.path.basename(filepath).replace('.yml', '.sh')
    out_path = os.path.join(DEST_DIR, filename)

    sh_lines = ["#!/bin/bash", f"# Converted from {filepath}", ""]
    
    vars_code, vars_map = parse_set_vars(doc.get('set', {}))
    sh_lines.extend(vars_code)
    sh_lines.append("")

    rules = doc.get('rules', {})
    sorted_rules = sorted(rules.keys(), key=lambda x: int(x[1:]) if isinstance(x, str) and x.startswith('r') and x[1:].isdigit() else float('inf'))

    for r_key in sorted_rules:
        rule = rules[r_key]
        req = rule.get('request', {})
        
        method = req.get('method', 'GET')
        path = replace_vars(req.get('path', '/'), vars_map)
        body = replace_vars(req.get('body', ''), vars_map)
        headers = req.get('headers', {})
        
        cmd = [HTTPIE_CMD, method]
        cmd.append(f"\"$1{path}\"")
        
        for hc_k, hc_v in headers.items():
            val = replace_vars(hc_v, vars_map)
            cmd.append(f"\"{hc_k}:{val}\"")
        
        if body:
            body_esc = body.replace('"', '\\"') 
            cmd.append(f"\"{body_esc}\"")

        sh_lines.append(f"echo \"Using {HTTPIE_CMD} to run rule {r_key}...\"")
        sh_lines.append(" ".join(cmd))
        sh_lines.append("")

    os.makedirs(DEST_DIR, exist_ok=True)
    
    with open(out_path, 'w', encoding='utf-8', newline='\n') as f:
        f.write("\n".join(sh_lines))
    
    print(f"Generated {out_path}")

def main():
    if not os.path.exists(SOURCE_DIR):
        print(f"Source directory {SOURCE_DIR} not found.")
        return

    files = [f for f in os.listdir(SOURCE_DIR) if f.endswith('.yml') or f.endswith('.yaml')]
    for f in files:
        convert_poc(os.path.join(SOURCE_DIR, f))

if __name__ == "__main__":
    main()
