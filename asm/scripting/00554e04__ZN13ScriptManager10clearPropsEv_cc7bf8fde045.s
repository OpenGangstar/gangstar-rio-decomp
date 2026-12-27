/* _ZN13ScriptManager10clearPropsEv
 * ScriptManager::clearProps()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34534
 * Address: 0x00554e04  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34534
 * Status: analysis listing
 */

00554e04 <_ZN13ScriptManager10clearPropsEv>:
  554e04:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  554e08:	e1a0a000 	mov	sl, r0
  554e0c:	e59004a8 	ldr	r0, [r0, #1192]
  554e10:	e59f80f8 	ldr	r8, [pc, #248]	; 554f10 <_ZN13ScriptManager10clearPropsEv+0x10c>
  554e14:	e3500000 	cmp	r0, #0	; 0x0
  554e18:	e08f8008 	add	r8, pc, r8
  554e1c:	0a000026 	beq	554ebc <_ZN13ScriptManager10clearPropsEv+0xb8>
  554e20:	e5104004 	ldr	r4, [r0, #-4]
  554e24:	e59f90e8 	ldr	r9, [pc, #232]	; 554f14 <_ZN13ScriptManager10clearPropsEv+0x110>
  554e28:	e0844084 	add	r4, r4, r4, lsl #1
  554e2c:	e0804104 	add	r4, r0, r4, lsl #2
  554e30:	ea00001d 	b	554eac <_ZN13ScriptManager10clearPropsEv+0xa8>
  554e34:	e5146004 	ldr	r6, [r4, #-4]
  554e38:	e7985009 	ldr	r5, [r8, r9]
  554e3c:	e246600c 	sub	r6, r6, #12	; 0xc
  554e40:	e1560005 	cmp	r6, r5
  554e44:	1a00001f 	bne	554ec8 <_ZN13ScriptManager10clearPropsEv+0xc4>
  554e48:	e5146008 	ldr	r6, [r4, #-8]
  554e4c:	e246600c 	sub	r6, r6, #12	; 0xc
  554e50:	e1560005 	cmp	r6, r5
  554e54:	1a000024 	bne	554eec <_ZN13ScriptManager10clearPropsEv+0xe8>
  554e58:	e514500c 	ldr	r5, [r4, #-12]
  554e5c:	e3550000 	cmp	r5, #0	; 0x0
  554e60:	0a00000f 	beq	554ea4 <_ZN13ScriptManager10clearPropsEv+0xa0>
  554e64:	e5953000 	ldr	r3, [r5]
  554e68:	e3a01001 	mov	r1, #1	; 0x1
  554e6c:	e513700c 	ldr	r7, [r3, #-12]
  554e70:	e0856007 	add	r6, r5, r7
  554e74:	e2860004 	add	r0, r6, #4	; 0x4
  554e78:	ebf8c77e 	bl	386c78 <__aeabi_uwrite8+0x648>
  554e7c:	e3500000 	cmp	r0, #0	; 0x0
  554e80:	1a000007 	bne	554ea4 <_ZN13ScriptManager10clearPropsEv+0xa0>
  554e84:	e1a00006 	mov	r0, r6
  554e88:	e7953007 	ldr	r3, [r5, r7]
  554e8c:	e1a0e00f 	mov	lr, pc
  554e90:	e593f008 	ldr	pc, [r3, #8]
  554e94:	e7953007 	ldr	r3, [r5, r7]
  554e98:	e1a00006 	mov	r0, r6
  554e9c:	e1a0e00f 	mov	lr, pc
  554ea0:	e593f004 	ldr	pc, [r3, #4]
  554ea4:	e59a04a8 	ldr	r0, [sl, #1192]
  554ea8:	e244400c 	sub	r4, r4, #12	; 0xc
  554eac:	e1500004 	cmp	r0, r4
  554eb0:	1affffdf 	bne	554e34 <_ZN13ScriptManager10clearPropsEv+0x30>
  554eb4:	e2400008 	sub	r0, r0, #8	; 0x8
  554eb8:	ebf8ddeb 	bl	38c66c <_ZdaPv>
  554ebc:	e3a03000 	mov	r3, #0	; 0x0
  554ec0:	e58a34a8 	str	r3, [sl, #1192]
  554ec4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  554ec8:	e2860008 	add	r0, r6, #8	; 0x8
  554ecc:	e3e01000 	mvn	r1, #0	; 0x0
  554ed0:	eb1cbc02 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554ed4:	e3500000 	cmp	r0, #0	; 0x0
  554ed8:	caffffda 	bgt	554e48 <_ZN13ScriptManager10clearPropsEv+0x44>
  554edc:	e1a00006 	mov	r0, r6
  554ee0:	e3a01000 	mov	r1, #0	; 0x0
  554ee4:	ebf8dd25 	bl	38c380 <_Z10CustomFreePvi>
  554ee8:	eaffffd6 	b	554e48 <_ZN13ScriptManager10clearPropsEv+0x44>
  554eec:	e2860008 	add	r0, r6, #8	; 0x8
  554ef0:	e3e01000 	mvn	r1, #0	; 0x0
  554ef4:	eb1cbbf9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  554ef8:	e3500000 	cmp	r0, #0	; 0x0
  554efc:	caffffd5 	bgt	554e58 <_ZN13ScriptManager10clearPropsEv+0x54>
  554f00:	e1a00006 	mov	r0, r6
  554f04:	e3a01000 	mov	r1, #0	; 0x0
  554f08:	ebf8dd1c 	bl	38c380 <_Z10CustomFreePvi>
  554f0c:	eaffffd1 	b	554e58 <_ZN13ScriptManager10clearPropsEv+0x54>
  554f10:	0093068c 	.word	0x0093068c
  554f14:	000041b8 	.word	0x000041b8
