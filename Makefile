## commands: show available commands (*)
commands:
	@grep -h -E '^##' $(MAKEFILE_LIST) \
	| sed -e 's/## //g' \
	| column -t -s ':'

## site: regenerate docs
site:
	pandoc README.md --standalone --include-in-header=inc.txt --output=docs/index.html
