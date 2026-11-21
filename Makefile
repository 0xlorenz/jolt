vc=valk

build:
	$(vc) build ./src -o jolt

release:
	$(vc) build ./src -o jolt --release

test:
	$(vc) build ./tests --test --run

lint:
	$(vc) build ./src --lint --deny-warnings
	$(vc) build ./tests --test --lint --deny-warnings

fmt:
	$(vc) fmt ./src
	$(vc) fmt ./tests

clean:
	rm -f ./jolt ./jolt.exe
	rm -rf ./debug

.PHONY: build release test lint fmt clean
