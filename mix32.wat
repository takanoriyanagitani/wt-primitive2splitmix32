(module

	(func $mix32 (export "mix32") (param $state i32) (result i32)
		local.get 0
		i32.const 0x9e37_79b9
		i32.add
		local.tee 0

		i32.const 16 i32.shr_u
		local.get 0
		i32.xor
		i32.const 0x85eb_ca6b
		i32.mul
		local.tee 0

		i32.const 13 i32.shr_u
		local.get 0
		i32.xor
		i32.const 0xc2b2_ae35
		i32.mul
		local.tee 0

		i32.const 16 i32.shr_u
		local.get 0
		i32.xor
	)

)
