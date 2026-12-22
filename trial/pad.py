import sys
path, count = sys.argv[1], sys.argv[2]
text = open(path).read()
at = text.index("local Block = require") if "local Block = require" in text else text.index("local Props = require")
text = text[:at] + f"local padding = {{}}\nfor index = 1, {count} do\n\tpadding[index] = {{ index }}\nend\n" + text[at:]
mark = "	createRuntime = RuntimeModule.createRuntime,\n"
assert text.count(mark) == 1
text = text.replace(mark, "	padding = padding,\n" + mark)
open(path, "w").write(text)
