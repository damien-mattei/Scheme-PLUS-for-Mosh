# Scheme+ for Mosh
#
# make       : checks Mosh and loads all the libraries of Scheme+ : Mosh compiles a library when it is loaded for the first time and
#              keeps it , the ones of the parsers in compiled/.mosh , the ones of the programs in ~/.mosh ; a library that is
#              changed is compiled again by itself. Mosh looks first in the current directory : the libraries of the parsers are
#              compiled twice , for this directory (./) and for the other ones
# make test  : the tests (tests/run-tests.sh) : each test converted , then run ; then the test suite of the sweet-expression
#              reader ; the known differences of Mosh are counted apart (tests/mosh-differences.scm)
# make examples : converts the examples (examples/Makefile)
# make clean : removes what make , the tests and the examples wrote here (not ~/.mosh)
#
# A program in Scheme+ (curly infix) is converted by the parser (SRFI 105) , a script that runs mosh :
#   ./curly-infix2prefix4mosh program+.scm > program.sps
# and a program in sweet-expressions (SRFI 110) by ./sweet-infix2prefix4mosh program-sweet+.scm > program.sps
# A converted program is run by :
#   ./mosh+ program.sps
#
# MOSH is the Mosh to use , version 0.2.9-rc1 or later (make MOSH=/path/to/mosh) : by default the one of the previous make (written in
# .mosh , where all the scripts find it) , else mosh

MOSH ?= $(or $(shell cat .mosh 2>/dev/null),mosh)
unexport MOSH

all: .mosh
	@mkdir -p compiled
	@echo "the libraries of the parsers , in compiled/.mosh"
	@cd compiled && HOME=$(CURDIR)/compiled ../mosh+ ../tools/all-libraries.sps < /dev/null > /dev/null
	@HOME=$(CURDIR)/compiled ./mosh+ tools/all-libraries.sps < /dev/null > /dev/null
	@for p in curly sweet; do HOME=$(CURDIR)/compiled ./mosh+ $$p-infix2prefix4mosh.sps --help < /dev/null > /dev/null || exit 1; done
	@echo "the libraries of the programs , in ~/.mosh"
	@cd compiled && ../mosh+ ../tools/all-libraries.sps < /dev/null

# the version checked , then the full path of MOSH , for the next make and the scripts
.mosh: FORCE
	@tools/find-mosh.sh $(MOSH)

test: all
	tests/run-tests.sh

examples: all
	$(MAKE) -C examples

clean:
	rm -rf compiled tests/.out examples/output_files_directory examples/benchmarks/.bench examples/benchmarks/r7rs/.bench
	rm -f .mosh

FORCE:

.PHONY: all test examples clean FORCE
