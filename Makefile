.PHONY: install test test-headless test-visible smoke negative critical checkout dryrun clean

RESULTS_DIR ?= results

install:
	pip install -r requirements.txt

test:
	robot --outputdir $(RESULTS_DIR) --variable HEADLESS:true tests

test-headless:
	robot --outputdir $(RESULTS_DIR) --variable HEADLESS:true tests

test-visible:
	robot --outputdir $(RESULTS_DIR) --variable HEADLESS:false tests

smoke:
	robot --outputdir $(RESULTS_DIR) --variable HEADLESS:true --include smoke tests

negative:
	robot --outputdir $(RESULTS_DIR) --variable HEADLESS:true --include negative tests

critical:
	robot --outputdir $(RESULTS_DIR) --variable HEADLESS:true --include critical-path tests

checkout:
	robot --outputdir $(RESULTS_DIR) --variable HEADLESS:true tests/checkout.robot

dryrun:
	robot --dryrun --outputdir $(RESULTS_DIR) tests

clean:
	rm -f $(RESULTS_DIR)/output.xml $(RESULTS_DIR)/log.html $(RESULTS_DIR)/report.html $(RESULTS_DIR)/*.png
