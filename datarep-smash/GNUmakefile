PROGRAMS = smasher
ATTACKPROGRAMS = attackme attackme-unsafe
all: $(PROGRAMS) $(ATTACKPROGRAMS) smasher.asm

include ../common/rules.mk

%.o: %.cc $(BUILDSTAMP)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(DEPCFLAGS) $(O) -o $@ -c $<

$(PROGRAMS): \
%: %.o print_bytes.o
	$(CXX) $(CXXFLAGS) $(LDFLAGS) $(O) -o $@ $^

# `attackme-unsafe` disables sanitizers, stack protection, control-flow
# protection, and position independence so the return-to-libc attack works
UNSAFEFLAGS := -U_FORTIFY_SOURCE -fno-stack-protector -fcf-protection=none \
	$(if $(filter Linux,$(shell uname -s)),-no-pie,)

attackme.o: attackme.cc $(BUILDSTAMP)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(DEPCFLAGS) -O1 -o $@ -c $<

attackme-unsafe.o: attackme.cc $(BUILDSTAMP)
	$(CXX) $(CPPFLAGS) $(UNSAFEFLAGS) $(filter-out $(SANFLAGS),$(CXXFLAGS)) $(DEPCFLAGS) -O1 -o $@ -c $<

attackme: attackme.o
	$(CXX) $(CXXFLAGS) $(LDFLAGS) -O1 -o $@ $^

attackme-unsafe: attackme-unsafe.o
	$(CXX) $(UNSAFEFLAGS) $(filter-out $(SANFLAGS),$(CXXFLAGS)) $(LDFLAGS) -O1 -o $@ $^

smasher.asm: smasher ../common/stripasm.pl
	objdump --disassemble=main --disassemble=_Z11string_hashPKc --disassemble=_Z8surprisev $< > $@
	objdump -d $< > $@
	$(call cleanasm,$@)
	perl ../common/stripasm.pl $@ main string_hash surprise

clean:
	rm -rf $(PROGRAMS) $(ATTACKPROGRAMS) *.o $(DEPSDIR)

.PHONY: all clean
