/* _ZN7DayTimeD1Ev
 * DayTime::~DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26137
 * Address: 0x005d1c98  Size: 0x2e0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 26137
 * Status: analysis listing
 */

005d1c98 <_ZN7DayTimeD1Ev>:
  5d1c98:	e59f32d0 	ldr	r3, [pc, #720]	; 5d1f70 <_ZN7DayTimeD1Ev+0x2d8>
  5d1c9c:	e59f22d0 	ldr	r2, [pc, #720]	; 5d1f74 <_ZN7DayTimeD1Ev+0x2dc>
  5d1ca0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5d1ca4:	e08f3003 	add	r3, pc, r3
  5d1ca8:	e1a04000 	mov	r4, r0
  5d1cac:	e5900194 	ldr	r0, [r0, #404]
  5d1cb0:	e7932002 	ldr	r2, [r3, r2]
  5d1cb4:	e3500000 	cmp	r0, #0	; 0x0
  5d1cb8:	e2822008 	add	r2, r2, #8	; 0x8
  5d1cbc:	e5842000 	str	r2, [r4]
  5d1cc0:	0a000001 	beq	5d1ccc <_ZN7DayTimeD1Ev+0x34>
  5d1cc4:	e3a01000 	mov	r1, #0	; 0x0
  5d1cc8:	ebf6e9ac 	bl	38c380 <_Z10CustomFreePvi>
  5d1ccc:	e5940188 	ldr	r0, [r4, #392]
  5d1cd0:	e3500000 	cmp	r0, #0	; 0x0
  5d1cd4:	0a000001 	beq	5d1ce0 <_ZN7DayTimeD1Ev+0x48>
  5d1cd8:	e3a01000 	mov	r1, #0	; 0x0
  5d1cdc:	ebf6e9a7 	bl	38c380 <_Z10CustomFreePvi>
  5d1ce0:	e5945180 	ldr	r5, [r4, #384]
  5d1ce4:	e3550000 	cmp	r5, #0	; 0x0
  5d1ce8:	0a000007 	beq	5d1d0c <_ZN7DayTimeD1Ev+0x74>
  5d1cec:	e5953000 	ldr	r3, [r5]
  5d1cf0:	e3a01001 	mov	r1, #1	; 0x1
  5d1cf4:	e513700c 	ldr	r7, [r3, #-12]
  5d1cf8:	e0856007 	add	r6, r5, r7
  5d1cfc:	e2860004 	add	r0, r6, #4	; 0x4
  5d1d00:	ebf6d3dc 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1d04:	e3500000 	cmp	r0, #0	; 0x0
  5d1d08:	0a00007d 	beq	5d1f04 <_ZN7DayTimeD1Ev+0x26c>
  5d1d0c:	e5945104 	ldr	r5, [r4, #260]
  5d1d10:	e2848f41 	add	r8, r4, #260	; 0x104
  5d1d14:	e3550000 	cmp	r5, #0	; 0x0
  5d1d18:	0a000007 	beq	5d1d3c <_ZN7DayTimeD1Ev+0xa4>
  5d1d1c:	e5953000 	ldr	r3, [r5]
  5d1d20:	e3a01001 	mov	r1, #1	; 0x1
  5d1d24:	e513700c 	ldr	r7, [r3, #-12]
  5d1d28:	e0856007 	add	r6, r5, r7
  5d1d2c:	e2860004 	add	r0, r6, #4	; 0x4
  5d1d30:	ebf6d3d0 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1d34:	e3500000 	cmp	r0, #0	; 0x0
  5d1d38:	0a000083 	beq	5d1f4c <_ZN7DayTimeD1Ev+0x2b4>
  5d1d3c:	e5185004 	ldr	r5, [r8, #-4]
  5d1d40:	e3550000 	cmp	r5, #0	; 0x0
  5d1d44:	0a000007 	beq	5d1d68 <_ZN7DayTimeD1Ev+0xd0>
  5d1d48:	e5953000 	ldr	r3, [r5]
  5d1d4c:	e3a01001 	mov	r1, #1	; 0x1
  5d1d50:	e513700c 	ldr	r7, [r3, #-12]
  5d1d54:	e0856007 	add	r6, r5, r7
  5d1d58:	e2860004 	add	r0, r6, #4	; 0x4
  5d1d5c:	ebf6d3c5 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1d60:	e3500000 	cmp	r0, #0	; 0x0
  5d1d64:	0a00006f 	beq	5d1f28 <_ZN7DayTimeD1Ev+0x290>
  5d1d68:	e59450fc 	ldr	r5, [r4, #252]
  5d1d6c:	e3550000 	cmp	r5, #0	; 0x0
  5d1d70:	0a000007 	beq	5d1d94 <_ZN7DayTimeD1Ev+0xfc>
  5d1d74:	e5953000 	ldr	r3, [r5]
  5d1d78:	e3a01001 	mov	r1, #1	; 0x1
  5d1d7c:	e513700c 	ldr	r7, [r3, #-12]
  5d1d80:	e0856007 	add	r6, r5, r7
  5d1d84:	e2860004 	add	r0, r6, #4	; 0x4
  5d1d88:	ebf6d3ba 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1d8c:	e3500000 	cmp	r0, #0	; 0x0
  5d1d90:	0a000052 	beq	5d1ee0 <_ZN7DayTimeD1Ev+0x248>
  5d1d94:	e59450f8 	ldr	r5, [r4, #248]
  5d1d98:	e3550000 	cmp	r5, #0	; 0x0
  5d1d9c:	0a000007 	beq	5d1dc0 <_ZN7DayTimeD1Ev+0x128>
  5d1da0:	e5953000 	ldr	r3, [r5]
  5d1da4:	e3a01001 	mov	r1, #1	; 0x1
  5d1da8:	e513700c 	ldr	r7, [r3, #-12]
  5d1dac:	e0856007 	add	r6, r5, r7
  5d1db0:	e2860004 	add	r0, r6, #4	; 0x4
  5d1db4:	ebf6d3af 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1db8:	e3500000 	cmp	r0, #0	; 0x0
  5d1dbc:	0a00003e 	beq	5d1ebc <_ZN7DayTimeD1Ev+0x224>
  5d1dc0:	e59450f4 	ldr	r5, [r4, #244]
  5d1dc4:	e3550000 	cmp	r5, #0	; 0x0
  5d1dc8:	0a000007 	beq	5d1dec <_ZN7DayTimeD1Ev+0x154>
  5d1dcc:	e5953000 	ldr	r3, [r5]
  5d1dd0:	e3a01001 	mov	r1, #1	; 0x1
  5d1dd4:	e513700c 	ldr	r7, [r3, #-12]
  5d1dd8:	e0856007 	add	r6, r5, r7
  5d1ddc:	e2860004 	add	r0, r6, #4	; 0x4
  5d1de0:	ebf6d3a4 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1de4:	e3500000 	cmp	r0, #0	; 0x0
  5d1de8:	0a00002a 	beq	5d1e98 <_ZN7DayTimeD1Ev+0x200>
  5d1dec:	e59450f0 	ldr	r5, [r4, #240]
  5d1df0:	e3550000 	cmp	r5, #0	; 0x0
  5d1df4:	0a000007 	beq	5d1e18 <_ZN7DayTimeD1Ev+0x180>
  5d1df8:	e5953000 	ldr	r3, [r5]
  5d1dfc:	e3a01001 	mov	r1, #1	; 0x1
  5d1e00:	e5137010 	ldr	r7, [r3, #-16]
  5d1e04:	e0856007 	add	r6, r5, r7
  5d1e08:	e2860004 	add	r0, r6, #4	; 0x4
  5d1e0c:	ebf6d399 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1e10:	e3500000 	cmp	r0, #0	; 0x0
  5d1e14:	0a000016 	beq	5d1e74 <_ZN7DayTimeD1Ev+0x1dc>
  5d1e18:	e59450ec 	ldr	r5, [r4, #236]
  5d1e1c:	e3550000 	cmp	r5, #0	; 0x0
  5d1e20:	0a000007 	beq	5d1e44 <_ZN7DayTimeD1Ev+0x1ac>
  5d1e24:	e5953000 	ldr	r3, [r5]
  5d1e28:	e3a01001 	mov	r1, #1	; 0x1
  5d1e2c:	e5137010 	ldr	r7, [r3, #-16]
  5d1e30:	e0856007 	add	r6, r5, r7
  5d1e34:	e2860004 	add	r0, r6, #4	; 0x4
  5d1e38:	ebf6d38e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1e3c:	e3500000 	cmp	r0, #0	; 0x0
  5d1e40:	0a000001 	beq	5d1e4c <_ZN7DayTimeD1Ev+0x1b4>
  5d1e44:	e1a00004 	mov	r0, r4
  5d1e48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d1e4c:	e1a00006 	mov	r0, r6
  5d1e50:	e7953007 	ldr	r3, [r5, r7]
  5d1e54:	e1a0e00f 	mov	lr, pc
  5d1e58:	e593f008 	ldr	pc, [r3, #8]
  5d1e5c:	e7953007 	ldr	r3, [r5, r7]
  5d1e60:	e1a00006 	mov	r0, r6
  5d1e64:	e1a0e00f 	mov	lr, pc
  5d1e68:	e593f004 	ldr	pc, [r3, #4]
  5d1e6c:	e1a00004 	mov	r0, r4
  5d1e70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d1e74:	e1a00006 	mov	r0, r6
  5d1e78:	e7953007 	ldr	r3, [r5, r7]
  5d1e7c:	e1a0e00f 	mov	lr, pc
  5d1e80:	e593f008 	ldr	pc, [r3, #8]
  5d1e84:	e7953007 	ldr	r3, [r5, r7]
  5d1e88:	e1a00006 	mov	r0, r6
  5d1e8c:	e1a0e00f 	mov	lr, pc
  5d1e90:	e593f004 	ldr	pc, [r3, #4]
  5d1e94:	eaffffdf 	b	5d1e18 <_ZN7DayTimeD1Ev+0x180>
  5d1e98:	e1a00006 	mov	r0, r6
  5d1e9c:	e7953007 	ldr	r3, [r5, r7]
  5d1ea0:	e1a0e00f 	mov	lr, pc
  5d1ea4:	e593f008 	ldr	pc, [r3, #8]
  5d1ea8:	e7953007 	ldr	r3, [r5, r7]
  5d1eac:	e1a00006 	mov	r0, r6
  5d1eb0:	e1a0e00f 	mov	lr, pc
  5d1eb4:	e593f004 	ldr	pc, [r3, #4]
  5d1eb8:	eaffffcb 	b	5d1dec <_ZN7DayTimeD1Ev+0x154>
  5d1ebc:	e1a00006 	mov	r0, r6
  5d1ec0:	e7953007 	ldr	r3, [r5, r7]
  5d1ec4:	e1a0e00f 	mov	lr, pc
  5d1ec8:	e593f008 	ldr	pc, [r3, #8]
  5d1ecc:	e7953007 	ldr	r3, [r5, r7]
  5d1ed0:	e1a00006 	mov	r0, r6
  5d1ed4:	e1a0e00f 	mov	lr, pc
  5d1ed8:	e593f004 	ldr	pc, [r3, #4]
  5d1edc:	eaffffb7 	b	5d1dc0 <_ZN7DayTimeD1Ev+0x128>
  5d1ee0:	e1a00006 	mov	r0, r6
  5d1ee4:	e7953007 	ldr	r3, [r5, r7]
  5d1ee8:	e1a0e00f 	mov	lr, pc
  5d1eec:	e593f008 	ldr	pc, [r3, #8]
  5d1ef0:	e7953007 	ldr	r3, [r5, r7]
  5d1ef4:	e1a00006 	mov	r0, r6
  5d1ef8:	e1a0e00f 	mov	lr, pc
  5d1efc:	e593f004 	ldr	pc, [r3, #4]
  5d1f00:	eaffffa3 	b	5d1d94 <_ZN7DayTimeD1Ev+0xfc>
  5d1f04:	e1a00006 	mov	r0, r6
  5d1f08:	e7953007 	ldr	r3, [r5, r7]
  5d1f0c:	e1a0e00f 	mov	lr, pc
  5d1f10:	e593f008 	ldr	pc, [r3, #8]
  5d1f14:	e7953007 	ldr	r3, [r5, r7]
  5d1f18:	e1a00006 	mov	r0, r6
  5d1f1c:	e1a0e00f 	mov	lr, pc
  5d1f20:	e593f004 	ldr	pc, [r3, #4]
  5d1f24:	eaffff78 	b	5d1d0c <_ZN7DayTimeD1Ev+0x74>
  5d1f28:	e1a00006 	mov	r0, r6
  5d1f2c:	e7953007 	ldr	r3, [r5, r7]
  5d1f30:	e1a0e00f 	mov	lr, pc
  5d1f34:	e593f008 	ldr	pc, [r3, #8]
  5d1f38:	e7953007 	ldr	r3, [r5, r7]
  5d1f3c:	e1a00006 	mov	r0, r6
  5d1f40:	e1a0e00f 	mov	lr, pc
  5d1f44:	e593f004 	ldr	pc, [r3, #4]
  5d1f48:	eaffff86 	b	5d1d68 <_ZN7DayTimeD1Ev+0xd0>
  5d1f4c:	e1a00006 	mov	r0, r6
  5d1f50:	e7953007 	ldr	r3, [r5, r7]
  5d1f54:	e1a0e00f 	mov	lr, pc
  5d1f58:	e593f008 	ldr	pc, [r3, #8]
  5d1f5c:	e7953007 	ldr	r3, [r5, r7]
  5d1f60:	e1a00006 	mov	r0, r6
  5d1f64:	e1a0e00f 	mov	lr, pc
  5d1f68:	e593f004 	ldr	pc, [r3, #4]
  5d1f6c:	eaffff72 	b	5d1d3c <_ZN7DayTimeD1Ev+0xa4>
  5d1f70:	008b3800 	.word	0x008b3800
  5d1f74:	00000de4 	.word	0x00000de4
