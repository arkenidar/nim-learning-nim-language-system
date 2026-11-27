# Makefile — build and run the Nim learning examples (stages 1–9).
#
#   make all              compile & run every lesson
#   make check            compile-only check of every file (incl. helpers)
#   make run FILE=...     compile & run one file
#   make clean            remove compiled binaries (bin/)

NIM ?= nim

LESSONS := \
    stage1/hello.nim stage1/variables.nim stage1/strings.nim \
    stage2/control_flow.nim stage2/loops.nim \
    stage3/tuples.nim stage3/arrays_sequences.nim stage3/enums_sets.nim \
    stage3/objects.nim stage3/collections.nim \
    stage4/procs.nim stage4/returns.nim stage4/generics.nim \
    stage5/type_aliases.nim stage5/inheritance.nim stage5/case_objects.nim \
    stage6/refs_pointers.nim \
    stage7/modules.nim stage7/errors.nim stage7/options.nim \
    stage8/templates.nim stage8/macros.nim \
    stage9/files.nim stage9/async.nim

SOURCES := $(LESSONS) stage7/mymath.nim

.PHONY: all check run clean

all: check
	@for f in $(LESSONS); do \
		echo "=== $$f ==="; \
		$(NIM) c -r --hints:off --warnings:off "$$f" || exit 1; \
	done

check:
	@for f in $(SOURCES); do \
		$(NIM) c --hints:off "$$f" || exit 1; \
	done
	@echo "All files compile cleanly."

run:
	@$(NIM) c -r --hints:off --warnings:off "$(FILE)"

clean:
	rm -rf bin
