.PHONY: setup pdf 

PDF := PDF/manual.pdf
DOCS := $(shell printf '%s\n' docs/*.md | sort -V)
ASSETS := $(wildcard docs/*/*.png)

setup:
	sudo apt update
	sudo apt install -y pandoc texlive-xetex fonts-noto-core fonts-noto-mono

pdf: $(PDF)

$(PDF): $(DOCS) $(ASSETS)
	mkdir -p PDF
	pandoc $(DOCS) \
		--from=markdown \
		--resource-path=.:docs \
		--pdf-engine=xelatex \
		--variable=mainfont:"Noto Sans" \
		--variable=monofont:"Noto Sans Mono" \
		--toc \
		--metadata=title:"CodeChef - учебник по Python" \
		-o $(PDF)


