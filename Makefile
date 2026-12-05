.PHONY: link unlink refresh lint check

# Link this checkout into herdr, so edits take effect on the next refresh.
link:
	herdr plugin link "$(CURDIR)"

unlink:
	herdr plugin unlink swmcc.spaces

refresh:
	herdr plugin action invoke swmcc.spaces.refresh

lint:
	shellcheck bin/*

check: lint
