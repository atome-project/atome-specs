# SPDX-License-Identifier: MIT
.PHONY: build physics numerics clean check-all

build: physics numerics

physics:
	mkdir -p export
	typst compile --root . atome-spec-01-physics.typ export/atome-spec-01-physics.pdf

numerics:
	mkdir -p export
	typst compile --root . atome-spec-02-numerics.typ export/atome-spec-02-numerics.pdf

clean:
	rm -rf export

check-all: build
