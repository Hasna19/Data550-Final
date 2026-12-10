.PHONY: all install clean

all: CHD.pdf CHD.html

CHD.pdf: CHD.Rmd Data/framingham.csv
	Rscript -e "rmarkdown::render('CHD.Rmd', output_format = 'pdf_document')"

CHD.html: CHD.Rmd Data/framingham.csv
	Rscript -e "rmarkdown::render('CHD.Rmd', output_format = 'html_document')"

install:
	Rscript -e "renv::restore(prompt = FALSE)"

clean:
	rm -f CHD.pdf CHD.html
.PHONY: docker-report

docker-report:
	mkdir -p report
	@test -z "$$(ls -A report)" || { echo "Move the existing files out of report/ first."; exit 1; }
	docker run --rm --pull=always -v "$(CURDIR)/report:/home/rstudio/project/report" hasna1999/chd-report:latest
	test -s report/CHD.html

