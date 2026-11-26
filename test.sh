TEST_NAME=gothi-tiny
need_pkg gothi-tiny
ok manifest test -f /opt/gothi/modules/tiny/module.json
ok script-is-executable test -x /opt/gothi/modules/tiny/ask-tiny
contains module-found "Ask the dolphin (ask)" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
contains no-failures "0 failed" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
# the wrapper, as the user: a question in the environment variable, only the answer on the output
q() { su user -c "GOTHI_INPUT=\"$1\" /opt/gothi/modules/tiny/ask-tiny"; }
contains answer-paris "Paris" q "what is the capital of france"
contains answer-sum "12" q "what is 7 plus 5"
contains empty-question "Ask me something" q ""
no_banner() { q "what is 7 plus 5" | grep -q -E "Ready:|Goodbye|letters in"; [ $? -ne 0 ] && echo clean; }
contains answer-is-clean "clean" no_banner
# the scene of gothi, the whole way: type, Enter, the answer arrives (no display needed)
scene() { PYTHONPATH=/opt/gothi/lib su user -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -c "
from gothi import modules, keys
from gothi.ui import Gothi
mods, errs = modules.discover([\"/opt/gothi/modules\"])
m = [x for x in mods if x.id == \"tiny\"][0]
sc = modules.Ask(m, spawn=lambda f: f())
g = Gothi(sc)
g.text(\"what is 7 plus 5\"); g.key(keys.OK)
print(\"answer:\", sc.answer.strip())"'; }
contains scene-answers "answer: 7 plus 5 is 12" scene
summary
