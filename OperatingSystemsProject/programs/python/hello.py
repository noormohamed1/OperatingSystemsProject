#!/usr/bin/env python3
import platform, sys
def main():
    name=sys.argv[1] if len(sys.argv)>1 else 'Linux student'
    print(f'Hello, {name}!'); print(f'Python runtime: {platform.python_version()}'); print(f'Platform: {platform.system()} {platform.release()}'); return 0
if __name__=='__main__': raise SystemExit(main())
