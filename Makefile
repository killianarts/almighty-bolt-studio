.PHONY: deps run test compile-clean emacs-test emacs-smoke shots smoke

# ASDF looks only in this tree (the studio and vendored/), never in ~/common-lisp/.
SBCL = sbcl --noinform --non-interactive --no-sysinit --no-userinit
REGISTRY = --eval '(require :asdf)' \
	--eval '(asdf:initialize-source-registry (list :source-registry (list :tree (uiop:getcwd)) :ignore-inherited-configuration))'
SBCL_APP = sbcl --noinform --disable-debugger --no-sysinit --no-userinit

# almighty-bolt and the design system the studio is drawn in, almighty-bolt-almighty, in vendored/:
# the checkouts beside this one, if there are, so that a change to either is the studio's at once, or
# else clones. Then what the library needs, if it has not got it.
deps:
	mkdir -p vendored
	@for name in almighty-bolt almighty-bolt-almighty; do \
	  if [ -e vendored/$$name ]; then echo "vendored/$$name is there already."; \
	  elif [ -d ../$$name ]; then ln -s ../../$$name vendored/$$name; \
	  else git clone git@github.com:killianarts/$$name.git vendored/$$name || exit 1; fi; done
	@[ -e vendored/almighty-bolt/vendored/lisp-unit2 ] || $(MAKE) -C vendored/almighty-bolt third-party

# The studio in a window.
run:
	$(SBCL_APP) --load scripts/run.lisp

# The studio worked as a person would, in a context with no window, after compiling it without a
# warning.
test: compile-clean
	$(SBCL) $(REGISTRY) --eval '(asdf:test-system "almighty-bolt-studio")'
	$(MAKE) emacs-test

# The Emacs side of the bridge to the studio (emacs/almighty-bolt-studio.el), in real buffers, with
# ERT in a batch Emacs. Part of make test; skipped, saying so, where there is no emacs.
emacs-test:
	@if command -v emacs >/dev/null 2>&1; then \
	  emacs --batch -Q -L emacs -l emacs/almighty-bolt-studio-tests.el -f ert-run-tests-batch-and-exit; \
	else echo "The Emacs tests were skipped: there is no emacs on the PATH."; fi

# The bridge to Emacs end to end, over a real Sly: a Lisp with a Slynk server and a batch Emacs
# connected to it (emacs/smoke.lisp, emacs/smoke.el). SLY= is the directory of sly.el and slynk/,
# found in Doom's or package.el's place if not given. Skipped, saying why, without Emacs or Sly.
emacs-smoke:
	@out=$$(mktemp); \
	SLY="$(SLY)" $(SBCL_APP) $(REGISTRY) --load emacs/smoke.lisp > $$out 2>&1; \
	grep -e '^ok' -e '^FAIL' -e 'Emacs bridge check' $$out; \
	grep -q -e "The Emacs bridge check passed" -e "The Emacs bridge check was skipped" $$out && ! grep -q "^FAIL" $$out; status=$$?; rm -f $$out; exit $$status

compile-clean:
	$(SBCL) --load scripts/compile-clean.lisp

# The studio in each of its modes, in a dark window and a light one, drawn off-screen:
# make shots OUT=/tmp/shots/ (tmp/shots/ if not given).
shots:
	OUT=$(OUT) $(SBCL) --load scripts/shots.lisp

# The studio in a real window, read and worked through the system's accessibility API as VoiceOver
# does (UI Automation's client, as Narrator does, on Windows): the counter on the canvas at 100% and
# 200%, made again when its code is compiled, and a pane moved by its tab's menu (scripts/smoke.lisp).
# Judged by what it says, since AppKit's quit ends a process with code 0; skipped, saying why, where
# the process may not use that API. What it said is kept in tmp/smoke.log.
smoke:
	@mkdir -p tmp
	@$(SBCL_APP) $(REGISTRY) --load scripts/smoke.lisp > tmp/smoke.log 2>&1; \
	grep -v -e '^;' -e '^$$' tmp/smoke.log; \
	grep -q -e "The studio check passed" -e "The studio check was skipped" tmp/smoke.log && ! grep -q "FAIL" tmp/smoke.log
