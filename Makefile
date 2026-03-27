PROJECTS = sai-objects sonic-internals

.PHONY: all clean $(PROJECTS)

all: $(PROJECTS)

$(PROJECTS):
	$(MAKE) -C $@ en

clean:
	for d in $(PROJECTS); do $(MAKE) -C $$d clean; done
