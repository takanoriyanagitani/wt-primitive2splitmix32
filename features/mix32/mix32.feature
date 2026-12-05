Feature: Integer to hash(splitmix32)

	Scenario Outline: Converts the integer
		Given the WASM module is instantiated
		When I call the exported function "mix32" with "<arg1>"
		Then the result should be "<expected>"

		Examples:
			| arg1       | expected   |
			| 0x00000000 | 0x92ca2f0e |
			| 0x00000001 | 0x96a0f96b |
			| 0x00000002 | 0xb4421bbb |
			| 0x00000003 | 0xed81ded3 |
			| 0x61c88647 | 0x00000000 |
			| 0x61c88648 | 0x514e28b7 |
			| 0x61c88649 | 0x30f4c306 |
			| 0x61c8864a | 0x85f0b427 |
			| 0x92ca2f0e | 0xd3d29f24 |
			| 0xffffffff | 0x36deb503 |
