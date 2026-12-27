/* _ZN4Data18StoryWaitCondition4readEP11IStreamBase
 * Data::StoryWaitCondition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12451
 * Address: 0x005f7a4c  Size: 0x3f4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitCondition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12451
 * Status: analysis listing
 */

005f7a4c <_ZN4Data18StoryWaitCondition4readEP11IStreamBase>:
  5f7a4c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f7a50:	e1a04001 	mov	r4, r1
  5f7a54:	e24dd034 	sub	sp, sp, #52	; 0x34
  5f7a58:	e2801004 	add	r1, r0, #4	; 0x4
  5f7a5c:	e3a03000 	mov	r3, #0	; 0x0
  5f7a60:	e1a05000 	mov	r5, r0
  5f7a64:	e594c000 	ldr	ip, [r4]
  5f7a68:	e1a00004 	mov	r0, r4
  5f7a6c:	e3a02004 	mov	r2, #4	; 0x4
  5f7a70:	e1a0e00f 	mov	lr, pc
  5f7a74:	e59cf014 	ldr	pc, [ip, #20]
  5f7a78:	e3a03001 	mov	r3, #1	; 0x1
  5f7a7c:	e3530000 	cmp	r3, #0	; 0x0
  5f7a80:	e58d3004 	str	r3, [sp, #4]
  5f7a84:	1a00000f 	bne	5f7ac8 <_ZN4Data18StoryWaitCondition4readEP11IStreamBase+0x7c>
  5f7a88:	e2853005 	add	r3, r5, #5	; 0x5
  5f7a8c:	e2852006 	add	r2, r5, #6	; 0x6
  5f7a90:	e5d20001 	ldrb	r0, [r2, #1]
  5f7a94:	e1530002 	cmp	r3, r2
  5f7a98:	e5531001 	ldrb	r1, [r3, #-1]
  5f7a9c:	e0201001 	eor	r1, r0, r1
  5f7aa0:	e5431001 	strb	r1, [r3, #-1]
  5f7aa4:	e5d20001 	ldrb	r0, [r2, #1]
  5f7aa8:	e0211000 	eor	r1, r1, r0
  5f7aac:	e5c21001 	strb	r1, [r2, #1]
  5f7ab0:	e5530001 	ldrb	r0, [r3, #-1]
  5f7ab4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f7ab8:	e0211000 	eor	r1, r1, r0
  5f7abc:	e5431001 	strb	r1, [r3, #-1]
  5f7ac0:	e2833001 	add	r3, r3, #1	; 0x1
  5f7ac4:	3afffff1 	bcc	5f7a90 <_ZN4Data18StoryWaitCondition4readEP11IStreamBase+0x44>
  5f7ac8:	e2857008 	add	r7, r5, #8	; 0x8
  5f7acc:	e594c000 	ldr	ip, [r4]
  5f7ad0:	e3a02004 	mov	r2, #4	; 0x4
  5f7ad4:	e3a03000 	mov	r3, #0	; 0x0
  5f7ad8:	e1a00004 	mov	r0, r4
  5f7adc:	e1a01007 	mov	r1, r7
  5f7ae0:	e1a0e00f 	mov	lr, pc
  5f7ae4:	e59cf014 	ldr	pc, [ip, #20]
  5f7ae8:	e28d602c 	add	r6, sp, #44	; 0x2c
  5f7aec:	e1a00007 	mov	r0, r7
  5f7af0:	e285700c 	add	r7, r5, #12	; 0xc
  5f7af4:	ebfd4133 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f7af8:	e594c000 	ldr	ip, [r4]
  5f7afc:	e3a02004 	mov	r2, #4	; 0x4
  5f7b00:	e3a03000 	mov	r3, #0	; 0x0
  5f7b04:	e1a00004 	mov	r0, r4
  5f7b08:	e1a01006 	mov	r1, r6
  5f7b0c:	e1a0e00f 	mov	lr, pc
  5f7b10:	e59cf014 	ldr	pc, [ip, #20]
  5f7b14:	e1a00006 	mov	r0, r6
  5f7b18:	eb0079a0 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7b1c:	e59d102c 	ldr	r1, [sp, #44]
  5f7b20:	e1a00007 	mov	r0, r7
  5f7b24:	e28d6028 	add	r6, sp, #40	; 0x28
  5f7b28:	ebfd437e 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7b2c:	e1a00007 	mov	r0, r7
  5f7b30:	eb0080eb 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7b34:	e59d202c 	ldr	r2, [sp, #44]
  5f7b38:	e3a03000 	mov	r3, #0	; 0x0
  5f7b3c:	e2857010 	add	r7, r5, #16	; 0x10
  5f7b40:	e1a01000 	mov	r1, r0
  5f7b44:	e1a00004 	mov	r0, r4
  5f7b48:	ebf65e34 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7b4c:	e594c000 	ldr	ip, [r4]
  5f7b50:	e3a02004 	mov	r2, #4	; 0x4
  5f7b54:	e3a03000 	mov	r3, #0	; 0x0
  5f7b58:	e1a00004 	mov	r0, r4
  5f7b5c:	e1a01006 	mov	r1, r6
  5f7b60:	e1a0e00f 	mov	lr, pc
  5f7b64:	e59cf014 	ldr	pc, [ip, #20]
  5f7b68:	e1a00006 	mov	r0, r6
  5f7b6c:	eb00798b 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7b70:	e59d1028 	ldr	r1, [sp, #40]
  5f7b74:	e1a00007 	mov	r0, r7
  5f7b78:	e28d6024 	add	r6, sp, #36	; 0x24
  5f7b7c:	ebfd4369 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7b80:	e1a00007 	mov	r0, r7
  5f7b84:	eb0080d6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7b88:	e59d2028 	ldr	r2, [sp, #40]
  5f7b8c:	e3a03000 	mov	r3, #0	; 0x0
  5f7b90:	e2857014 	add	r7, r5, #20	; 0x14
  5f7b94:	e1a01000 	mov	r1, r0
  5f7b98:	e1a00004 	mov	r0, r4
  5f7b9c:	ebf65e1f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7ba0:	e594c000 	ldr	ip, [r4]
  5f7ba4:	e3a02004 	mov	r2, #4	; 0x4
  5f7ba8:	e3a03000 	mov	r3, #0	; 0x0
  5f7bac:	e1a00004 	mov	r0, r4
  5f7bb0:	e1a01006 	mov	r1, r6
  5f7bb4:	e1a0e00f 	mov	lr, pc
  5f7bb8:	e59cf014 	ldr	pc, [ip, #20]
  5f7bbc:	e1a00006 	mov	r0, r6
  5f7bc0:	eb007976 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7bc4:	e59d1024 	ldr	r1, [sp, #36]
  5f7bc8:	e1a00007 	mov	r0, r7
  5f7bcc:	e28d6020 	add	r6, sp, #32	; 0x20
  5f7bd0:	ebfd4354 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7bd4:	e1a00007 	mov	r0, r7
  5f7bd8:	eb0080c1 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7bdc:	e59d2024 	ldr	r2, [sp, #36]
  5f7be0:	e3a03000 	mov	r3, #0	; 0x0
  5f7be4:	e2857018 	add	r7, r5, #24	; 0x18
  5f7be8:	e1a01000 	mov	r1, r0
  5f7bec:	e1a00004 	mov	r0, r4
  5f7bf0:	ebf65e0a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7bf4:	e594c000 	ldr	ip, [r4]
  5f7bf8:	e3a02004 	mov	r2, #4	; 0x4
  5f7bfc:	e3a03000 	mov	r3, #0	; 0x0
  5f7c00:	e1a00004 	mov	r0, r4
  5f7c04:	e1a01006 	mov	r1, r6
  5f7c08:	e1a0e00f 	mov	lr, pc
  5f7c0c:	e59cf014 	ldr	pc, [ip, #20]
  5f7c10:	e1a00006 	mov	r0, r6
  5f7c14:	eb007961 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7c18:	e59d1020 	ldr	r1, [sp, #32]
  5f7c1c:	e1a00007 	mov	r0, r7
  5f7c20:	e28d601c 	add	r6, sp, #28	; 0x1c
  5f7c24:	ebfd433f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7c28:	e1a00007 	mov	r0, r7
  5f7c2c:	eb0080ac 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7c30:	e59d2020 	ldr	r2, [sp, #32]
  5f7c34:	e3a03000 	mov	r3, #0	; 0x0
  5f7c38:	e285701c 	add	r7, r5, #28	; 0x1c
  5f7c3c:	e1a01000 	mov	r1, r0
  5f7c40:	e1a00004 	mov	r0, r4
  5f7c44:	ebf65df5 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7c48:	e594c000 	ldr	ip, [r4]
  5f7c4c:	e3a02004 	mov	r2, #4	; 0x4
  5f7c50:	e3a03000 	mov	r3, #0	; 0x0
  5f7c54:	e1a00004 	mov	r0, r4
  5f7c58:	e1a01006 	mov	r1, r6
  5f7c5c:	e1a0e00f 	mov	lr, pc
  5f7c60:	e59cf014 	ldr	pc, [ip, #20]
  5f7c64:	e1a00006 	mov	r0, r6
  5f7c68:	eb00794c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7c6c:	e59d101c 	ldr	r1, [sp, #28]
  5f7c70:	e1a00007 	mov	r0, r7
  5f7c74:	e28d6018 	add	r6, sp, #24	; 0x18
  5f7c78:	ebfd432a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7c7c:	e1a00007 	mov	r0, r7
  5f7c80:	eb008097 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7c84:	e59d201c 	ldr	r2, [sp, #28]
  5f7c88:	e3a03000 	mov	r3, #0	; 0x0
  5f7c8c:	e2857020 	add	r7, r5, #32	; 0x20
  5f7c90:	e1a01000 	mov	r1, r0
  5f7c94:	e1a00004 	mov	r0, r4
  5f7c98:	ebf65de0 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7c9c:	e594c000 	ldr	ip, [r4]
  5f7ca0:	e3a02004 	mov	r2, #4	; 0x4
  5f7ca4:	e3a03000 	mov	r3, #0	; 0x0
  5f7ca8:	e1a00004 	mov	r0, r4
  5f7cac:	e1a01006 	mov	r1, r6
  5f7cb0:	e1a0e00f 	mov	lr, pc
  5f7cb4:	e59cf014 	ldr	pc, [ip, #20]
  5f7cb8:	e1a00006 	mov	r0, r6
  5f7cbc:	eb007937 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7cc0:	e59d1018 	ldr	r1, [sp, #24]
  5f7cc4:	e1a00007 	mov	r0, r7
  5f7cc8:	e28d6014 	add	r6, sp, #20	; 0x14
  5f7ccc:	ebfd4315 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7cd0:	e1a00007 	mov	r0, r7
  5f7cd4:	eb008082 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7cd8:	e59d2018 	ldr	r2, [sp, #24]
  5f7cdc:	e3a03000 	mov	r3, #0	; 0x0
  5f7ce0:	e2857024 	add	r7, r5, #36	; 0x24
  5f7ce4:	e1a01000 	mov	r1, r0
  5f7ce8:	e1a00004 	mov	r0, r4
  5f7cec:	ebf65dcb 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7cf0:	e594c000 	ldr	ip, [r4]
  5f7cf4:	e3a02004 	mov	r2, #4	; 0x4
  5f7cf8:	e3a03000 	mov	r3, #0	; 0x0
  5f7cfc:	e1a00004 	mov	r0, r4
  5f7d00:	e1a01006 	mov	r1, r6
  5f7d04:	e1a0e00f 	mov	lr, pc
  5f7d08:	e59cf014 	ldr	pc, [ip, #20]
  5f7d0c:	e1a00006 	mov	r0, r6
  5f7d10:	eb007922 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7d14:	e59d1014 	ldr	r1, [sp, #20]
  5f7d18:	e1a00007 	mov	r0, r7
  5f7d1c:	e28d6010 	add	r6, sp, #16	; 0x10
  5f7d20:	ebfd4300 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7d24:	e1a00007 	mov	r0, r7
  5f7d28:	eb00806d 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7d2c:	e59d2014 	ldr	r2, [sp, #20]
  5f7d30:	e3a03000 	mov	r3, #0	; 0x0
  5f7d34:	e2857028 	add	r7, r5, #40	; 0x28
  5f7d38:	e1a01000 	mov	r1, r0
  5f7d3c:	e1a00004 	mov	r0, r4
  5f7d40:	ebf65db6 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7d44:	e594c000 	ldr	ip, [r4]
  5f7d48:	e3a02004 	mov	r2, #4	; 0x4
  5f7d4c:	e3a03000 	mov	r3, #0	; 0x0
  5f7d50:	e1a00004 	mov	r0, r4
  5f7d54:	e1a01006 	mov	r1, r6
  5f7d58:	e1a0e00f 	mov	lr, pc
  5f7d5c:	e59cf014 	ldr	pc, [ip, #20]
  5f7d60:	e1a00006 	mov	r0, r6
  5f7d64:	eb00790d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7d68:	e59d1010 	ldr	r1, [sp, #16]
  5f7d6c:	e1a00007 	mov	r0, r7
  5f7d70:	e28d600c 	add	r6, sp, #12	; 0xc
  5f7d74:	ebfd42eb 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7d78:	e1a00007 	mov	r0, r7
  5f7d7c:	eb008058 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7d80:	e59d2010 	ldr	r2, [sp, #16]
  5f7d84:	e3a03000 	mov	r3, #0	; 0x0
  5f7d88:	e285702c 	add	r7, r5, #44	; 0x2c
  5f7d8c:	e2855030 	add	r5, r5, #48	; 0x30
  5f7d90:	e1a01000 	mov	r1, r0
  5f7d94:	e1a00004 	mov	r0, r4
  5f7d98:	ebf65da0 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7d9c:	e594c000 	ldr	ip, [r4]
  5f7da0:	e3a02004 	mov	r2, #4	; 0x4
  5f7da4:	e3a03000 	mov	r3, #0	; 0x0
  5f7da8:	e1a00004 	mov	r0, r4
  5f7dac:	e1a01006 	mov	r1, r6
  5f7db0:	e1a0e00f 	mov	lr, pc
  5f7db4:	e59cf014 	ldr	pc, [ip, #20]
  5f7db8:	e1a00006 	mov	r0, r6
  5f7dbc:	eb0078f7 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7dc0:	e59d100c 	ldr	r1, [sp, #12]
  5f7dc4:	e1a00007 	mov	r0, r7
  5f7dc8:	e28d6008 	add	r6, sp, #8	; 0x8
  5f7dcc:	ebfd42d5 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7dd0:	e1a00007 	mov	r0, r7
  5f7dd4:	eb008042 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7dd8:	e59d200c 	ldr	r2, [sp, #12]
  5f7ddc:	e3a03000 	mov	r3, #0	; 0x0
  5f7de0:	e1a01000 	mov	r1, r0
  5f7de4:	e1a00004 	mov	r0, r4
  5f7de8:	ebf65d8c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7dec:	e3a02004 	mov	r2, #4	; 0x4
  5f7df0:	e3a03000 	mov	r3, #0	; 0x0
  5f7df4:	e594c000 	ldr	ip, [r4]
  5f7df8:	e1a00004 	mov	r0, r4
  5f7dfc:	e1a01006 	mov	r1, r6
  5f7e00:	e1a0e00f 	mov	lr, pc
  5f7e04:	e59cf014 	ldr	pc, [ip, #20]
  5f7e08:	e1a00006 	mov	r0, r6
  5f7e0c:	eb0078e3 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7e10:	e59d1008 	ldr	r1, [sp, #8]
  5f7e14:	e1a00005 	mov	r0, r5
  5f7e18:	ebfd42c2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7e1c:	e1a00005 	mov	r0, r5
  5f7e20:	eb00802f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7e24:	e59d2008 	ldr	r2, [sp, #8]
  5f7e28:	e3a03000 	mov	r3, #0	; 0x0
  5f7e2c:	e1a01000 	mov	r1, r0
  5f7e30:	e1a00004 	mov	r0, r4
  5f7e34:	ebf65d79 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7e38:	e28dd034 	add	sp, sp, #52	; 0x34
  5f7e3c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
