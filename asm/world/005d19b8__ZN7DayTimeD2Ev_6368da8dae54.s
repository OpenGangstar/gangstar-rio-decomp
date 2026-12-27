/* _ZN7DayTimeD2Ev
 * DayTime::~DayTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18963
 * Address: 0x005d19b8  Size: 0x2e0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 18963
 * Status: analysis listing
 */

005d19b8 <_ZN7DayTimeD2Ev>:
  5d19b8:	e59f32d0 	ldr	r3, [pc, #720]	; 5d1c90 <_ZN7DayTimeD2Ev+0x2d8>
  5d19bc:	e59f22d0 	ldr	r2, [pc, #720]	; 5d1c94 <_ZN7DayTimeD2Ev+0x2dc>
  5d19c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5d19c4:	e08f3003 	add	r3, pc, r3
  5d19c8:	e1a04000 	mov	r4, r0
  5d19cc:	e5900194 	ldr	r0, [r0, #404]
  5d19d0:	e7932002 	ldr	r2, [r3, r2]
  5d19d4:	e3500000 	cmp	r0, #0	; 0x0
  5d19d8:	e2822008 	add	r2, r2, #8	; 0x8
  5d19dc:	e5842000 	str	r2, [r4]
  5d19e0:	0a000001 	beq	5d19ec <_ZN7DayTimeD2Ev+0x34>
  5d19e4:	e3a01000 	mov	r1, #0	; 0x0
  5d19e8:	ebf6ea64 	bl	38c380 <_Z10CustomFreePvi>
  5d19ec:	e5940188 	ldr	r0, [r4, #392]
  5d19f0:	e3500000 	cmp	r0, #0	; 0x0
  5d19f4:	0a000001 	beq	5d1a00 <_ZN7DayTimeD2Ev+0x48>
  5d19f8:	e3a01000 	mov	r1, #0	; 0x0
  5d19fc:	ebf6ea5f 	bl	38c380 <_Z10CustomFreePvi>
  5d1a00:	e5945180 	ldr	r5, [r4, #384]
  5d1a04:	e3550000 	cmp	r5, #0	; 0x0
  5d1a08:	0a000007 	beq	5d1a2c <_ZN7DayTimeD2Ev+0x74>
  5d1a0c:	e5953000 	ldr	r3, [r5]
  5d1a10:	e3a01001 	mov	r1, #1	; 0x1
  5d1a14:	e513700c 	ldr	r7, [r3, #-12]
  5d1a18:	e0856007 	add	r6, r5, r7
  5d1a1c:	e2860004 	add	r0, r6, #4	; 0x4
  5d1a20:	ebf6d494 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1a24:	e3500000 	cmp	r0, #0	; 0x0
  5d1a28:	0a00007d 	beq	5d1c24 <_ZN7DayTimeD2Ev+0x26c>
  5d1a2c:	e5945104 	ldr	r5, [r4, #260]
  5d1a30:	e2848f41 	add	r8, r4, #260	; 0x104
  5d1a34:	e3550000 	cmp	r5, #0	; 0x0
  5d1a38:	0a000007 	beq	5d1a5c <_ZN7DayTimeD2Ev+0xa4>
  5d1a3c:	e5953000 	ldr	r3, [r5]
  5d1a40:	e3a01001 	mov	r1, #1	; 0x1
  5d1a44:	e513700c 	ldr	r7, [r3, #-12]
  5d1a48:	e0856007 	add	r6, r5, r7
  5d1a4c:	e2860004 	add	r0, r6, #4	; 0x4
  5d1a50:	ebf6d488 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1a54:	e3500000 	cmp	r0, #0	; 0x0
  5d1a58:	0a000083 	beq	5d1c6c <_ZN7DayTimeD2Ev+0x2b4>
  5d1a5c:	e5185004 	ldr	r5, [r8, #-4]
  5d1a60:	e3550000 	cmp	r5, #0	; 0x0
  5d1a64:	0a000007 	beq	5d1a88 <_ZN7DayTimeD2Ev+0xd0>
  5d1a68:	e5953000 	ldr	r3, [r5]
  5d1a6c:	e3a01001 	mov	r1, #1	; 0x1
  5d1a70:	e513700c 	ldr	r7, [r3, #-12]
  5d1a74:	e0856007 	add	r6, r5, r7
  5d1a78:	e2860004 	add	r0, r6, #4	; 0x4
  5d1a7c:	ebf6d47d 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1a80:	e3500000 	cmp	r0, #0	; 0x0
  5d1a84:	0a00006f 	beq	5d1c48 <_ZN7DayTimeD2Ev+0x290>
  5d1a88:	e59450fc 	ldr	r5, [r4, #252]
  5d1a8c:	e3550000 	cmp	r5, #0	; 0x0
  5d1a90:	0a000007 	beq	5d1ab4 <_ZN7DayTimeD2Ev+0xfc>
  5d1a94:	e5953000 	ldr	r3, [r5]
  5d1a98:	e3a01001 	mov	r1, #1	; 0x1
  5d1a9c:	e513700c 	ldr	r7, [r3, #-12]
  5d1aa0:	e0856007 	add	r6, r5, r7
  5d1aa4:	e2860004 	add	r0, r6, #4	; 0x4
  5d1aa8:	ebf6d472 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1aac:	e3500000 	cmp	r0, #0	; 0x0
  5d1ab0:	0a000052 	beq	5d1c00 <_ZN7DayTimeD2Ev+0x248>
  5d1ab4:	e59450f8 	ldr	r5, [r4, #248]
  5d1ab8:	e3550000 	cmp	r5, #0	; 0x0
  5d1abc:	0a000007 	beq	5d1ae0 <_ZN7DayTimeD2Ev+0x128>
  5d1ac0:	e5953000 	ldr	r3, [r5]
  5d1ac4:	e3a01001 	mov	r1, #1	; 0x1
  5d1ac8:	e513700c 	ldr	r7, [r3, #-12]
  5d1acc:	e0856007 	add	r6, r5, r7
  5d1ad0:	e2860004 	add	r0, r6, #4	; 0x4
  5d1ad4:	ebf6d467 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1ad8:	e3500000 	cmp	r0, #0	; 0x0
  5d1adc:	0a00003e 	beq	5d1bdc <_ZN7DayTimeD2Ev+0x224>
  5d1ae0:	e59450f4 	ldr	r5, [r4, #244]
  5d1ae4:	e3550000 	cmp	r5, #0	; 0x0
  5d1ae8:	0a000007 	beq	5d1b0c <_ZN7DayTimeD2Ev+0x154>
  5d1aec:	e5953000 	ldr	r3, [r5]
  5d1af0:	e3a01001 	mov	r1, #1	; 0x1
  5d1af4:	e513700c 	ldr	r7, [r3, #-12]
  5d1af8:	e0856007 	add	r6, r5, r7
  5d1afc:	e2860004 	add	r0, r6, #4	; 0x4
  5d1b00:	ebf6d45c 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1b04:	e3500000 	cmp	r0, #0	; 0x0
  5d1b08:	0a00002a 	beq	5d1bb8 <_ZN7DayTimeD2Ev+0x200>
  5d1b0c:	e59450f0 	ldr	r5, [r4, #240]
  5d1b10:	e3550000 	cmp	r5, #0	; 0x0
  5d1b14:	0a000007 	beq	5d1b38 <_ZN7DayTimeD2Ev+0x180>
  5d1b18:	e5953000 	ldr	r3, [r5]
  5d1b1c:	e3a01001 	mov	r1, #1	; 0x1
  5d1b20:	e5137010 	ldr	r7, [r3, #-16]
  5d1b24:	e0856007 	add	r6, r5, r7
  5d1b28:	e2860004 	add	r0, r6, #4	; 0x4
  5d1b2c:	ebf6d451 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1b30:	e3500000 	cmp	r0, #0	; 0x0
  5d1b34:	0a000016 	beq	5d1b94 <_ZN7DayTimeD2Ev+0x1dc>
  5d1b38:	e59450ec 	ldr	r5, [r4, #236]
  5d1b3c:	e3550000 	cmp	r5, #0	; 0x0
  5d1b40:	0a000007 	beq	5d1b64 <_ZN7DayTimeD2Ev+0x1ac>
  5d1b44:	e5953000 	ldr	r3, [r5]
  5d1b48:	e3a01001 	mov	r1, #1	; 0x1
  5d1b4c:	e5137010 	ldr	r7, [r3, #-16]
  5d1b50:	e0856007 	add	r6, r5, r7
  5d1b54:	e2860004 	add	r0, r6, #4	; 0x4
  5d1b58:	ebf6d446 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d1b5c:	e3500000 	cmp	r0, #0	; 0x0
  5d1b60:	0a000001 	beq	5d1b6c <_ZN7DayTimeD2Ev+0x1b4>
  5d1b64:	e1a00004 	mov	r0, r4
  5d1b68:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d1b6c:	e1a00006 	mov	r0, r6
  5d1b70:	e7953007 	ldr	r3, [r5, r7]
  5d1b74:	e1a0e00f 	mov	lr, pc
  5d1b78:	e593f008 	ldr	pc, [r3, #8]
  5d1b7c:	e7953007 	ldr	r3, [r5, r7]
  5d1b80:	e1a00006 	mov	r0, r6
  5d1b84:	e1a0e00f 	mov	lr, pc
  5d1b88:	e593f004 	ldr	pc, [r3, #4]
  5d1b8c:	e1a00004 	mov	r0, r4
  5d1b90:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5d1b94:	e1a00006 	mov	r0, r6
  5d1b98:	e7953007 	ldr	r3, [r5, r7]
  5d1b9c:	e1a0e00f 	mov	lr, pc
  5d1ba0:	e593f008 	ldr	pc, [r3, #8]
  5d1ba4:	e7953007 	ldr	r3, [r5, r7]
  5d1ba8:	e1a00006 	mov	r0, r6
  5d1bac:	e1a0e00f 	mov	lr, pc
  5d1bb0:	e593f004 	ldr	pc, [r3, #4]
  5d1bb4:	eaffffdf 	b	5d1b38 <_ZN7DayTimeD2Ev+0x180>
  5d1bb8:	e1a00006 	mov	r0, r6
  5d1bbc:	e7953007 	ldr	r3, [r5, r7]
  5d1bc0:	e1a0e00f 	mov	lr, pc
  5d1bc4:	e593f008 	ldr	pc, [r3, #8]
  5d1bc8:	e7953007 	ldr	r3, [r5, r7]
  5d1bcc:	e1a00006 	mov	r0, r6
  5d1bd0:	e1a0e00f 	mov	lr, pc
  5d1bd4:	e593f004 	ldr	pc, [r3, #4]
  5d1bd8:	eaffffcb 	b	5d1b0c <_ZN7DayTimeD2Ev+0x154>
  5d1bdc:	e1a00006 	mov	r0, r6
  5d1be0:	e7953007 	ldr	r3, [r5, r7]
  5d1be4:	e1a0e00f 	mov	lr, pc
  5d1be8:	e593f008 	ldr	pc, [r3, #8]
  5d1bec:	e7953007 	ldr	r3, [r5, r7]
  5d1bf0:	e1a00006 	mov	r0, r6
  5d1bf4:	e1a0e00f 	mov	lr, pc
  5d1bf8:	e593f004 	ldr	pc, [r3, #4]
  5d1bfc:	eaffffb7 	b	5d1ae0 <_ZN7DayTimeD2Ev+0x128>
  5d1c00:	e1a00006 	mov	r0, r6
  5d1c04:	e7953007 	ldr	r3, [r5, r7]
  5d1c08:	e1a0e00f 	mov	lr, pc
  5d1c0c:	e593f008 	ldr	pc, [r3, #8]
  5d1c10:	e7953007 	ldr	r3, [r5, r7]
  5d1c14:	e1a00006 	mov	r0, r6
  5d1c18:	e1a0e00f 	mov	lr, pc
  5d1c1c:	e593f004 	ldr	pc, [r3, #4]
  5d1c20:	eaffffa3 	b	5d1ab4 <_ZN7DayTimeD2Ev+0xfc>
  5d1c24:	e1a00006 	mov	r0, r6
  5d1c28:	e7953007 	ldr	r3, [r5, r7]
  5d1c2c:	e1a0e00f 	mov	lr, pc
  5d1c30:	e593f008 	ldr	pc, [r3, #8]
  5d1c34:	e7953007 	ldr	r3, [r5, r7]
  5d1c38:	e1a00006 	mov	r0, r6
  5d1c3c:	e1a0e00f 	mov	lr, pc
  5d1c40:	e593f004 	ldr	pc, [r3, #4]
  5d1c44:	eaffff78 	b	5d1a2c <_ZN7DayTimeD2Ev+0x74>
  5d1c48:	e1a00006 	mov	r0, r6
  5d1c4c:	e7953007 	ldr	r3, [r5, r7]
  5d1c50:	e1a0e00f 	mov	lr, pc
  5d1c54:	e593f008 	ldr	pc, [r3, #8]
  5d1c58:	e7953007 	ldr	r3, [r5, r7]
  5d1c5c:	e1a00006 	mov	r0, r6
  5d1c60:	e1a0e00f 	mov	lr, pc
  5d1c64:	e593f004 	ldr	pc, [r3, #4]
  5d1c68:	eaffff86 	b	5d1a88 <_ZN7DayTimeD2Ev+0xd0>
  5d1c6c:	e1a00006 	mov	r0, r6
  5d1c70:	e7953007 	ldr	r3, [r5, r7]
  5d1c74:	e1a0e00f 	mov	lr, pc
  5d1c78:	e593f008 	ldr	pc, [r3, #8]
  5d1c7c:	e7953007 	ldr	r3, [r5, r7]
  5d1c80:	e1a00006 	mov	r0, r6
  5d1c84:	e1a0e00f 	mov	lr, pc
  5d1c88:	e593f004 	ldr	pc, [r3, #4]
  5d1c8c:	eaffff72 	b	5d1a5c <_ZN7DayTimeD2Ev+0xa4>
  5d1c90:	008b3ae0 	.word	0x008b3ae0
  5d1c94:	00000de4 	.word	0x00000de4
