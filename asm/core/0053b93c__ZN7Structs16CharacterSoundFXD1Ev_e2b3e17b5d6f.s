/* _ZN7Structs16CharacterSoundFXD1Ev
 * Structs::CharacterSoundFX::~CharacterSoundFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33791
 * Address: 0x0053b93c  Size: 0x724
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33791
 * Status: analysis listing
 */

0053b93c <_ZN7Structs16CharacterSoundFXD1Ev>:
  53b93c:	e92d4070 	push	{r4, r5, r6, lr}
  53b940:	e1a04000 	mov	r4, r0
  53b944:	e5900174 	ldr	r0, [r0, #372]
  53b948:	e24ddf56 	sub	sp, sp, #344	; 0x158
  53b94c:	e28d1f55 	add	r1, sp, #340	; 0x154
  53b950:	e240000c 	sub	r0, r0, #12	; 0xc
  53b954:	ebfb25c1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b958:	e5940170 	ldr	r0, [r4, #368]
  53b95c:	e28d1e15 	add	r1, sp, #336	; 0x150
  53b960:	e240000c 	sub	r0, r0, #12	; 0xc
  53b964:	ebfb25bd 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b968:	e594016c 	ldr	r0, [r4, #364]
  53b96c:	e28d1f53 	add	r1, sp, #332	; 0x14c
  53b970:	e240000c 	sub	r0, r0, #12	; 0xc
  53b974:	ebfb25b9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b978:	e5940168 	ldr	r0, [r4, #360]
  53b97c:	e28d1f52 	add	r1, sp, #328	; 0x148
  53b980:	e240000c 	sub	r0, r0, #12	; 0xc
  53b984:	ebfb25b5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b988:	e5940164 	ldr	r0, [r4, #356]
  53b98c:	e28d1f51 	add	r1, sp, #324	; 0x144
  53b990:	e240000c 	sub	r0, r0, #12	; 0xc
  53b994:	ebfb25b1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b998:	e5940160 	ldr	r0, [r4, #352]
  53b99c:	e28d1d05 	add	r1, sp, #320	; 0x140
  53b9a0:	e240000c 	sub	r0, r0, #12	; 0xc
  53b9a4:	ebfb25ad 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b9a8:	e594015c 	ldr	r0, [r4, #348]
  53b9ac:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  53b9b0:	e240000c 	sub	r0, r0, #12	; 0xc
  53b9b4:	ebfb25a9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b9b8:	e5940158 	ldr	r0, [r4, #344]
  53b9bc:	e28d1f4e 	add	r1, sp, #312	; 0x138
  53b9c0:	e240000c 	sub	r0, r0, #12	; 0xc
  53b9c4:	ebfb25a5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b9c8:	e5940154 	ldr	r0, [r4, #340]
  53b9cc:	e28d1f4d 	add	r1, sp, #308	; 0x134
  53b9d0:	e240000c 	sub	r0, r0, #12	; 0xc
  53b9d4:	ebfb25a1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53b9d8:	e5946150 	ldr	r6, [r4, #336]
  53b9dc:	e59f3678 	ldr	r3, [pc, #1656]	; 53c05c <_ZN7Structs16CharacterSoundFXD1Ev+0x720>
  53b9e0:	e246600c 	sub	r6, r6, #12	; 0xc
  53b9e4:	e79f5003 	ldr	r5, [pc, r3]
  53b9e8:	e1560005 	cmp	r6, r5
  53b9ec:	1a000152 	bne	53bf3c <_ZN7Structs16CharacterSoundFXD1Ev+0x600>
  53b9f0:	e594614c 	ldr	r6, [r4, #332]
  53b9f4:	e246600c 	sub	r6, r6, #12	; 0xc
  53b9f8:	e1560005 	cmp	r6, r5
  53b9fc:	1a00018d 	bne	53c038 <_ZN7Structs16CharacterSoundFXD1Ev+0x6fc>
  53ba00:	e5946148 	ldr	r6, [r4, #328]
  53ba04:	e246600c 	sub	r6, r6, #12	; 0xc
  53ba08:	e1560005 	cmp	r6, r5
  53ba0c:	1a000180 	bne	53c014 <_ZN7Structs16CharacterSoundFXD1Ev+0x6d8>
  53ba10:	e5946144 	ldr	r6, [r4, #324]
  53ba14:	e246600c 	sub	r6, r6, #12	; 0xc
  53ba18:	e1560005 	cmp	r6, r5
  53ba1c:	1a000173 	bne	53bff0 <_ZN7Structs16CharacterSoundFXD1Ev+0x6b4>
  53ba20:	e5946140 	ldr	r6, [r4, #320]
  53ba24:	e246600c 	sub	r6, r6, #12	; 0xc
  53ba28:	e1560005 	cmp	r6, r5
  53ba2c:	1a000166 	bne	53bfcc <_ZN7Structs16CharacterSoundFXD1Ev+0x690>
  53ba30:	e594613c 	ldr	r6, [r4, #316]
  53ba34:	e246600c 	sub	r6, r6, #12	; 0xc
  53ba38:	e1560005 	cmp	r6, r5
  53ba3c:	1a000159 	bne	53bfa8 <_ZN7Structs16CharacterSoundFXD1Ev+0x66c>
  53ba40:	e5946138 	ldr	r6, [r4, #312]
  53ba44:	e246600c 	sub	r6, r6, #12	; 0xc
  53ba48:	e1560005 	cmp	r6, r5
  53ba4c:	1a00014c 	bne	53bf84 <_ZN7Structs16CharacterSoundFXD1Ev+0x648>
  53ba50:	e5946134 	ldr	r6, [r4, #308]
  53ba54:	e246600c 	sub	r6, r6, #12	; 0xc
  53ba58:	e1560005 	cmp	r6, r5
  53ba5c:	1a00013f 	bne	53bf60 <_ZN7Structs16CharacterSoundFXD1Ev+0x624>
  53ba60:	e5940130 	ldr	r0, [r4, #304]
  53ba64:	e28d1e13 	add	r1, sp, #304	; 0x130
  53ba68:	e240000c 	sub	r0, r0, #12	; 0xc
  53ba6c:	ebfb257b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53ba70:	e594012c 	ldr	r0, [r4, #300]
  53ba74:	e28d1f4b 	add	r1, sp, #300	; 0x12c
  53ba78:	e240000c 	sub	r0, r0, #12	; 0xc
  53ba7c:	ebfb2577 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53ba80:	e5940128 	ldr	r0, [r4, #296]
  53ba84:	e28d1f4a 	add	r1, sp, #296	; 0x128
  53ba88:	e240000c 	sub	r0, r0, #12	; 0xc
  53ba8c:	ebfb2573 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53ba90:	e5940124 	ldr	r0, [r4, #292]
  53ba94:	e28d1f49 	add	r1, sp, #292	; 0x124
  53ba98:	e240000c 	sub	r0, r0, #12	; 0xc
  53ba9c:	ebfb256f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53baa0:	e5940120 	ldr	r0, [r4, #288]
  53baa4:	e28d1e12 	add	r1, sp, #288	; 0x120
  53baa8:	e240000c 	sub	r0, r0, #12	; 0xc
  53baac:	ebfb256b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bab0:	e594011c 	ldr	r0, [r4, #284]
  53bab4:	e28d1f47 	add	r1, sp, #284	; 0x11c
  53bab8:	e240000c 	sub	r0, r0, #12	; 0xc
  53babc:	ebfb2567 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bac0:	e5940118 	ldr	r0, [r4, #280]
  53bac4:	e28d1f46 	add	r1, sp, #280	; 0x118
  53bac8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bacc:	ebfb2563 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bad0:	e5940114 	ldr	r0, [r4, #276]
  53bad4:	e28d1f45 	add	r1, sp, #276	; 0x114
  53bad8:	e240000c 	sub	r0, r0, #12	; 0xc
  53badc:	ebfb255f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bae0:	e5940110 	ldr	r0, [r4, #272]
  53bae4:	e28d1e11 	add	r1, sp, #272	; 0x110
  53bae8:	e240000c 	sub	r0, r0, #12	; 0xc
  53baec:	ebfb255b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53baf0:	e594010c 	ldr	r0, [r4, #268]
  53baf4:	e28d1f43 	add	r1, sp, #268	; 0x10c
  53baf8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bafc:	ebfb2557 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb00:	e5940108 	ldr	r0, [r4, #264]
  53bb04:	e28d1f42 	add	r1, sp, #264	; 0x108
  53bb08:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb0c:	ebfb2553 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb10:	e5940104 	ldr	r0, [r4, #260]
  53bb14:	e28d1f41 	add	r1, sp, #260	; 0x104
  53bb18:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb1c:	ebfb254f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb20:	e5940100 	ldr	r0, [r4, #256]
  53bb24:	e28d1c01 	add	r1, sp, #256	; 0x100
  53bb28:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb2c:	ebfb254b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb30:	e59400fc 	ldr	r0, [r4, #252]
  53bb34:	e28d10fc 	add	r1, sp, #252	; 0xfc
  53bb38:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb3c:	ebfb2547 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb40:	e59400f8 	ldr	r0, [r4, #248]
  53bb44:	e28d10f8 	add	r1, sp, #248	; 0xf8
  53bb48:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb4c:	ebfb2543 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb50:	e59400f4 	ldr	r0, [r4, #244]
  53bb54:	e28d10f4 	add	r1, sp, #244	; 0xf4
  53bb58:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb5c:	ebfb253f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb60:	e59400f0 	ldr	r0, [r4, #240]
  53bb64:	e28d10f0 	add	r1, sp, #240	; 0xf0
  53bb68:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb6c:	ebfb253b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb70:	e59400ec 	ldr	r0, [r4, #236]
  53bb74:	e28d10ec 	add	r1, sp, #236	; 0xec
  53bb78:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb7c:	ebfb2537 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb80:	e59400e8 	ldr	r0, [r4, #232]
  53bb84:	e28d10e8 	add	r1, sp, #232	; 0xe8
  53bb88:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb8c:	ebfb2533 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bb90:	e59400e4 	ldr	r0, [r4, #228]
  53bb94:	e28d10e4 	add	r1, sp, #228	; 0xe4
  53bb98:	e240000c 	sub	r0, r0, #12	; 0xc
  53bb9c:	ebfb252f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bba0:	e59400e0 	ldr	r0, [r4, #224]
  53bba4:	e28d10e0 	add	r1, sp, #224	; 0xe0
  53bba8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bbac:	ebfb252b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bbb0:	e59400dc 	ldr	r0, [r4, #220]
  53bbb4:	e28d10dc 	add	r1, sp, #220	; 0xdc
  53bbb8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bbbc:	ebfb2527 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bbc0:	e59400d8 	ldr	r0, [r4, #216]
  53bbc4:	e28d10d8 	add	r1, sp, #216	; 0xd8
  53bbc8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bbcc:	ebfb2523 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bbd0:	e59400d4 	ldr	r0, [r4, #212]
  53bbd4:	e28d10d4 	add	r1, sp, #212	; 0xd4
  53bbd8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bbdc:	ebfb251f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bbe0:	e59400d0 	ldr	r0, [r4, #208]
  53bbe4:	e28d10d0 	add	r1, sp, #208	; 0xd0
  53bbe8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bbec:	ebfb251b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bbf0:	e59400cc 	ldr	r0, [r4, #204]
  53bbf4:	e28d10cc 	add	r1, sp, #204	; 0xcc
  53bbf8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bbfc:	ebfb2517 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc00:	e59400c8 	ldr	r0, [r4, #200]
  53bc04:	e28d10c8 	add	r1, sp, #200	; 0xc8
  53bc08:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc0c:	ebfb2513 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc10:	e59400c4 	ldr	r0, [r4, #196]
  53bc14:	e28d10c4 	add	r1, sp, #196	; 0xc4
  53bc18:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc1c:	ebfb250f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc20:	e59400c0 	ldr	r0, [r4, #192]
  53bc24:	e28d10c0 	add	r1, sp, #192	; 0xc0
  53bc28:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc2c:	ebfb250b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc30:	e59400bc 	ldr	r0, [r4, #188]
  53bc34:	e28d10bc 	add	r1, sp, #188	; 0xbc
  53bc38:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc3c:	ebfb2507 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc40:	e59400b8 	ldr	r0, [r4, #184]
  53bc44:	e28d10b8 	add	r1, sp, #184	; 0xb8
  53bc48:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc4c:	ebfb2503 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc50:	e59400b4 	ldr	r0, [r4, #180]
  53bc54:	e28d10b4 	add	r1, sp, #180	; 0xb4
  53bc58:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc5c:	ebfb24ff 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc60:	e59400b0 	ldr	r0, [r4, #176]
  53bc64:	e28d10b0 	add	r1, sp, #176	; 0xb0
  53bc68:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc6c:	ebfb24fb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc70:	e59400ac 	ldr	r0, [r4, #172]
  53bc74:	e28d10ac 	add	r1, sp, #172	; 0xac
  53bc78:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc7c:	ebfb24f7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc80:	e59400a8 	ldr	r0, [r4, #168]
  53bc84:	e28d10a8 	add	r1, sp, #168	; 0xa8
  53bc88:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc8c:	ebfb24f3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bc90:	e59400a4 	ldr	r0, [r4, #164]
  53bc94:	e28d10a4 	add	r1, sp, #164	; 0xa4
  53bc98:	e240000c 	sub	r0, r0, #12	; 0xc
  53bc9c:	ebfb24ef 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bca0:	e59400a0 	ldr	r0, [r4, #160]
  53bca4:	e28d10a0 	add	r1, sp, #160	; 0xa0
  53bca8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bcac:	ebfb24eb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bcb0:	e594009c 	ldr	r0, [r4, #156]
  53bcb4:	e28d109c 	add	r1, sp, #156	; 0x9c
  53bcb8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bcbc:	ebfb24e7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bcc0:	e5940098 	ldr	r0, [r4, #152]
  53bcc4:	e28d1098 	add	r1, sp, #152	; 0x98
  53bcc8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bccc:	ebfb24e3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bcd0:	e5940094 	ldr	r0, [r4, #148]
  53bcd4:	e28d1094 	add	r1, sp, #148	; 0x94
  53bcd8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bcdc:	ebfb24df 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bce0:	e5940090 	ldr	r0, [r4, #144]
  53bce4:	e28d1090 	add	r1, sp, #144	; 0x90
  53bce8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bcec:	ebfb24db 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bcf0:	e594008c 	ldr	r0, [r4, #140]
  53bcf4:	e28d108c 	add	r1, sp, #140	; 0x8c
  53bcf8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bcfc:	ebfb24d7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd00:	e5940088 	ldr	r0, [r4, #136]
  53bd04:	e28d1088 	add	r1, sp, #136	; 0x88
  53bd08:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd0c:	ebfb24d3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd10:	e5940084 	ldr	r0, [r4, #132]
  53bd14:	e28d1084 	add	r1, sp, #132	; 0x84
  53bd18:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd1c:	ebfb24cf 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd20:	e5940080 	ldr	r0, [r4, #128]
  53bd24:	e28d1080 	add	r1, sp, #128	; 0x80
  53bd28:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd2c:	ebfb24cb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd30:	e594007c 	ldr	r0, [r4, #124]
  53bd34:	e28d107c 	add	r1, sp, #124	; 0x7c
  53bd38:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd3c:	ebfb24c7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd40:	e5940078 	ldr	r0, [r4, #120]
  53bd44:	e28d1078 	add	r1, sp, #120	; 0x78
  53bd48:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd4c:	ebfb24c3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd50:	e5940074 	ldr	r0, [r4, #116]
  53bd54:	e28d1074 	add	r1, sp, #116	; 0x74
  53bd58:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd5c:	ebfb24bf 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd60:	e5940070 	ldr	r0, [r4, #112]
  53bd64:	e28d1070 	add	r1, sp, #112	; 0x70
  53bd68:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd6c:	ebfb24bb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd70:	e594006c 	ldr	r0, [r4, #108]
  53bd74:	e28d106c 	add	r1, sp, #108	; 0x6c
  53bd78:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd7c:	ebfb24b7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd80:	e5940068 	ldr	r0, [r4, #104]
  53bd84:	e28d1068 	add	r1, sp, #104	; 0x68
  53bd88:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd8c:	ebfb24b3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bd90:	e5940064 	ldr	r0, [r4, #100]
  53bd94:	e28d1064 	add	r1, sp, #100	; 0x64
  53bd98:	e240000c 	sub	r0, r0, #12	; 0xc
  53bd9c:	ebfb24af 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bda0:	e5940060 	ldr	r0, [r4, #96]
  53bda4:	e28d1060 	add	r1, sp, #96	; 0x60
  53bda8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bdac:	ebfb24ab 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bdb0:	e594005c 	ldr	r0, [r4, #92]
  53bdb4:	e28d105c 	add	r1, sp, #92	; 0x5c
  53bdb8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bdbc:	ebfb24a7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bdc0:	e5940058 	ldr	r0, [r4, #88]
  53bdc4:	e28d1058 	add	r1, sp, #88	; 0x58
  53bdc8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bdcc:	ebfb24a3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bdd0:	e5940054 	ldr	r0, [r4, #84]
  53bdd4:	e28d1054 	add	r1, sp, #84	; 0x54
  53bdd8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bddc:	ebfb249f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bde0:	e5940050 	ldr	r0, [r4, #80]
  53bde4:	e28d1050 	add	r1, sp, #80	; 0x50
  53bde8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bdec:	ebfb249b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bdf0:	e594004c 	ldr	r0, [r4, #76]
  53bdf4:	e28d104c 	add	r1, sp, #76	; 0x4c
  53bdf8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bdfc:	ebfb2497 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be00:	e5940048 	ldr	r0, [r4, #72]
  53be04:	e28d1048 	add	r1, sp, #72	; 0x48
  53be08:	e240000c 	sub	r0, r0, #12	; 0xc
  53be0c:	ebfb2493 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be10:	e5940044 	ldr	r0, [r4, #68]
  53be14:	e28d1044 	add	r1, sp, #68	; 0x44
  53be18:	e240000c 	sub	r0, r0, #12	; 0xc
  53be1c:	ebfb248f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be20:	e5940040 	ldr	r0, [r4, #64]
  53be24:	e28d1040 	add	r1, sp, #64	; 0x40
  53be28:	e240000c 	sub	r0, r0, #12	; 0xc
  53be2c:	ebfb248b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be30:	e594003c 	ldr	r0, [r4, #60]
  53be34:	e28d103c 	add	r1, sp, #60	; 0x3c
  53be38:	e240000c 	sub	r0, r0, #12	; 0xc
  53be3c:	ebfb2487 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be40:	e5940038 	ldr	r0, [r4, #56]
  53be44:	e28d1038 	add	r1, sp, #56	; 0x38
  53be48:	e240000c 	sub	r0, r0, #12	; 0xc
  53be4c:	ebfb2483 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be50:	e5940034 	ldr	r0, [r4, #52]
  53be54:	e28d1034 	add	r1, sp, #52	; 0x34
  53be58:	e240000c 	sub	r0, r0, #12	; 0xc
  53be5c:	ebfb247f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be60:	e5940030 	ldr	r0, [r4, #48]
  53be64:	e28d1030 	add	r1, sp, #48	; 0x30
  53be68:	e240000c 	sub	r0, r0, #12	; 0xc
  53be6c:	ebfb247b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be70:	e594002c 	ldr	r0, [r4, #44]
  53be74:	e28d102c 	add	r1, sp, #44	; 0x2c
  53be78:	e240000c 	sub	r0, r0, #12	; 0xc
  53be7c:	ebfb2477 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be80:	e5940028 	ldr	r0, [r4, #40]
  53be84:	e28d1028 	add	r1, sp, #40	; 0x28
  53be88:	e240000c 	sub	r0, r0, #12	; 0xc
  53be8c:	ebfb2473 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53be90:	e5940024 	ldr	r0, [r4, #36]
  53be94:	e28d1024 	add	r1, sp, #36	; 0x24
  53be98:	e240000c 	sub	r0, r0, #12	; 0xc
  53be9c:	ebfb246f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bea0:	e5940020 	ldr	r0, [r4, #32]
  53bea4:	e28d1020 	add	r1, sp, #32	; 0x20
  53bea8:	e240000c 	sub	r0, r0, #12	; 0xc
  53beac:	ebfb246b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53beb0:	e594001c 	ldr	r0, [r4, #28]
  53beb4:	e28d101c 	add	r1, sp, #28	; 0x1c
  53beb8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bebc:	ebfb2467 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bec0:	e5940018 	ldr	r0, [r4, #24]
  53bec4:	e28d1018 	add	r1, sp, #24	; 0x18
  53bec8:	e240000c 	sub	r0, r0, #12	; 0xc
  53becc:	ebfb2463 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bed0:	e5940014 	ldr	r0, [r4, #20]
  53bed4:	e28d1014 	add	r1, sp, #20	; 0x14
  53bed8:	e240000c 	sub	r0, r0, #12	; 0xc
  53bedc:	ebfb245f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bee0:	e5940010 	ldr	r0, [r4, #16]
  53bee4:	e28d1010 	add	r1, sp, #16	; 0x10
  53bee8:	e240000c 	sub	r0, r0, #12	; 0xc
  53beec:	ebfb245b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bef0:	e594000c 	ldr	r0, [r4, #12]
  53bef4:	e28d100c 	add	r1, sp, #12	; 0xc
  53bef8:	e240000c 	sub	r0, r0, #12	; 0xc
  53befc:	ebfb2457 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bf00:	e5940008 	ldr	r0, [r4, #8]
  53bf04:	e28d1008 	add	r1, sp, #8	; 0x8
  53bf08:	e240000c 	sub	r0, r0, #12	; 0xc
  53bf0c:	ebfb2453 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bf10:	e5940004 	ldr	r0, [r4, #4]
  53bf14:	e28d1004 	add	r1, sp, #4	; 0x4
  53bf18:	e240000c 	sub	r0, r0, #12	; 0xc
  53bf1c:	ebfb244f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bf20:	e5940000 	ldr	r0, [r4]
  53bf24:	e1a0100d 	mov	r1, sp
  53bf28:	e240000c 	sub	r0, r0, #12	; 0xc
  53bf2c:	ebfb244b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  53bf30:	e1a00004 	mov	r0, r4
  53bf34:	e28ddf56 	add	sp, sp, #344	; 0x158
  53bf38:	e8bd8070 	pop	{r4, r5, r6, pc}
  53bf3c:	e2860008 	add	r0, r6, #8	; 0x8
  53bf40:	e3e01000 	mvn	r1, #0	; 0x0
  53bf44:	eb1d1fe5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53bf48:	e3500000 	cmp	r0, #0	; 0x0
  53bf4c:	cafffea7 	bgt	53b9f0 <_ZN7Structs16CharacterSoundFXD1Ev+0xb4>
  53bf50:	e1a00006 	mov	r0, r6
  53bf54:	e3a01000 	mov	r1, #0	; 0x0
  53bf58:	ebf94108 	bl	38c380 <_Z10CustomFreePvi>
  53bf5c:	eafffea3 	b	53b9f0 <_ZN7Structs16CharacterSoundFXD1Ev+0xb4>
  53bf60:	e2860008 	add	r0, r6, #8	; 0x8
  53bf64:	e3e01000 	mvn	r1, #0	; 0x0
  53bf68:	eb1d1fdc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53bf6c:	e3500000 	cmp	r0, #0	; 0x0
  53bf70:	cafffeba 	bgt	53ba60 <_ZN7Structs16CharacterSoundFXD1Ev+0x124>
  53bf74:	e1a00006 	mov	r0, r6
  53bf78:	e3a01000 	mov	r1, #0	; 0x0
  53bf7c:	ebf940ff 	bl	38c380 <_Z10CustomFreePvi>
  53bf80:	eafffeb6 	b	53ba60 <_ZN7Structs16CharacterSoundFXD1Ev+0x124>
  53bf84:	e2860008 	add	r0, r6, #8	; 0x8
  53bf88:	e3e01000 	mvn	r1, #0	; 0x0
  53bf8c:	eb1d1fd3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53bf90:	e3500000 	cmp	r0, #0	; 0x0
  53bf94:	cafffead 	bgt	53ba50 <_ZN7Structs16CharacterSoundFXD1Ev+0x114>
  53bf98:	e1a00006 	mov	r0, r6
  53bf9c:	e3a01000 	mov	r1, #0	; 0x0
  53bfa0:	ebf940f6 	bl	38c380 <_Z10CustomFreePvi>
  53bfa4:	eafffea9 	b	53ba50 <_ZN7Structs16CharacterSoundFXD1Ev+0x114>
  53bfa8:	e2860008 	add	r0, r6, #8	; 0x8
  53bfac:	e3e01000 	mvn	r1, #0	; 0x0
  53bfb0:	eb1d1fca 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53bfb4:	e3500000 	cmp	r0, #0	; 0x0
  53bfb8:	cafffea0 	bgt	53ba40 <_ZN7Structs16CharacterSoundFXD1Ev+0x104>
  53bfbc:	e1a00006 	mov	r0, r6
  53bfc0:	e3a01000 	mov	r1, #0	; 0x0
  53bfc4:	ebf940ed 	bl	38c380 <_Z10CustomFreePvi>
  53bfc8:	eafffe9c 	b	53ba40 <_ZN7Structs16CharacterSoundFXD1Ev+0x104>
  53bfcc:	e2860008 	add	r0, r6, #8	; 0x8
  53bfd0:	e3e01000 	mvn	r1, #0	; 0x0
  53bfd4:	eb1d1fc1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53bfd8:	e3500000 	cmp	r0, #0	; 0x0
  53bfdc:	cafffe93 	bgt	53ba30 <_ZN7Structs16CharacterSoundFXD1Ev+0xf4>
  53bfe0:	e1a00006 	mov	r0, r6
  53bfe4:	e3a01000 	mov	r1, #0	; 0x0
  53bfe8:	ebf940e4 	bl	38c380 <_Z10CustomFreePvi>
  53bfec:	eafffe8f 	b	53ba30 <_ZN7Structs16CharacterSoundFXD1Ev+0xf4>
  53bff0:	e2860008 	add	r0, r6, #8	; 0x8
  53bff4:	e3e01000 	mvn	r1, #0	; 0x0
  53bff8:	eb1d1fb8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53bffc:	e3500000 	cmp	r0, #0	; 0x0
  53c000:	cafffe86 	bgt	53ba20 <_ZN7Structs16CharacterSoundFXD1Ev+0xe4>
  53c004:	e1a00006 	mov	r0, r6
  53c008:	e3a01000 	mov	r1, #0	; 0x0
  53c00c:	ebf940db 	bl	38c380 <_Z10CustomFreePvi>
  53c010:	eafffe82 	b	53ba20 <_ZN7Structs16CharacterSoundFXD1Ev+0xe4>
  53c014:	e2860008 	add	r0, r6, #8	; 0x8
  53c018:	e3e01000 	mvn	r1, #0	; 0x0
  53c01c:	eb1d1faf 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53c020:	e3500000 	cmp	r0, #0	; 0x0
  53c024:	cafffe79 	bgt	53ba10 <_ZN7Structs16CharacterSoundFXD1Ev+0xd4>
  53c028:	e1a00006 	mov	r0, r6
  53c02c:	e3a01000 	mov	r1, #0	; 0x0
  53c030:	ebf940d2 	bl	38c380 <_Z10CustomFreePvi>
  53c034:	eafffe75 	b	53ba10 <_ZN7Structs16CharacterSoundFXD1Ev+0xd4>
  53c038:	e2860008 	add	r0, r6, #8	; 0x8
  53c03c:	e3e01000 	mvn	r1, #0	; 0x0
  53c040:	eb1d1fa6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  53c044:	e3500000 	cmp	r0, #0	; 0x0
  53c048:	cafffe6c 	bgt	53ba00 <_ZN7Structs16CharacterSoundFXD1Ev+0xc4>
  53c04c:	e1a00006 	mov	r0, r6
  53c050:	e3a01000 	mov	r1, #0	; 0x0
  53c054:	ebf940c9 	bl	38c380 <_Z10CustomFreePvi>
  53c058:	eafffe68 	b	53ba00 <_ZN7Structs16CharacterSoundFXD1Ev+0xc4>
  53c05c:	0094dc78 	.word	0x0094dc78
