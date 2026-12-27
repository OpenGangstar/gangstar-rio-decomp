/* _ZN12AllInOneInfo9ConstructER18AllInOneDefinition
 * AllInOneInfo::Construct(AllInOneDefinition&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32627
 * Address: 0x00560a38  Size: 0x100c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AllInOneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32627
 * Status: analysis listing
 */

00560a38 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition>:
  560a38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  560a3c:	e24ddf5b 	sub	sp, sp, #364	; 0x16c
  560a40:	e59f4ee4 	ldr	r4, [pc, #3812]	; 56192c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xef4>
  560a44:	e58d1020 	str	r1, [sp, #32]
  560a48:	e58d0010 	str	r0, [sp, #16]
  560a4c:	e08f4004 	add	r4, pc, r4
  560a50:	e5913014 	ldr	r3, [r1, #20]
  560a54:	e3530000 	cmp	r3, #0	; 0x0
  560a58:	0a00037a 	beq	561848 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xe10>
  560a5c:	e59de010 	ldr	lr, [sp, #16]
  560a60:	e3a03000 	mov	r3, #0	; 0x0
  560a64:	e5ce3004 	strb	r3, [lr, #4]
  560a68:	ebf8c2d6 	bl	3915c8 <_Z14GetVideoDriverv>
  560a6c:	e59d3020 	ldr	r3, [sp, #32]
  560a70:	e2831014 	add	r1, r3, #20	; 0x14
  560a74:	e3a03003 	mov	r3, #3	; 0x3
  560a78:	e1a02000 	mov	r2, r0
  560a7c:	e28d0f59 	add	r0, sp, #356	; 0x164
  560a80:	eb0964c3 	bl	7b9d94 <_ZNK6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEj>
  560a84:	e59d4164 	ldr	r4, [sp, #356]
  560a88:	e3540000 	cmp	r4, #0	; 0x0
  560a8c:	0a000005 	beq	560aa8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x70>
  560a90:	e5943000 	ldr	r3, [r4]
  560a94:	e3a01001 	mov	r1, #1	; 0x1
  560a98:	e513000c 	ldr	r0, [r3, #-12]
  560a9c:	e2800004 	add	r0, r0, #4	; 0x4
  560aa0:	e0840000 	add	r0, r4, r0
  560aa4:	ebf89865 	bl	386c40 <__aeabi_uwrite8+0x610>
  560aa8:	e59de010 	ldr	lr, [sp, #16]
  560aac:	e59e500c 	ldr	r5, [lr, #12]
  560ab0:	e58e400c 	str	r4, [lr, #12]
  560ab4:	e3550000 	cmp	r5, #0	; 0x0
  560ab8:	0a000007 	beq	560adc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xa4>
  560abc:	e5953000 	ldr	r3, [r5]
  560ac0:	e3a01001 	mov	r1, #1	; 0x1
  560ac4:	e513600c 	ldr	r6, [r3, #-12]
  560ac8:	e0854006 	add	r4, r5, r6
  560acc:	e2840004 	add	r0, r4, #4	; 0x4
  560ad0:	ebf89868 	bl	386c78 <__aeabi_uwrite8+0x648>
  560ad4:	e3500000 	cmp	r0, #0	; 0x0
  560ad8:	0a0002f7 	beq	5616bc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xc84>
  560adc:	e59d4164 	ldr	r4, [sp, #356]
  560ae0:	e3540000 	cmp	r4, #0	; 0x0
  560ae4:	0a000007 	beq	560b08 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xd0>
  560ae8:	e5943000 	ldr	r3, [r4]
  560aec:	e3a01001 	mov	r1, #1	; 0x1
  560af0:	e513600c 	ldr	r6, [r3, #-12]
  560af4:	e0845006 	add	r5, r4, r6
  560af8:	e2850004 	add	r0, r5, #4	; 0x4
  560afc:	ebf8985d 	bl	386c78 <__aeabi_uwrite8+0x648>
  560b00:	e3500000 	cmp	r0, #0	; 0x0
  560b04:	0a0002f5 	beq	5616e0 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xca8>
  560b08:	e59d0010 	ldr	r0, [sp, #16]
  560b0c:	e590400c 	ldr	r4, [r0, #12]
  560b10:	e3540000 	cmp	r4, #0	; 0x0
  560b14:	0a0002fd 	beq	561710 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xcd8>
  560b18:	e59d3010 	ldr	r3, [sp, #16]
  560b1c:	e2835070 	add	r5, r3, #112	; 0x70
  560b20:	e1a00005 	mov	r0, r5
  560b24:	e5933070 	ldr	r3, [r3, #112]
  560b28:	e1a0e00f 	mov	lr, pc
  560b2c:	e593f008 	ldr	pc, [r3, #8]
  560b30:	e59430fc 	ldr	r3, [r4, #252]
  560b34:	e58450fc 	str	r5, [r4, #252]
  560b38:	e3530000 	cmp	r3, #0	; 0x0
  560b3c:	0a000003 	beq	560b50 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x118>
  560b40:	e1a00003 	mov	r0, r3
  560b44:	e5933000 	ldr	r3, [r3]
  560b48:	e1a0e00f 	mov	lr, pc
  560b4c:	e593f00c 	ldr	pc, [r3, #12]
  560b50:	e59d4020 	ldr	r4, [sp, #32]
  560b54:	e59de010 	ldr	lr, [sp, #16]
  560b58:	e59d2010 	ldr	r2, [sp, #16]
  560b5c:	e5943004 	ldr	r3, [r4, #4]
  560b60:	e28ee010 	add	lr, lr, #16	; 0x10
  560b64:	e59d4010 	ldr	r4, [sp, #16]
  560b68:	e2822054 	add	r2, r2, #84	; 0x54
  560b6c:	e58de024 	str	lr, [sp, #36]
  560b70:	e1a0000e 	mov	r0, lr
  560b74:	e58d201c 	str	r2, [sp, #28]
  560b78:	e5843094 	str	r3, [r4, #148]
  560b7c:	e59de020 	ldr	lr, [sp, #32]
  560b80:	e59e1004 	ldr	r1, [lr, #4]
  560b84:	ebfdb9cd 	bl	4cf2c0 <_ZN17SceneAnimationSet17setAnimDataBaseIdEi>
  560b88:	e594100c 	ldr	r1, [r4, #12]
  560b8c:	e59d2024 	ldr	r2, [sp, #36]
  560b90:	e59d001c 	ldr	r0, [sp, #28]
  560b94:	ebfda62c 	bl	4ca44c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet>
  560b98:	e59d001c 	ldr	r0, [sp, #28]
  560b9c:	ebfda901 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  560ba0:	e3500000 	cmp	r0, #0	; 0x0
  560ba4:	e58d0018 	str	r0, [sp, #24]
  560ba8:	0a0000e7 	beq	560f4c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x514>
  560bac:	e28d50d4 	add	r5, sp, #212	; 0xd4
  560bb0:	e59f9d78 	ldr	r9, [pc, #3448]	; 561930 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xef8>
  560bb4:	e1a00005 	mov	r0, r5
  560bb8:	e28d1e16 	add	r1, sp, #352	; 0x160
  560bbc:	e3a07000 	mov	r7, #0	; 0x0
  560bc0:	e08f9009 	add	r9, pc, r9
  560bc4:	e58d70d4 	str	r7, [sp, #212]
  560bc8:	e28d40c8 	add	r4, sp, #200	; 0xc8
  560bcc:	e58d9160 	str	r9, [sp, #352]
  560bd0:	e58d70d8 	str	r7, [sp, #216]
  560bd4:	e58d70dc 	str	r7, [sp, #220]
  560bd8:	ebfee378 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560bdc:	e59fbd50 	ldr	fp, [pc, #3408]	; 561934 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xefc>
  560be0:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560be4:	e59f3d4c 	ldr	r3, [pc, #3404]	; 561938 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf00>
  560be8:	e1a00005 	mov	r0, r5
  560bec:	e08fb00b 	add	fp, pc, fp
  560bf0:	e521b00c 	str	fp, [r1, #-12]!
  560bf4:	e08f3003 	add	r3, pc, r3
  560bf8:	e58d3004 	str	r3, [sp, #4]
  560bfc:	ebfee36f 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560c00:	e59d3004 	ldr	r3, [sp, #4]
  560c04:	e59f2d30 	ldr	r2, [pc, #3376]	; 56193c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf04>
  560c08:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560c0c:	e1a00005 	mov	r0, r5
  560c10:	e59fad28 	ldr	sl, [pc, #3368]	; 561940 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf08>
  560c14:	e59f8d28 	ldr	r8, [pc, #3368]	; 561944 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf0c>
  560c18:	e58d2014 	str	r2, [sp, #20]
  560c1c:	e08fa00a 	add	sl, pc, sl
  560c20:	e5213010 	str	r3, [r1, #-16]!
  560c24:	e08f8008 	add	r8, pc, r8
  560c28:	e58d3004 	str	r3, [sp, #4]
  560c2c:	ebfee363 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560c30:	e59de014 	ldr	lr, [sp, #20]
  560c34:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560c38:	e1a00005 	mov	r0, r5
  560c3c:	e59f6d04 	ldr	r6, [pc, #3332]	; 561948 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf10>
  560c40:	e08fe00e 	add	lr, pc, lr
  560c44:	e58de014 	str	lr, [sp, #20]
  560c48:	e521e014 	str	lr, [r1, #-20]!
  560c4c:	e08f6006 	add	r6, pc, r6
  560c50:	ebfee35a 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560c54:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560c58:	e59fccec 	ldr	ip, [pc, #3308]	; 56194c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf14>
  560c5c:	e1a00005 	mov	r0, r5
  560c60:	e59f2ce8 	ldr	r2, [pc, #3304]	; 561950 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf18>
  560c64:	e08f2002 	add	r2, pc, r2
  560c68:	e5212018 	str	r2, [r1, #-24]!
  560c6c:	e58d200c 	str	r2, [sp, #12]
  560c70:	e58dc008 	str	ip, [sp, #8]
  560c74:	ebfee351 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560c78:	e59dc008 	ldr	ip, [sp, #8]
  560c7c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560c80:	e1a00005 	mov	r0, r5
  560c84:	e08fc00c 	add	ip, pc, ip
  560c88:	e521c01c 	str	ip, [r1, #-28]!
  560c8c:	e58dc008 	str	ip, [sp, #8]
  560c90:	ebfee34a 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560c94:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560c98:	e1a00005 	mov	r0, r5
  560c9c:	e521a020 	str	sl, [r1, #-32]!
  560ca0:	ebfee346 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560ca4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560ca8:	e1a00005 	mov	r0, r5
  560cac:	e5218024 	str	r8, [r1, #-36]!
  560cb0:	ebfee342 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560cb4:	e59fec98 	ldr	lr, [pc, #3224]	; 561954 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf1c>
  560cb8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560cbc:	e1a00005 	mov	r0, r5
  560cc0:	e58de028 	str	lr, [sp, #40]
  560cc4:	e5216028 	str	r6, [r1, #-40]!
  560cc8:	ebfee33c 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560ccc:	e59d0028 	ldr	r0, [sp, #40]
  560cd0:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560cd4:	e08f0000 	add	r0, pc, r0
  560cd8:	e58d0028 	str	r0, [sp, #40]
  560cdc:	e59de028 	ldr	lr, [sp, #40]
  560ce0:	e1a00005 	mov	r0, r5
  560ce4:	e521e02c 	str	lr, [r1, #-44]!
  560ce8:	ebfee334 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560cec:	e1a00004 	mov	r0, r4
  560cf0:	e28d1f4e 	add	r1, sp, #312	; 0x138
  560cf4:	e28de0bc 	add	lr, sp, #188	; 0xbc
  560cf8:	e58d9138 	str	r9, [sp, #312]
  560cfc:	e28d90b0 	add	r9, sp, #176	; 0xb0
  560d00:	e58de02c 	str	lr, [sp, #44]
  560d04:	e58d70c8 	str	r7, [sp, #200]
  560d08:	e58d70cc 	str	r7, [sp, #204]
  560d0c:	e58d70d0 	str	r7, [sp, #208]
  560d10:	ebfee32a 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d14:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d18:	e1a00004 	mov	r0, r4
  560d1c:	e521b034 	str	fp, [r1, #-52]!
  560d20:	ebfee326 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d24:	e59d3004 	ldr	r3, [sp, #4]
  560d28:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d2c:	e1a00004 	mov	r0, r4
  560d30:	e5213038 	str	r3, [r1, #-56]!
  560d34:	e58d3004 	str	r3, [sp, #4]
  560d38:	ebfee320 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d3c:	e59de014 	ldr	lr, [sp, #20]
  560d40:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d44:	e1a00004 	mov	r0, r4
  560d48:	e521e03c 	str	lr, [r1, #-60]!
  560d4c:	ebfee31b 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d50:	e59d200c 	ldr	r2, [sp, #12]
  560d54:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d58:	e1a00004 	mov	r0, r4
  560d5c:	e5212040 	str	r2, [r1, #-64]!
  560d60:	ebfee316 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d64:	e59dc008 	ldr	ip, [sp, #8]
  560d68:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d6c:	e1a00004 	mov	r0, r4
  560d70:	e521c044 	str	ip, [r1, #-68]!
  560d74:	ebfee311 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d78:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d7c:	e1a00004 	mov	r0, r4
  560d80:	e521a048 	str	sl, [r1, #-72]!
  560d84:	ebfee30d 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d88:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d8c:	e1a00004 	mov	r0, r4
  560d90:	e521804c 	str	r8, [r1, #-76]!
  560d94:	ebfee309 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560d98:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560d9c:	e1a00004 	mov	r0, r4
  560da0:	e5216050 	str	r6, [r1, #-80]!
  560da4:	ebfee305 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560da8:	e59d2028 	ldr	r2, [sp, #40]
  560dac:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560db0:	e1a00004 	mov	r0, r4
  560db4:	e5212054 	str	r2, [r1, #-84]!
  560db8:	ebfee300 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560dbc:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560dc0:	e59f2b90 	ldr	r2, [pc, #2960]	; 561958 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf20>
  560dc4:	e1a00004 	mov	r0, r4
  560dc8:	e08f2002 	add	r2, pc, r2
  560dcc:	e5212058 	str	r2, [r1, #-88]!
  560dd0:	ebfee2fa 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560dd4:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560dd8:	e59f2b7c 	ldr	r2, [pc, #2940]	; 56195c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf24>
  560ddc:	e1a00004 	mov	r0, r4
  560de0:	e08f2002 	add	r2, pc, r2
  560de4:	e521205c 	str	r2, [r1, #-92]!
  560de8:	ebfee2f4 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560dec:	e59d002c 	ldr	r0, [sp, #44]
  560df0:	e28d1f42 	add	r1, sp, #264	; 0x108
  560df4:	e58d70bc 	str	r7, [sp, #188]
  560df8:	e58d70c0 	str	r7, [sp, #192]
  560dfc:	e58d70c4 	str	r7, [sp, #196]
  560e00:	e58da108 	str	sl, [sp, #264]
  560e04:	ebfee2ed 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e08:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560e0c:	e59d002c 	ldr	r0, [sp, #44]
  560e10:	e5218064 	str	r8, [r1, #-100]!
  560e14:	ebfee2e9 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e18:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560e1c:	e59d002c 	ldr	r0, [sp, #44]
  560e20:	e5216068 	str	r6, [r1, #-104]!
  560e24:	ebfee2e5 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e28:	e1a00009 	mov	r0, r9
  560e2c:	e28d10fc 	add	r1, sp, #252	; 0xfc
  560e30:	e58db0fc 	str	fp, [sp, #252]
  560e34:	e58d70b0 	str	r7, [sp, #176]
  560e38:	e58d70b4 	str	r7, [sp, #180]
  560e3c:	e58d70b8 	str	r7, [sp, #184]
  560e40:	ebfee2de 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e44:	e59d3004 	ldr	r3, [sp, #4]
  560e48:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560e4c:	e1a00009 	mov	r0, r9
  560e50:	e5213070 	str	r3, [r1, #-112]!
  560e54:	ebfee2d9 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e58:	e59d3014 	ldr	r3, [sp, #20]
  560e5c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560e60:	e1a00009 	mov	r0, r9
  560e64:	e5213074 	str	r3, [r1, #-116]!
  560e68:	ebfee2d4 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e6c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560e70:	e1a00009 	mov	r0, r9
  560e74:	e521a078 	str	sl, [r1, #-120]!
  560e78:	ebfee2d0 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e7c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560e80:	e1a00009 	mov	r0, r9
  560e84:	e521807c 	str	r8, [r1, #-124]!
  560e88:	ebfee2cc 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e8c:	e28d1f5a 	add	r1, sp, #360	; 0x168
  560e90:	e1a00009 	mov	r0, r9
  560e94:	e5216080 	str	r6, [r1, #-128]!
  560e98:	ebfee2c8 	bl	5199c0 <_ZNSt6vectorIPKc13GameAllocatorIS1_EE9push_backERKS1_>
  560e9c:	e59de020 	ldr	lr, [sp, #32]
  560ea0:	e59e6004 	ldr	r6, [lr, #4]
  560ea4:	e58d70a0 	str	r7, [sp, #160]
  560ea8:	e1560007 	cmp	r6, r7
  560eac:	e58d70a4 	str	r7, [sp, #164]
  560eb0:	e58d70a8 	str	r7, [sp, #168]
  560eb4:	e58d70ac 	str	r7, [sp, #172]
  560eb8:	e58d7098 	str	r7, [sp, #152]
  560ebc:	e58d709c 	str	r7, [sp, #156]
  560ec0:	0a00021d 	beq	56173c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xd04>
  560ec4:	e3560001 	cmp	r6, #1	; 0x1
  560ec8:	0a00023d 	beq	5617c4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xd8c>
  560ecc:	e3560002 	cmp	r6, #2	; 0x2
  560ed0:	0a0002b0 	beq	561998 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf60>
  560ed4:	e59d0098 	ldr	r0, [sp, #152]
  560ed8:	e3500000 	cmp	r0, #0	; 0x0
  560edc:	0a000001 	beq	560ee8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x4b0>
  560ee0:	e3a01000 	mov	r1, #0	; 0x0
  560ee4:	ebf8ad25 	bl	38c380 <_Z10CustomFreePvi>
  560ee8:	e59d00a4 	ldr	r0, [sp, #164]
  560eec:	e3500000 	cmp	r0, #0	; 0x0
  560ef0:	0a000001 	beq	560efc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x4c4>
  560ef4:	e3a01000 	mov	r1, #0	; 0x0
  560ef8:	ebf8ad20 	bl	38c380 <_Z10CustomFreePvi>
  560efc:	e59d00b0 	ldr	r0, [sp, #176]
  560f00:	e3500000 	cmp	r0, #0	; 0x0
  560f04:	0a000001 	beq	560f10 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x4d8>
  560f08:	e3a01000 	mov	r1, #0	; 0x0
  560f0c:	ebf8ad1b 	bl	38c380 <_Z10CustomFreePvi>
  560f10:	e59d00bc 	ldr	r0, [sp, #188]
  560f14:	e3500000 	cmp	r0, #0	; 0x0
  560f18:	0a000001 	beq	560f24 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x4ec>
  560f1c:	e3a01000 	mov	r1, #0	; 0x0
  560f20:	ebf8ad16 	bl	38c380 <_Z10CustomFreePvi>
  560f24:	e59d00c8 	ldr	r0, [sp, #200]
  560f28:	e3500000 	cmp	r0, #0	; 0x0
  560f2c:	0a000001 	beq	560f38 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x500>
  560f30:	e3a01000 	mov	r1, #0	; 0x0
  560f34:	ebf8ad11 	bl	38c380 <_Z10CustomFreePvi>
  560f38:	e59d00d4 	ldr	r0, [sp, #212]
  560f3c:	e3500000 	cmp	r0, #0	; 0x0
  560f40:	0a000001 	beq	560f4c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x514>
  560f44:	e3a01000 	mov	r1, #0	; 0x0
  560f48:	ebf8ad0c 	bl	38c380 <_Z10CustomFreePvi>
  560f4c:	e59d3024 	ldr	r3, [sp, #36]
  560f50:	e59d4010 	ldr	r4, [sp, #16]
  560f54:	e584308c 	str	r3, [r4, #140]
  560f58:	e59de01c 	ldr	lr, [sp, #28]
  560f5c:	e584e090 	str	lr, [r4, #144]
  560f60:	e59d0020 	ldr	r0, [sp, #32]
  560f64:	e5906028 	ldr	r6, [r0, #40]
  560f68:	e590302c 	ldr	r3, [r0, #44]
  560f6c:	e0663003 	rsb	r3, r6, r3
  560f70:	e1a031c3 	asr	r3, r3, #3
  560f74:	e0832103 	add	r2, r3, r3, lsl #2
  560f78:	e0822202 	add	r2, r2, r2, lsl #4
  560f7c:	e0822402 	add	r2, r2, r2, lsl #8
  560f80:	e0822802 	add	r2, r2, r2, lsl #16
  560f84:	e0833082 	add	r3, r3, r2, lsl #1
  560f88:	e3530000 	cmp	r3, #0	; 0x0
  560f8c:	0a000090 	beq	5611d4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x79c>
  560f90:	e2843064 	add	r3, r4, #100	; 0x64
  560f94:	e58d3030 	str	r3, [sp, #48]
  560f98:	e59f39c0 	ldr	r3, [pc, #2496]	; 561960 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf28>
  560f9c:	e3a02000 	mov	r2, #0	; 0x0
  560fa0:	e1a04002 	mov	r4, r2
  560fa4:	e58d2014 	str	r2, [sp, #20]
  560fa8:	e08f3003 	add	r3, pc, r3
  560fac:	e58d3034 	str	r3, [sp, #52]
  560fb0:	e59f39ac 	ldr	r3, [pc, #2476]	; 561964 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf2c>
  560fb4:	e58d2018 	str	r2, [sp, #24]
  560fb8:	e08f3003 	add	r3, pc, r3
  560fbc:	e58d3038 	str	r3, [sp, #56]
  560fc0:	e59f39a0 	ldr	r3, [pc, #2464]	; 561968 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf30>
  560fc4:	e08f3003 	add	r3, pc, r3
  560fc8:	e58d303c 	str	r3, [sp, #60]
  560fcc:	e0866004 	add	r6, r6, r4
  560fd0:	e28de0e4 	add	lr, sp, #228	; 0xe4
  560fd4:	e28d0040 	add	r0, sp, #64	; 0x40
  560fd8:	e3a04000 	mov	r4, #0	; 0x0
  560fdc:	e58de01c 	str	lr, [sp, #28]
  560fe0:	e58d0024 	str	r0, [sp, #36]
  560fe4:	ea000002 	b	560ff4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x5bc>
  560fe8:	e2844001 	add	r4, r4, #1	; 0x1
  560fec:	e3540006 	cmp	r4, #6	; 0x6
  560ff0:	0a000064 	beq	561188 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x750>
  560ff4:	e4962004 	ldr	r2, [r6], #4
  560ff8:	e512300c 	ldr	r3, [r2, #-12]
  560ffc:	e3530000 	cmp	r3, #0	; 0x0
  561000:	0afffff8 	beq	560fe8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x5b0>
  561004:	e59d3010 	ldr	r3, [sp, #16]
  561008:	e593100c 	ldr	r1, [r3, #12]
  56100c:	e3510000 	cmp	r1, #0	; 0x0
  561010:	0a000198 	beq	561678 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xc40>
  561014:	e59d001c 	ldr	r0, [sp, #28]
  561018:	eb04de4c 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  56101c:	e59d50e4 	ldr	r5, [sp, #228]
  561020:	e3550000 	cmp	r5, #0	; 0x0
  561024:	0affffef 	beq	560fe8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x5b0>
  561028:	e5953000 	ldr	r3, [r5]
  56102c:	e3a01001 	mov	r1, #1	; 0x1
  561030:	e513000c 	ldr	r0, [r3, #-12]
  561034:	e2800004 	add	r0, r0, #4	; 0x4
  561038:	e0850000 	add	r0, r5, r0
  56103c:	ebf896ff 	bl	386c40 <__aeabi_uwrite8+0x610>
  561040:	e59d70e4 	ldr	r7, [sp, #228]
  561044:	e3570000 	cmp	r7, #0	; 0x0
  561048:	0a00000f 	beq	56108c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x654>
  56104c:	e5973000 	ldr	r3, [r7]
  561050:	e3a01001 	mov	r1, #1	; 0x1
  561054:	e513a00c 	ldr	sl, [r3, #-12]
  561058:	e087800a 	add	r8, r7, sl
  56105c:	e2880004 	add	r0, r8, #4	; 0x4
  561060:	ebf89704 	bl	386c78 <__aeabi_uwrite8+0x648>
  561064:	e3500000 	cmp	r0, #0	; 0x0
  561068:	1a000007 	bne	56108c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x654>
  56106c:	e1a00008 	mov	r0, r8
  561070:	e797300a 	ldr	r3, [r7, sl]
  561074:	e1a0e00f 	mov	lr, pc
  561078:	e593f008 	ldr	pc, [r3, #8]
  56107c:	e797300a 	ldr	r3, [r7, sl]
  561080:	e1a00008 	mov	r0, r8
  561084:	e1a0e00f 	mov	lr, pc
  561088:	e593f004 	ldr	pc, [r3, #4]
  56108c:	e1a00005 	mov	r0, r5
  561090:	e3a01000 	mov	r1, #0	; 0x0
  561094:	e5953000 	ldr	r3, [r5]
  561098:	e1a0e00f 	mov	lr, pc
  56109c:	e593f054 	ldr	pc, [r3, #84]
  5610a0:	e5953000 	ldr	r3, [r5]
  5610a4:	e1a00005 	mov	r0, r5
  5610a8:	e1a0e00f 	mov	lr, pc
  5610ac:	e593f07c 	ldr	pc, [r3, #124]
  5610b0:	e3540000 	cmp	r4, #0	; 0x0
  5610b4:	0a00005d 	beq	561230 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x7f8>
  5610b8:	e5953000 	ldr	r3, [r5]
  5610bc:	e3a01001 	mov	r1, #1	; 0x1
  5610c0:	e59de010 	ldr	lr, [sp, #16]
  5610c4:	e513000c 	ldr	r0, [r3, #-12]
  5610c8:	e59e8068 	ldr	r8, [lr, #104]
  5610cc:	e2800004 	add	r0, r0, #4	; 0x4
  5610d0:	e2488030 	sub	r8, r8, #48	; 0x30
  5610d4:	e0850000 	add	r0, r5, r0
  5610d8:	ebf896d8 	bl	386c40 <__aeabi_uwrite8+0x610>
  5610dc:	e7987184 	ldr	r7, [r8, r4, lsl #3]
  5610e0:	e7885184 	str	r5, [r8, r4, lsl #3]
  5610e4:	e3570000 	cmp	r7, #0	; 0x0
  5610e8:	0a00000f 	beq	56112c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x6f4>
  5610ec:	e5973000 	ldr	r3, [r7]
  5610f0:	e3a01001 	mov	r1, #1	; 0x1
  5610f4:	e513900c 	ldr	r9, [r3, #-12]
  5610f8:	e087a009 	add	sl, r7, r9
  5610fc:	e28a0004 	add	r0, sl, #4	; 0x4
  561100:	ebf896dc 	bl	386c78 <__aeabi_uwrite8+0x648>
  561104:	e3500000 	cmp	r0, #0	; 0x0
  561108:	1a000007 	bne	56112c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x6f4>
  56110c:	e1a0000a 	mov	r0, sl
  561110:	e7973009 	ldr	r3, [r7, r9]
  561114:	e1a0e00f 	mov	lr, pc
  561118:	e593f008 	ldr	pc, [r3, #8]
  56111c:	e7973009 	ldr	r3, [r7, r9]
  561120:	e1a0000a 	mov	r0, sl
  561124:	e1a0e00f 	mov	lr, pc
  561128:	e593f004 	ldr	pc, [r3, #4]
  56112c:	e1a00005 	mov	r0, r5
  561130:	e0888184 	add	r8, r8, r4, lsl #3
  561134:	ebf92275 	bl	3a9b10 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>
  561138:	e3a01001 	mov	r1, #1	; 0x1
  56113c:	e5880004 	str	r0, [r8, #4]
  561140:	e5953000 	ldr	r3, [r5]
  561144:	e513800c 	ldr	r8, [r3, #-12]
  561148:	e0857008 	add	r7, r5, r8
  56114c:	e2870004 	add	r0, r7, #4	; 0x4
  561150:	ebf896c8 	bl	386c78 <__aeabi_uwrite8+0x648>
  561154:	e3500000 	cmp	r0, #0	; 0x0
  561158:	1affffa2 	bne	560fe8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x5b0>
  56115c:	e1a00007 	mov	r0, r7
  561160:	e7953008 	ldr	r3, [r5, r8]
  561164:	e1a0e00f 	mov	lr, pc
  561168:	e593f008 	ldr	pc, [r3, #8]
  56116c:	e2844001 	add	r4, r4, #1	; 0x1
  561170:	e7953008 	ldr	r3, [r5, r8]
  561174:	e1a00007 	mov	r0, r7
  561178:	e1a0e00f 	mov	lr, pc
  56117c:	e593f004 	ldr	pc, [r3, #4]
  561180:	e3540006 	cmp	r4, #6	; 0x6
  561184:	1affff9a 	bne	560ff4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x5bc>
  561188:	e59d0020 	ldr	r0, [sp, #32]
  56118c:	e59d2018 	ldr	r2, [sp, #24]
  561190:	e59d4014 	ldr	r4, [sp, #20]
  561194:	e5906028 	ldr	r6, [r0, #40]
  561198:	e2822001 	add	r2, r2, #1	; 0x1
  56119c:	e58d2018 	str	r2, [sp, #24]
  5611a0:	e2844018 	add	r4, r4, #24	; 0x18
  5611a4:	e590302c 	ldr	r3, [r0, #44]
  5611a8:	e59de018 	ldr	lr, [sp, #24]
  5611ac:	e0663003 	rsb	r3, r6, r3
  5611b0:	e58d4014 	str	r4, [sp, #20]
  5611b4:	e1a031c3 	asr	r3, r3, #3
  5611b8:	e0832103 	add	r2, r3, r3, lsl #2
  5611bc:	e0822202 	add	r2, r2, r2, lsl #4
  5611c0:	e0822402 	add	r2, r2, r2, lsl #8
  5611c4:	e0822802 	add	r2, r2, r2, lsl #16
  5611c8:	e0833082 	add	r3, r3, r2, lsl #1
  5611cc:	e15e0003 	cmp	lr, r3
  5611d0:	3affff7d 	bcc	560fcc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x594>
  5611d4:	e59d0010 	ldr	r0, [sp, #16]
  5611d8:	e590100c 	ldr	r1, [r0, #12]
  5611dc:	e3510000 	cmp	r1, #0	; 0x0
  5611e0:	0a00020c 	beq	561a18 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xfe0>
  5611e4:	e59f2780 	ldr	r2, [pc, #1920]	; 56196c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf34>
  5611e8:	e28d00e0 	add	r0, sp, #224	; 0xe0
  5611ec:	e08f2002 	add	r2, pc, r2
  5611f0:	eb04ddf2 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5611f4:	e59d40e0 	ldr	r4, [sp, #224]
  5611f8:	e59d3010 	ldr	r3, [sp, #16]
  5611fc:	e3540000 	cmp	r4, #0	; 0x0
  561200:	e5834008 	str	r4, [r3, #8]
  561204:	0a000007 	beq	561228 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x7f0>
  561208:	e5943000 	ldr	r3, [r4]
  56120c:	e3a01001 	mov	r1, #1	; 0x1
  561210:	e513600c 	ldr	r6, [r3, #-12]
  561214:	e0845006 	add	r5, r4, r6
  561218:	e2850004 	add	r0, r5, #4	; 0x4
  56121c:	ebf89695 	bl	386c78 <__aeabi_uwrite8+0x648>
  561220:	e3500000 	cmp	r0, #0	; 0x0
  561224:	0a00011b 	beq	561698 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xc60>
  561228:	e28ddf5b 	add	sp, sp, #364	; 0x16c
  56122c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  561230:	e59d0010 	ldr	r0, [sp, #16]
  561234:	e5908068 	ldr	r8, [r0, #104]
  561238:	e5901064 	ldr	r1, [r0, #100]
  56123c:	e58d4040 	str	r4, [sp, #64]
  561240:	e0613008 	rsb	r3, r1, r8
  561244:	e58d4048 	str	r4, [sp, #72]
  561248:	e58d4050 	str	r4, [sp, #80]
  56124c:	e1a03243 	asr	r3, r3, #4
  561250:	e58d4058 	str	r4, [sp, #88]
  561254:	e58d4060 	str	r4, [sp, #96]
  561258:	e0832103 	add	r2, r3, r3, lsl #2
  56125c:	e58d4068 	str	r4, [sp, #104]
  561260:	e0822202 	add	r2, r2, r2, lsl #4
  561264:	e0822402 	add	r2, r2, r2, lsl #8
  561268:	e0822802 	add	r2, r2, r2, lsl #16
  56126c:	e0832082 	add	r2, r3, r2, lsl #1
  561270:	e2922001 	adds	r2, r2, #1	; 0x1
  561274:	3a0000f9 	bcc	561660 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xc28>
  561278:	e0822082 	add	r2, r2, r2, lsl #1
  56127c:	e0812202 	add	r2, r1, r2, lsl #4
  561280:	e58d2028 	str	r2, [sp, #40]
  561284:	e1520008 	cmp	r2, r8
  561288:	0a00007f 	beq	56148c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xa54>
  56128c:	e1a07002 	mov	r7, r2
  561290:	e58d602c 	str	r6, [sp, #44]
  561294:	e3570000 	cmp	r7, #0	; 0x0
  561298:	0a000076 	beq	561478 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xa40>
  56129c:	e5976028 	ldr	r6, [r7, #40]
  5612a0:	e287a028 	add	sl, r7, #40	; 0x28
  5612a4:	e3560000 	cmp	r6, #0	; 0x0
  5612a8:	0a00000f 	beq	5612ec <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x8b4>
  5612ac:	e5963000 	ldr	r3, [r6]
  5612b0:	e3a01001 	mov	r1, #1	; 0x1
  5612b4:	e513b00c 	ldr	fp, [r3, #-12]
  5612b8:	e086900b 	add	r9, r6, fp
  5612bc:	e2890004 	add	r0, r9, #4	; 0x4
  5612c0:	ebf8966c 	bl	386c78 <__aeabi_uwrite8+0x648>
  5612c4:	e3500000 	cmp	r0, #0	; 0x0
  5612c8:	1a000007 	bne	5612ec <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x8b4>
  5612cc:	e1a00009 	mov	r0, r9
  5612d0:	e796300b 	ldr	r3, [r6, fp]
  5612d4:	e1a0e00f 	mov	lr, pc
  5612d8:	e593f008 	ldr	pc, [r3, #8]
  5612dc:	e796300b 	ldr	r3, [r6, fp]
  5612e0:	e1a00009 	mov	r0, r9
  5612e4:	e1a0e00f 	mov	lr, pc
  5612e8:	e593f004 	ldr	pc, [r3, #4]
  5612ec:	e51a6008 	ldr	r6, [sl, #-8]
  5612f0:	e24aa008 	sub	sl, sl, #8	; 0x8
  5612f4:	e3560000 	cmp	r6, #0	; 0x0
  5612f8:	0a00000f 	beq	56133c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x904>
  5612fc:	e5963000 	ldr	r3, [r6]
  561300:	e3a01001 	mov	r1, #1	; 0x1
  561304:	e513b00c 	ldr	fp, [r3, #-12]
  561308:	e086900b 	add	r9, r6, fp
  56130c:	e2890004 	add	r0, r9, #4	; 0x4
  561310:	ebf89658 	bl	386c78 <__aeabi_uwrite8+0x648>
  561314:	e3500000 	cmp	r0, #0	; 0x0
  561318:	1a000007 	bne	56133c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x904>
  56131c:	e1a00009 	mov	r0, r9
  561320:	e796300b 	ldr	r3, [r6, fp]
  561324:	e1a0e00f 	mov	lr, pc
  561328:	e593f008 	ldr	pc, [r3, #8]
  56132c:	e796300b 	ldr	r3, [r6, fp]
  561330:	e1a00009 	mov	r0, r9
  561334:	e1a0e00f 	mov	lr, pc
  561338:	e593f004 	ldr	pc, [r3, #4]
  56133c:	e51a6008 	ldr	r6, [sl, #-8]
  561340:	e24aa008 	sub	sl, sl, #8	; 0x8
  561344:	e3560000 	cmp	r6, #0	; 0x0
  561348:	0a00000f 	beq	56138c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x954>
  56134c:	e5963000 	ldr	r3, [r6]
  561350:	e3a01001 	mov	r1, #1	; 0x1
  561354:	e513b00c 	ldr	fp, [r3, #-12]
  561358:	e086900b 	add	r9, r6, fp
  56135c:	e2890004 	add	r0, r9, #4	; 0x4
  561360:	ebf89644 	bl	386c78 <__aeabi_uwrite8+0x648>
  561364:	e3500000 	cmp	r0, #0	; 0x0
  561368:	1a000007 	bne	56138c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x954>
  56136c:	e1a00009 	mov	r0, r9
  561370:	e796300b 	ldr	r3, [r6, fp]
  561374:	e1a0e00f 	mov	lr, pc
  561378:	e593f008 	ldr	pc, [r3, #8]
  56137c:	e796300b 	ldr	r3, [r6, fp]
  561380:	e1a00009 	mov	r0, r9
  561384:	e1a0e00f 	mov	lr, pc
  561388:	e593f004 	ldr	pc, [r3, #4]
  56138c:	e51a6008 	ldr	r6, [sl, #-8]
  561390:	e24aa008 	sub	sl, sl, #8	; 0x8
  561394:	e3560000 	cmp	r6, #0	; 0x0
  561398:	0a00000f 	beq	5613dc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x9a4>
  56139c:	e5963000 	ldr	r3, [r6]
  5613a0:	e3a01001 	mov	r1, #1	; 0x1
  5613a4:	e513b00c 	ldr	fp, [r3, #-12]
  5613a8:	e086900b 	add	r9, r6, fp
  5613ac:	e2890004 	add	r0, r9, #4	; 0x4
  5613b0:	ebf89630 	bl	386c78 <__aeabi_uwrite8+0x648>
  5613b4:	e3500000 	cmp	r0, #0	; 0x0
  5613b8:	1a000007 	bne	5613dc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x9a4>
  5613bc:	e1a00009 	mov	r0, r9
  5613c0:	e796300b 	ldr	r3, [r6, fp]
  5613c4:	e1a0e00f 	mov	lr, pc
  5613c8:	e593f008 	ldr	pc, [r3, #8]
  5613cc:	e796300b 	ldr	r3, [r6, fp]
  5613d0:	e1a00009 	mov	r0, r9
  5613d4:	e1a0e00f 	mov	lr, pc
  5613d8:	e593f004 	ldr	pc, [r3, #4]
  5613dc:	e51a6008 	ldr	r6, [sl, #-8]
  5613e0:	e24aa008 	sub	sl, sl, #8	; 0x8
  5613e4:	e3560000 	cmp	r6, #0	; 0x0
  5613e8:	0a00000f 	beq	56142c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x9f4>
  5613ec:	e5963000 	ldr	r3, [r6]
  5613f0:	e3a01001 	mov	r1, #1	; 0x1
  5613f4:	e513b00c 	ldr	fp, [r3, #-12]
  5613f8:	e086900b 	add	r9, r6, fp
  5613fc:	e2890004 	add	r0, r9, #4	; 0x4
  561400:	ebf8961c 	bl	386c78 <__aeabi_uwrite8+0x648>
  561404:	e3500000 	cmp	r0, #0	; 0x0
  561408:	1a000007 	bne	56142c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x9f4>
  56140c:	e1a00009 	mov	r0, r9
  561410:	e796300b 	ldr	r3, [r6, fp]
  561414:	e1a0e00f 	mov	lr, pc
  561418:	e593f008 	ldr	pc, [r3, #8]
  56141c:	e796300b 	ldr	r3, [r6, fp]
  561420:	e1a00009 	mov	r0, r9
  561424:	e1a0e00f 	mov	lr, pc
  561428:	e593f004 	ldr	pc, [r3, #4]
  56142c:	e51a6008 	ldr	r6, [sl, #-8]
  561430:	e3560000 	cmp	r6, #0	; 0x0
  561434:	0a00000f 	beq	561478 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xa40>
  561438:	e5963000 	ldr	r3, [r6]
  56143c:	e3a01001 	mov	r1, #1	; 0x1
  561440:	e513900c 	ldr	r9, [r3, #-12]
  561444:	e086a009 	add	sl, r6, r9
  561448:	e28a0004 	add	r0, sl, #4	; 0x4
  56144c:	ebf89609 	bl	386c78 <__aeabi_uwrite8+0x648>
  561450:	e3500000 	cmp	r0, #0	; 0x0
  561454:	1a000007 	bne	561478 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xa40>
  561458:	e1a0000a 	mov	r0, sl
  56145c:	e7963009 	ldr	r3, [r6, r9]
  561460:	e1a0e00f 	mov	lr, pc
  561464:	e593f008 	ldr	pc, [r3, #8]
  561468:	e7963009 	ldr	r3, [r6, r9]
  56146c:	e1a0000a 	mov	r0, sl
  561470:	e1a0e00f 	mov	lr, pc
  561474:	e593f004 	ldr	pc, [r3, #4]
  561478:	e2877030 	add	r7, r7, #48	; 0x30
  56147c:	e1570008 	cmp	r7, r8
  561480:	1affff83 	bne	561294 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x85c>
  561484:	e59d602c 	ldr	r6, [sp, #44]
  561488:	e59d2028 	ldr	r2, [sp, #40]
  56148c:	e59d3010 	ldr	r3, [sp, #16]
  561490:	e5832068 	str	r2, [r3, #104]
  561494:	e59d7068 	ldr	r7, [sp, #104]
  561498:	e3570000 	cmp	r7, #0	; 0x0
  56149c:	0a00000f 	beq	5614e0 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xaa8>
  5614a0:	e5973000 	ldr	r3, [r7]
  5614a4:	e3a01001 	mov	r1, #1	; 0x1
  5614a8:	e513a00c 	ldr	sl, [r3, #-12]
  5614ac:	e087800a 	add	r8, r7, sl
  5614b0:	e2880004 	add	r0, r8, #4	; 0x4
  5614b4:	ebf895ef 	bl	386c78 <__aeabi_uwrite8+0x648>
  5614b8:	e3500000 	cmp	r0, #0	; 0x0
  5614bc:	1a000007 	bne	5614e0 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xaa8>
  5614c0:	e1a00008 	mov	r0, r8
  5614c4:	e797300a 	ldr	r3, [r7, sl]
  5614c8:	e1a0e00f 	mov	lr, pc
  5614cc:	e593f008 	ldr	pc, [r3, #8]
  5614d0:	e797300a 	ldr	r3, [r7, sl]
  5614d4:	e1a00008 	mov	r0, r8
  5614d8:	e1a0e00f 	mov	lr, pc
  5614dc:	e593f004 	ldr	pc, [r3, #4]
  5614e0:	e59d7060 	ldr	r7, [sp, #96]
  5614e4:	e3570000 	cmp	r7, #0	; 0x0
  5614e8:	0a00000f 	beq	56152c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xaf4>
  5614ec:	e5973000 	ldr	r3, [r7]
  5614f0:	e3a01001 	mov	r1, #1	; 0x1
  5614f4:	e513a00c 	ldr	sl, [r3, #-12]
  5614f8:	e087800a 	add	r8, r7, sl
  5614fc:	e2880004 	add	r0, r8, #4	; 0x4
  561500:	ebf895dc 	bl	386c78 <__aeabi_uwrite8+0x648>
  561504:	e3500000 	cmp	r0, #0	; 0x0
  561508:	1a000007 	bne	56152c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xaf4>
  56150c:	e1a00008 	mov	r0, r8
  561510:	e797300a 	ldr	r3, [r7, sl]
  561514:	e1a0e00f 	mov	lr, pc
  561518:	e593f008 	ldr	pc, [r3, #8]
  56151c:	e797300a 	ldr	r3, [r7, sl]
  561520:	e1a00008 	mov	r0, r8
  561524:	e1a0e00f 	mov	lr, pc
  561528:	e593f004 	ldr	pc, [r3, #4]
  56152c:	e59d7058 	ldr	r7, [sp, #88]
  561530:	e3570000 	cmp	r7, #0	; 0x0
  561534:	0a00000f 	beq	561578 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xb40>
  561538:	e5973000 	ldr	r3, [r7]
  56153c:	e3a01001 	mov	r1, #1	; 0x1
  561540:	e513a00c 	ldr	sl, [r3, #-12]
  561544:	e087800a 	add	r8, r7, sl
  561548:	e2880004 	add	r0, r8, #4	; 0x4
  56154c:	ebf895c9 	bl	386c78 <__aeabi_uwrite8+0x648>
  561550:	e3500000 	cmp	r0, #0	; 0x0
  561554:	1a000007 	bne	561578 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xb40>
  561558:	e1a00008 	mov	r0, r8
  56155c:	e797300a 	ldr	r3, [r7, sl]
  561560:	e1a0e00f 	mov	lr, pc
  561564:	e593f008 	ldr	pc, [r3, #8]
  561568:	e797300a 	ldr	r3, [r7, sl]
  56156c:	e1a00008 	mov	r0, r8
  561570:	e1a0e00f 	mov	lr, pc
  561574:	e593f004 	ldr	pc, [r3, #4]
  561578:	e59d7050 	ldr	r7, [sp, #80]
  56157c:	e3570000 	cmp	r7, #0	; 0x0
  561580:	0a00000f 	beq	5615c4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xb8c>
  561584:	e5973000 	ldr	r3, [r7]
  561588:	e3a01001 	mov	r1, #1	; 0x1
  56158c:	e513a00c 	ldr	sl, [r3, #-12]
  561590:	e087800a 	add	r8, r7, sl
  561594:	e2880004 	add	r0, r8, #4	; 0x4
  561598:	ebf895b6 	bl	386c78 <__aeabi_uwrite8+0x648>
  56159c:	e3500000 	cmp	r0, #0	; 0x0
  5615a0:	1a000007 	bne	5615c4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xb8c>
  5615a4:	e1a00008 	mov	r0, r8
  5615a8:	e797300a 	ldr	r3, [r7, sl]
  5615ac:	e1a0e00f 	mov	lr, pc
  5615b0:	e593f008 	ldr	pc, [r3, #8]
  5615b4:	e797300a 	ldr	r3, [r7, sl]
  5615b8:	e1a00008 	mov	r0, r8
  5615bc:	e1a0e00f 	mov	lr, pc
  5615c0:	e593f004 	ldr	pc, [r3, #4]
  5615c4:	e59d7048 	ldr	r7, [sp, #72]
  5615c8:	e3570000 	cmp	r7, #0	; 0x0
  5615cc:	0a00000f 	beq	561610 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xbd8>
  5615d0:	e5973000 	ldr	r3, [r7]
  5615d4:	e3a01001 	mov	r1, #1	; 0x1
  5615d8:	e513a00c 	ldr	sl, [r3, #-12]
  5615dc:	e087800a 	add	r8, r7, sl
  5615e0:	e2880004 	add	r0, r8, #4	; 0x4
  5615e4:	ebf895a3 	bl	386c78 <__aeabi_uwrite8+0x648>
  5615e8:	e3500000 	cmp	r0, #0	; 0x0
  5615ec:	1a000007 	bne	561610 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xbd8>
  5615f0:	e1a00008 	mov	r0, r8
  5615f4:	e797300a 	ldr	r3, [r7, sl]
  5615f8:	e1a0e00f 	mov	lr, pc
  5615fc:	e593f008 	ldr	pc, [r3, #8]
  561600:	e797300a 	ldr	r3, [r7, sl]
  561604:	e1a00008 	mov	r0, r8
  561608:	e1a0e00f 	mov	lr, pc
  56160c:	e593f004 	ldr	pc, [r3, #4]
  561610:	e59d7040 	ldr	r7, [sp, #64]
  561614:	e3570000 	cmp	r7, #0	; 0x0
  561618:	0afffea6 	beq	5610b8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x680>
  56161c:	e5973000 	ldr	r3, [r7]
  561620:	e3a01001 	mov	r1, #1	; 0x1
  561624:	e513a00c 	ldr	sl, [r3, #-12]
  561628:	e087800a 	add	r8, r7, sl
  56162c:	e2880004 	add	r0, r8, #4	; 0x4
  561630:	ebf89590 	bl	386c78 <__aeabi_uwrite8+0x648>
  561634:	e3500000 	cmp	r0, #0	; 0x0
  561638:	1afffe9e 	bne	5610b8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x680>
  56163c:	e1a00008 	mov	r0, r8
  561640:	e797300a 	ldr	r3, [r7, sl]
  561644:	e1a0e00f 	mov	lr, pc
  561648:	e593f008 	ldr	pc, [r3, #8]
  56164c:	e797300a 	ldr	r3, [r7, sl]
  561650:	e1a00008 	mov	r0, r8
  561654:	e1a0e00f 	mov	lr, pc
  561658:	e593f004 	ldr	pc, [r3, #4]
  56165c:	eafffe95 	b	5610b8 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x680>
  561660:	e1a01008 	mov	r1, r8
  561664:	e59d0030 	ldr	r0, [sp, #48]
  561668:	e3a02001 	mov	r2, #1	; 0x1
  56166c:	e59d3024 	ldr	r3, [sp, #36]
  561670:	eb00d2ae 	bl	596130 <_ZNSt6vectorI7LodMesh13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  561674:	eaffff86 	b	561494 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xa5c>
  561678:	e3a010a6 	mov	r1, #166	; 0xa6
  56167c:	e28d0034 	add	r0, sp, #52	; 0x34
  561680:	e890000d 	ldm	r0, {r0, r2, r3}
  561684:	ebf83f3d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  561688:	e59de010 	ldr	lr, [sp, #16]
  56168c:	e5162004 	ldr	r2, [r6, #-4]
  561690:	e59e100c 	ldr	r1, [lr, #12]
  561694:	eafffe5e 	b	561014 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x5dc>
  561698:	e1a00005 	mov	r0, r5
  56169c:	e7943006 	ldr	r3, [r4, r6]
  5616a0:	e1a0e00f 	mov	lr, pc
  5616a4:	e593f008 	ldr	pc, [r3, #8]
  5616a8:	e7943006 	ldr	r3, [r4, r6]
  5616ac:	e1a00005 	mov	r0, r5
  5616b0:	e1a0e00f 	mov	lr, pc
  5616b4:	e593f004 	ldr	pc, [r3, #4]
  5616b8:	eafffeda 	b	561228 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x7f0>
  5616bc:	e1a00004 	mov	r0, r4
  5616c0:	e7953006 	ldr	r3, [r5, r6]
  5616c4:	e1a0e00f 	mov	lr, pc
  5616c8:	e593f008 	ldr	pc, [r3, #8]
  5616cc:	e7953006 	ldr	r3, [r5, r6]
  5616d0:	e1a00004 	mov	r0, r4
  5616d4:	e1a0e00f 	mov	lr, pc
  5616d8:	e593f004 	ldr	pc, [r3, #4]
  5616dc:	eafffcfe 	b	560adc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xa4>
  5616e0:	e7943006 	ldr	r3, [r4, r6]
  5616e4:	e1a00005 	mov	r0, r5
  5616e8:	e1a0e00f 	mov	lr, pc
  5616ec:	e593f008 	ldr	pc, [r3, #8]
  5616f0:	e7943006 	ldr	r3, [r4, r6]
  5616f4:	e1a00005 	mov	r0, r5
  5616f8:	e1a0e00f 	mov	lr, pc
  5616fc:	e593f004 	ldr	pc, [r3, #4]
  561700:	e59d0010 	ldr	r0, [sp, #16]
  561704:	e590400c 	ldr	r4, [r0, #12]
  561708:	e3540000 	cmp	r4, #0	; 0x0
  56170c:	1afffd01 	bne	560b18 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xe0>
  561710:	e59f0258 	ldr	r0, [pc, #600]	; 561970 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf38>
  561714:	e3a010a6 	mov	r1, #166	; 0xa6
  561718:	e59f2254 	ldr	r2, [pc, #596]	; 561974 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf3c>
  56171c:	e59f3254 	ldr	r3, [pc, #596]	; 561978 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf40>
  561720:	e08f0000 	add	r0, pc, r0
  561724:	e08f2002 	add	r2, pc, r2
  561728:	e08f3003 	add	r3, pc, r3
  56172c:	ebf83f13 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  561730:	e59d2010 	ldr	r2, [sp, #16]
  561734:	e592400c 	ldr	r4, [r2, #12]
  561738:	eafffcf6 	b	560b18 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xe0>
  56173c:	e1a01006 	mov	r1, r6
  561740:	e3a03002 	mov	r3, #2	; 0x2
  561744:	e59d0018 	ldr	r0, [sp, #24]
  561748:	e1a02005 	mov	r2, r5
  56174c:	ebfc310d 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561750:	e1a01006 	mov	r1, r6
  561754:	e59d0018 	ldr	r0, [sp, #24]
  561758:	e1a02004 	mov	r2, r4
  56175c:	e3a03004 	mov	r3, #4	; 0x4
  561760:	ebfc3108 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561764:	e1a01006 	mov	r1, r6
  561768:	e59d0018 	ldr	r0, [sp, #24]
  56176c:	e3a03008 	mov	r3, #8	; 0x8
  561770:	e59d202c 	ldr	r2, [sp, #44]
  561774:	ebfc3103 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561778:	e1a01006 	mov	r1, r6
  56177c:	e59d0018 	ldr	r0, [sp, #24]
  561780:	e1a02009 	mov	r2, r9
  561784:	e3a03010 	mov	r3, #16	; 0x10
  561788:	ebfc30fe 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  56178c:	e1a01006 	mov	r1, r6
  561790:	e59d0018 	ldr	r0, [sp, #24]
  561794:	e28d20a4 	add	r2, sp, #164	; 0xa4
  561798:	e3a03001 	mov	r3, #1	; 0x1
  56179c:	ebfc30f9 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5617a0:	e59d0018 	ldr	r0, [sp, #24]
  5617a4:	e1a01006 	mov	r1, r6
  5617a8:	e28d2098 	add	r2, sp, #152	; 0x98
  5617ac:	e3a03020 	mov	r3, #32	; 0x20
  5617b0:	ebfc30f4 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5617b4:	e59d0020 	ldr	r0, [sp, #32]
  5617b8:	e5906004 	ldr	r6, [r0, #4]
  5617bc:	e3560001 	cmp	r6, #1	; 0x1
  5617c0:	1afffdc1 	bne	560ecc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x494>
  5617c4:	e1a01006 	mov	r1, r6
  5617c8:	e1a02005 	mov	r2, r5
  5617cc:	e3a03002 	mov	r3, #2	; 0x2
  5617d0:	e59d0018 	ldr	r0, [sp, #24]
  5617d4:	ebfc30eb 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5617d8:	e1a01006 	mov	r1, r6
  5617dc:	e59d0018 	ldr	r0, [sp, #24]
  5617e0:	e1a02004 	mov	r2, r4
  5617e4:	e3a03004 	mov	r3, #4	; 0x4
  5617e8:	ebfc30e6 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5617ec:	e1a01006 	mov	r1, r6
  5617f0:	e59d0018 	ldr	r0, [sp, #24]
  5617f4:	e3a03008 	mov	r3, #8	; 0x8
  5617f8:	e59d202c 	ldr	r2, [sp, #44]
  5617fc:	ebfc30e1 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561800:	e1a01006 	mov	r1, r6
  561804:	e59d0018 	ldr	r0, [sp, #24]
  561808:	e1a02009 	mov	r2, r9
  56180c:	e3a03010 	mov	r3, #16	; 0x10
  561810:	ebfc30dc 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561814:	e1a01006 	mov	r1, r6
  561818:	e1a03006 	mov	r3, r6
  56181c:	e59d0018 	ldr	r0, [sp, #24]
  561820:	e28d20a4 	add	r2, sp, #164	; 0xa4
  561824:	ebfc30d7 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561828:	e1a01006 	mov	r1, r6
  56182c:	e28d2098 	add	r2, sp, #152	; 0x98
  561830:	e59d0018 	ldr	r0, [sp, #24]
  561834:	e3a03020 	mov	r3, #32	; 0x20
  561838:	ebfc30d2 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  56183c:	e59d2020 	ldr	r2, [sp, #32]
  561840:	e5926004 	ldr	r6, [r2, #4]
  561844:	eafffda0 	b	560ecc <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x494>
  561848:	e59f312c 	ldr	r3, [pc, #300]	; 56197c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf44>
  56184c:	e59de020 	ldr	lr, [sp, #32]
  561850:	e7946003 	ldr	r6, [r4, r3]
  561854:	e59e7000 	ldr	r7, [lr]
  561858:	e5968000 	ldr	r8, [r6]
  56185c:	e2188001 	ands	r8, r8, #1	; 0x1
  561860:	0a00001f 	beq	5618e4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xeac>
  561864:	e59f5114 	ldr	r5, [pc, #276]	; 561980 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf48>
  561868:	e28d6084 	add	r6, sp, #132	; 0x84
  56186c:	e7942005 	ldr	r2, [r4, r5]
  561870:	e1a01007 	mov	r1, r7
  561874:	e1a00006 	mov	r0, r6
  561878:	eb093df1 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  56187c:	e59d0084 	ldr	r0, [sp, #132]
  561880:	e3500000 	cmp	r0, #0	; 0x0
  561884:	e58d0070 	str	r0, [sp, #112]
  561888:	0a000002 	beq	561898 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xe60>
  56188c:	e2800004 	add	r0, r0, #4	; 0x4
  561890:	e3a01001 	mov	r1, #1	; 0x1
  561894:	ebf894e9 	bl	386c40 <__aeabi_uwrite8+0x610>
  561898:	e59d2020 	ldr	r2, [sp, #32]
  56189c:	e28d0070 	add	r0, sp, #112	; 0x70
  5618a0:	e59de070 	ldr	lr, [sp, #112]
  5618a4:	e3a03000 	mov	r3, #0	; 0x0
  5618a8:	e59dc088 	ldr	ip, [sp, #136]
  5618ac:	e59d4020 	ldr	r4, [sp, #32]
  5618b0:	e5921014 	ldr	r1, [r2, #20]
  5618b4:	e5922018 	ldr	r2, [r2, #24]
  5618b8:	e584e014 	str	lr, [r4, #20]
  5618bc:	e584c018 	str	ip, [r4, #24]
  5618c0:	e58d3080 	str	r3, [sp, #128]
  5618c4:	e58d1070 	str	r1, [sp, #112]
  5618c8:	e58d2074 	str	r2, [sp, #116]
  5618cc:	e58d3078 	str	r3, [sp, #120]
  5618d0:	e58d307c 	str	r3, [sp, #124]
  5618d4:	eb093f20 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  5618d8:	e1a00006 	mov	r0, r6
  5618dc:	eb093f1e 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  5618e0:	eafffc5d 	b	560a5c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x24>
  5618e4:	e1a00006 	mov	r0, r6
  5618e8:	ebf83d72 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5618ec:	e3500000 	cmp	r0, #0	; 0x0
  5618f0:	0affffdb 	beq	561864 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xe2c>
  5618f4:	e59f5084 	ldr	r5, [pc, #132]	; 561980 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf48>
  5618f8:	e1a01008 	mov	r1, r8
  5618fc:	e7948005 	ldr	r8, [r4, r5]
  561900:	e1a00008 	mov	r0, r8
  561904:	ebfc2bba 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  561908:	e1a00006 	mov	r0, r6
  56190c:	ebf83e17 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  561910:	e59f306c 	ldr	r3, [pc, #108]	; 561984 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf4c>
  561914:	e1a00008 	mov	r0, r8
  561918:	e7941003 	ldr	r1, [r4, r3]
  56191c:	e59f3064 	ldr	r3, [pc, #100]	; 561988 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf50>
  561920:	e7942003 	ldr	r2, [r4, r3]
  561924:	ebf83c3d 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  561928:	eaffffce 	b	561868 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xe30>
  56192c:	00924a58 	.word	0x00924a58
  561930:	007d732c 	.word	0x007d732c
  561934:	007d7324 	.word	0x007d7324
  561938:	007d7348 	.word	0x007d7348
  56193c:	007d7314 	.word	0x007d7314
  561940:	007d73b0 	.word	0x007d73b0
  561944:	007d73d4 	.word	0x007d73d4
  561948:	007d73c4 	.word	0x007d73c4
  56194c:	007d7310 	.word	0x007d7310
  561950:	007d7318 	.word	0x007d7318
  561954:	007d7364 	.word	0x007d7364
  561958:	007d7288 	.word	0x007d7288
  56195c:	007d7284 	.word	0x007d7284
  561960:	007c8dec 	.word	0x007c8dec
  561964:	007ee9c8 	.word	0x007ee9c8
  561968:	007c8e0c 	.word	0x007c8e0c
  56196c:	007ed3f8 	.word	0x007ed3f8
  561970:	007c8674 	.word	0x007c8674
  561974:	007ee25c 	.word	0x007ee25c
  561978:	007c86a8 	.word	0x007c86a8
  56197c:	00000f54 	.word	0x00000f54
  561980:	00004470 	.word	0x00004470
  561984:	000045e4 	.word	0x000045e4
  561988:	00001838 	.word	0x00001838
  56198c:	007c836c 	.word	0x007c836c
  561990:	007edf54 	.word	0x007edf54
  561994:	007c83a0 	.word	0x007c83a0
  561998:	e28d40a4 	add	r4, sp, #164	; 0xa4
  56199c:	e1a03006 	mov	r3, r6
  5619a0:	e59d0018 	ldr	r0, [sp, #24]
  5619a4:	e1a01006 	mov	r1, r6
  5619a8:	e1a02004 	mov	r2, r4
  5619ac:	ebfc3075 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5619b0:	e59d0018 	ldr	r0, [sp, #24]
  5619b4:	e1a01006 	mov	r1, r6
  5619b8:	e1a02004 	mov	r2, r4
  5619bc:	e3a03004 	mov	r3, #4	; 0x4
  5619c0:	ebfc3070 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5619c4:	e59d0018 	ldr	r0, [sp, #24]
  5619c8:	e1a01006 	mov	r1, r6
  5619cc:	e1a02004 	mov	r2, r4
  5619d0:	e3a03008 	mov	r3, #8	; 0x8
  5619d4:	ebfc306b 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5619d8:	e59d0018 	ldr	r0, [sp, #24]
  5619dc:	e1a01006 	mov	r1, r6
  5619e0:	e1a02004 	mov	r2, r4
  5619e4:	e3a03010 	mov	r3, #16	; 0x10
  5619e8:	ebfc3066 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  5619ec:	e59d0018 	ldr	r0, [sp, #24]
  5619f0:	e1a01006 	mov	r1, r6
  5619f4:	e1a02004 	mov	r2, r4
  5619f8:	e3a03001 	mov	r3, #1	; 0x1
  5619fc:	ebfc3061 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561a00:	e59d0018 	ldr	r0, [sp, #24]
  561a04:	e1a01006 	mov	r1, r6
  561a08:	e1a02004 	mov	r2, r4
  561a0c:	e3a03020 	mov	r3, #32	; 0x20
  561a10:	ebfc305c 	bl	46db88 <_ZN35CustomSceneNodeAnimatorTrackBlender12createFilterEPN6glitch7collada18ISceneNodeAnimatorEiRKSt6vectorIPKc13GameAllocatorIS6_EEi>
  561a14:	eafffd2e 	b	560ed4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x49c>
  561a18:	e51f0094 	ldr	r0, [pc, #-148]	; 56198c <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf54>
  561a1c:	e28110a6 	add	r1, r1, #166	; 0xa6
  561a20:	e51f2098 	ldr	r2, [pc, #-152]	; 561990 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf58>
  561a24:	e51f3098 	ldr	r3, [pc, #-152]	; 561994 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0xf5c>
  561a28:	e08f0000 	add	r0, pc, r0
  561a2c:	e08f2002 	add	r2, pc, r2
  561a30:	e08f3003 	add	r3, pc, r3
  561a34:	ebf83e51 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  561a38:	e59d2010 	ldr	r2, [sp, #16]
  561a3c:	e592100c 	ldr	r1, [r2, #12]
  561a40:	eafffde7 	b	5611e4 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition+0x7ac>
