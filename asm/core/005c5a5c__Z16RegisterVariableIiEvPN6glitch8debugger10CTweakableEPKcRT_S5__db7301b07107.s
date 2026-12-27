/* _Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_
 * void RegisterVariable<int>(glitch::debugger::CTweakable*, char const*, int&, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22494
 * Address: 0x005c5a5c  Size: 0x368
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:RegisterVariable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22494
 * Status: analysis listing
 */

005c5a5c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_>:
  5c5a5c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c5a60:	e24dd064 	sub	sp, sp, #100	; 0x64
  5c5a64:	e59fb34c 	ldr	fp, [pc, #844]	; 5c5db8 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x35c>
  5c5a68:	e58d0004 	str	r0, [sp, #4]
  5c5a6c:	e28d002c 	add	r0, sp, #44	; 0x2c
  5c5a70:	e58d2014 	str	r2, [sp, #20]
  5c5a74:	e28d2054 	add	r2, sp, #84	; 0x54
  5c5a78:	e58d1008 	str	r1, [sp, #8]
  5c5a7c:	e08fb00b 	add	fp, pc, fp
  5c5a80:	e58d000c 	str	r0, [sp, #12]
  5c5a84:	e58d3010 	str	r3, [sp, #16]
  5c5a88:	eb1aa3a3 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c5a8c:	e59d1004 	ldr	r1, [sp, #4]
  5c5a90:	e2819008 	add	r9, r1, #8	; 0x8
  5c5a94:	e591400c 	ldr	r4, [r1, #12]
  5c5a98:	e1a07009 	mov	r7, r9
  5c5a9c:	e3540000 	cmp	r4, #0	; 0x0
  5c5aa0:	01a04009 	moveq	r4, r9
  5c5aa4:	0a000015 	beq	5c5b00 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0xa4>
  5c5aa8:	e59da02c 	ldr	sl, [sp, #44]
  5c5aac:	e1a08009 	mov	r8, r9
  5c5ab0:	e51a600c 	ldr	r6, [sl, #-12]
  5c5ab4:	ea000000 	b	5c5abc <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x60>
  5c5ab8:	e1a04003 	mov	r4, r3
  5c5abc:	e5943010 	ldr	r3, [r4, #16]
  5c5ac0:	e1a0100a 	mov	r1, sl
  5c5ac4:	e1a00003 	mov	r0, r3
  5c5ac8:	e513500c 	ldr	r5, [r3, #-12]
  5c5acc:	e1560005 	cmp	r6, r5
  5c5ad0:	31a02006 	movcc	r2, r6
  5c5ad4:	21a02005 	movcs	r2, r5
  5c5ad8:	ebf6ac8d 	bl	370d14 <memcmp@plt>
  5c5adc:	e3500000 	cmp	r0, #0	; 0x0
  5c5ae0:	00660005 	rsbeq	r0, r6, r5
  5c5ae4:	e3500000 	cmp	r0, #0	; 0x0
  5c5ae8:	b594300c 	ldrlt	r3, [r4, #12]
  5c5aec:	b1a04008 	movlt	r4, r8
  5c5af0:	a5943008 	ldrge	r3, [r4, #8]
  5c5af4:	e1a08004 	mov	r8, r4
  5c5af8:	e3530000 	cmp	r3, #0	; 0x0
  5c5afc:	1affffed 	bne	5c5ab8 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x5c>
  5c5b00:	e1590004 	cmp	r9, r4
  5c5b04:	0a00006c 	beq	5c5cbc <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x260>
  5c5b08:	e59d000c 	ldr	r0, [sp, #12]
  5c5b0c:	e2841010 	add	r1, r4, #16	; 0x10
  5c5b10:	eb1aa233 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  5c5b14:	e3500000 	cmp	r0, #0	; 0x0
  5c5b18:	ba000067 	blt	5c5cbc <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x260>
  5c5b1c:	e59f6298 	ldr	r6, [pc, #664]	; 5c5dbc <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x360>
  5c5b20:	e59d502c 	ldr	r5, [sp, #44]
  5c5b24:	e79ba006 	ldr	sl, [fp, r6]
  5c5b28:	e245500c 	sub	r5, r5, #12	; 0xc
  5c5b2c:	e155000a 	cmp	r5, sl
  5c5b30:	1a00007c 	bne	5c5d28 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x2cc>
  5c5b34:	e1590004 	cmp	r9, r4
  5c5b38:	0a000061 	beq	5c5cc4 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x268>
  5c5b3c:	e59d0004 	ldr	r0, [sp, #4]
  5c5b40:	e28d4034 	add	r4, sp, #52	; 0x34
  5c5b44:	e28d205c 	add	r2, sp, #92	; 0x5c
  5c5b48:	e59d1008 	ldr	r1, [sp, #8]
  5c5b4c:	e2808004 	add	r8, r0, #4	; 0x4
  5c5b50:	e1a00004 	mov	r0, r4
  5c5b54:	eb1aa370 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c5b58:	e1a01004 	mov	r1, r4
  5c5b5c:	e1a00008 	mov	r0, r8
  5c5b60:	e28d5018 	add	r5, sp, #24	; 0x18
  5c5b64:	ebf8bd85 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  5c5b68:	e59d1014 	ldr	r1, [sp, #20]
  5c5b6c:	e79b2006 	ldr	r2, [fp, r6]
  5c5b70:	e3a03001 	mov	r3, #1	; 0x1
  5c5b74:	e58d3018 	str	r3, [sp, #24]
  5c5b78:	e58d101c 	str	r1, [sp, #28]
  5c5b7c:	e282200c 	add	r2, r2, #12	; 0xc
  5c5b80:	e58d2024 	str	r2, [sp, #36]
  5c5b84:	e2851008 	add	r1, r5, #8	; 0x8
  5c5b88:	e58d2020 	str	r2, [sp, #32]
  5c5b8c:	e1a04000 	mov	r4, r0
  5c5b90:	e2800008 	add	r0, r0, #8	; 0x8
  5c5b94:	e5843000 	str	r3, [r4]
  5c5b98:	e59d301c 	ldr	r3, [sp, #28]
  5c5b9c:	e5843004 	str	r3, [r4, #4]
  5c5ba0:	eb1aa6b5 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  5c5ba4:	e284000c 	add	r0, r4, #12	; 0xc
  5c5ba8:	e285100c 	add	r1, r5, #12	; 0xc
  5c5bac:	eb1aa6b2 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  5c5bb0:	e59d4024 	ldr	r4, [sp, #36]
  5c5bb4:	e244400c 	sub	r4, r4, #12	; 0xc
  5c5bb8:	e15a0004 	cmp	sl, r4
  5c5bbc:	1a000050 	bne	5c5d04 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x2a8>
  5c5bc0:	e59d4020 	ldr	r4, [sp, #32]
  5c5bc4:	e244400c 	sub	r4, r4, #12	; 0xc
  5c5bc8:	e15a0004 	cmp	sl, r4
  5c5bcc:	1a000070 	bne	5c5d94 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x338>
  5c5bd0:	e59d4034 	ldr	r4, [sp, #52]
  5c5bd4:	e244400c 	sub	r4, r4, #12	; 0xc
  5c5bd8:	e15a0004 	cmp	sl, r4
  5c5bdc:	1a000063 	bne	5c5d70 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x314>
  5c5be0:	e28db028 	add	fp, sp, #40	; 0x28
  5c5be4:	e59d1008 	ldr	r1, [sp, #8]
  5c5be8:	e1a0000b 	mov	r0, fp
  5c5bec:	e28d2050 	add	r2, sp, #80	; 0x50
  5c5bf0:	eb1aa349 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c5bf4:	e59d3004 	ldr	r3, [sp, #4]
  5c5bf8:	e593400c 	ldr	r4, [r3, #12]
  5c5bfc:	e3540000 	cmp	r4, #0	; 0x0
  5c5c00:	0a000011 	beq	5c5c4c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x1f0>
  5c5c04:	e59d8028 	ldr	r8, [sp, #40]
  5c5c08:	e518600c 	ldr	r6, [r8, #-12]
  5c5c0c:	e5943010 	ldr	r3, [r4, #16]
  5c5c10:	e1a01008 	mov	r1, r8
  5c5c14:	e1a00003 	mov	r0, r3
  5c5c18:	e513500c 	ldr	r5, [r3, #-12]
  5c5c1c:	e1560005 	cmp	r6, r5
  5c5c20:	31a02006 	movcc	r2, r6
  5c5c24:	21a02005 	movcs	r2, r5
  5c5c28:	ebf6ac39 	bl	370d14 <memcmp@plt>
  5c5c2c:	e3500000 	cmp	r0, #0	; 0x0
  5c5c30:	00660005 	rsbeq	r0, r6, r5
  5c5c34:	e3500000 	cmp	r0, #0	; 0x0
  5c5c38:	a1a07004 	movge	r7, r4
  5c5c3c:	b594400c 	ldrlt	r4, [r4, #12]
  5c5c40:	a5944008 	ldrge	r4, [r4, #8]
  5c5c44:	e3540000 	cmp	r4, #0	; 0x0
  5c5c48:	1affffef 	bne	5c5c0c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x1b0>
  5c5c4c:	e1590007 	cmp	r9, r7
  5c5c50:	0a000017 	beq	5c5cb4 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x258>
  5c5c54:	e1a0000b 	mov	r0, fp
  5c5c58:	e2871010 	add	r1, r7, #16	; 0x10
  5c5c5c:	eb1aa1e0 	bl	c6e3e4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x362a8>
  5c5c60:	e3500000 	cmp	r0, #0	; 0x0
  5c5c64:	ba000012 	blt	5c5cb4 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x258>
  5c5c68:	e59d4028 	ldr	r4, [sp, #40]
  5c5c6c:	e244400c 	sub	r4, r4, #12	; 0xc
  5c5c70:	e15a0004 	cmp	sl, r4
  5c5c74:	1a000034 	bne	5c5d4c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x2f0>
  5c5c78:	e1590007 	cmp	r9, r7
  5c5c7c:	0a00000a 	beq	5c5cac <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x250>
  5c5c80:	e59d0010 	ldr	r0, [sp, #16]
  5c5c84:	ebf6aa36 	bl	370564 <strlen@plt>
  5c5c88:	e59d1010 	ldr	r1, [sp, #16]
  5c5c8c:	e1a02000 	mov	r2, r0
  5c5c90:	e287001c 	add	r0, r7, #28	; 0x1c
  5c5c94:	eb1aa83b 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  5c5c98:	e59f1120 	ldr	r1, [pc, #288]	; 5c5dc0 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x364>
  5c5c9c:	e2870020 	add	r0, r7, #32	; 0x20
  5c5ca0:	e3a02000 	mov	r2, #0	; 0x0
  5c5ca4:	e08f1001 	add	r1, pc, r1
  5c5ca8:	eb1aa836 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  5c5cac:	e28dd064 	add	sp, sp, #100	; 0x64
  5c5cb0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c5cb4:	e1a07009 	mov	r7, r9
  5c5cb8:	eaffffea 	b	5c5c68 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x20c>
  5c5cbc:	e1a04009 	mov	r4, r9
  5c5cc0:	eaffff95 	b	5c5b1c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0xc0>
  5c5cc4:	e59d3004 	ldr	r3, [sp, #4]
  5c5cc8:	e28d5030 	add	r5, sp, #48	; 0x30
  5c5ccc:	e28d2058 	add	r2, sp, #88	; 0x58
  5c5cd0:	e59d1008 	ldr	r1, [sp, #8]
  5c5cd4:	e1a00005 	mov	r0, r5
  5c5cd8:	e593403c 	ldr	r4, [r3, #60]
  5c5cdc:	eb1aa30e 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c5ce0:	e1a01005 	mov	r1, r5
  5c5ce4:	e2844004 	add	r4, r4, #4	; 0x4
  5c5ce8:	e1a00004 	mov	r0, r4
  5c5cec:	ebf8bde9 	bl	3f5498 <_ZNSt6vectorISsSaISsEE9push_backERKSs>
  5c5cf0:	e59d0030 	ldr	r0, [sp, #48]
  5c5cf4:	e28d1048 	add	r1, sp, #72	; 0x48
  5c5cf8:	e240000c 	sub	r0, r0, #12	; 0xc
  5c5cfc:	eb1aa09d 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  5c5d00:	eaffff8d 	b	5c5b3c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0xe0>
  5c5d04:	e2840008 	add	r0, r4, #8	; 0x8
  5c5d08:	e3e01000 	mvn	r1, #0	; 0x0
  5c5d0c:	eb1af873 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c5d10:	e3500000 	cmp	r0, #0	; 0x0
  5c5d14:	caffffa9 	bgt	5c5bc0 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x164>
  5c5d18:	e1a00004 	mov	r0, r4
  5c5d1c:	e28d1044 	add	r1, sp, #68	; 0x44
  5c5d20:	eb1aa093 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5c5d24:	eaffffa5 	b	5c5bc0 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x164>
  5c5d28:	e2850008 	add	r0, r5, #8	; 0x8
  5c5d2c:	e3e01000 	mvn	r1, #0	; 0x0
  5c5d30:	eb1af86a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c5d34:	e3500000 	cmp	r0, #0	; 0x0
  5c5d38:	caffff7d 	bgt	5c5b34 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0xd8>
  5c5d3c:	e1a00005 	mov	r0, r5
  5c5d40:	e28d104c 	add	r1, sp, #76	; 0x4c
  5c5d44:	eb1aa08a 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5c5d48:	eaffff79 	b	5c5b34 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0xd8>
  5c5d4c:	e2840008 	add	r0, r4, #8	; 0x8
  5c5d50:	e3e01000 	mvn	r1, #0	; 0x0
  5c5d54:	eb1af861 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c5d58:	e3500000 	cmp	r0, #0	; 0x0
  5c5d5c:	caffffc5 	bgt	5c5c78 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x21c>
  5c5d60:	e1a00004 	mov	r0, r4
  5c5d64:	e28d1038 	add	r1, sp, #56	; 0x38
  5c5d68:	eb1aa081 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5c5d6c:	eaffffc1 	b	5c5c78 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x21c>
  5c5d70:	e2840008 	add	r0, r4, #8	; 0x8
  5c5d74:	e3e01000 	mvn	r1, #0	; 0x0
  5c5d78:	eb1af858 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c5d7c:	e3500000 	cmp	r0, #0	; 0x0
  5c5d80:	caffff96 	bgt	5c5be0 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x184>
  5c5d84:	e1a00004 	mov	r0, r4
  5c5d88:	e28d103c 	add	r1, sp, #60	; 0x3c
  5c5d8c:	eb1aa078 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5c5d90:	eaffff92 	b	5c5be0 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x184>
  5c5d94:	e2840008 	add	r0, r4, #8	; 0x8
  5c5d98:	e3e01000 	mvn	r1, #0	; 0x0
  5c5d9c:	eb1af84f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c5da0:	e3500000 	cmp	r0, #0	; 0x0
  5c5da4:	caffff89 	bgt	5c5bd0 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x174>
  5c5da8:	e1a00004 	mov	r0, r4
  5c5dac:	e28d1040 	add	r1, sp, #64	; 0x40
  5c5db0:	eb1aa06f 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5c5db4:	eaffff85 	b	5c5bd0 <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_+0x174>
  5c5db8:	008bfa28 	.word	0x008bfa28
  5c5dbc:	00004b4c 	.word	0x00004b4c
  5c5dc0:	007ae840 	.word	0x007ae840
