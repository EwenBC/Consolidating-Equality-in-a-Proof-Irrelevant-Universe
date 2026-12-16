

all:
	$(MAKE) -C Examples
	$(MAKE) -C PropCanon
	$(MAKE) -C DecideConv
	$(MAKE) -C DecideConvTranspIrr

clean:
	$(MAKE) -C Examples clean
	$(MAKE) -C PropCanon clean
	$(MAKE) -C DecideConv clean
	$(MAKE) -C DecideConvTranspIrr clean