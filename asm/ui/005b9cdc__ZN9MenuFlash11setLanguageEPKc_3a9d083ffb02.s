/* _ZN9MenuFlash11setLanguageEPKc
 * MenuFlash::setLanguage(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27449
 * Address: 0x005b9cdc  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27449
 * Status: analysis listing
 */

005b9cdc <_ZN9MenuFlash11setLanguageEPKc>:
  5b9cdc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b9ce0:	e59f40b8 	ldr	r4, [pc, #184]	; 5b9da0 <_ZN9MenuFlash11setLanguageEPKc+0xc4>
  5b9ce4:	e59f60b8 	ldr	r6, [pc, #184]	; 5b9da4 <_ZN9MenuFlash11setLanguageEPKc+0xc8>
  5b9ce8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5b9cec:	e08f4004 	add	r4, pc, r4
  5b9cf0:	e3403001 	movt	r3, #1	; 0x1
  5b9cf4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5b9cf8:	e794c006 	ldr	ip, [r4, r6]
  5b9cfc:	e28d2004 	add	r2, sp, #4	; 0x4
  5b9d00:	e1a0000d 	mov	r0, sp
  5b9d04:	e59cc000 	ldr	ip, [ip]
  5b9d08:	e79c3003 	ldr	r3, [ip, r3]
  5b9d0c:	e593701c 	ldr	r7, [r3, #28]
  5b9d10:	ebf8eccc 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5b9d14:	e1a0000d 	mov	r0, sp
  5b9d18:	e3a01000 	mov	r1, #0	; 0x0
  5b9d1c:	ebfda8b4 	bl	523ff4 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb>
  5b9d20:	e59f3080 	ldr	r3, [pc, #128]	; 5b9da8 <_ZN9MenuFlash11setLanguageEPKc+0xcc>
  5b9d24:	e59d8000 	ldr	r8, [sp]
  5b9d28:	e7943003 	ldr	r3, [r4, r3]
  5b9d2c:	e248800c 	sub	r8, r8, #12	; 0xc
  5b9d30:	e1580003 	cmp	r8, r3
  5b9d34:	e1a05000 	mov	r5, r0
  5b9d38:	1a00000f 	bne	5b9d7c <_ZN9MenuFlash11setLanguageEPKc+0xa0>
  5b9d3c:	e1550007 	cmp	r5, r7
  5b9d40:	0a00000a 	beq	5b9d70 <_ZN9MenuFlash11setLanguageEPKc+0x94>
  5b9d44:	e7942006 	ldr	r2, [r4, r6]
  5b9d48:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5b9d4c:	e3403001 	movt	r3, #1	; 0x1
  5b9d50:	e1a01005 	mov	r1, r5
  5b9d54:	e5922000 	ldr	r2, [r2]
  5b9d58:	e7924003 	ldr	r4, [r2, r3]
  5b9d5c:	e1a00004 	mov	r0, r4
  5b9d60:	ebfda80a 	bl	523d90 <_ZN13StringManager8loadPackEj>
  5b9d64:	e1a00004 	mov	r0, r4
  5b9d68:	e1a01005 	mov	r1, r5
  5b9d6c:	ebfda89d 	bl	523fe8 <_ZN13StringManager10switchPackEj>
  5b9d70:	e3a00001 	mov	r0, #1	; 0x1
  5b9d74:	e28dd008 	add	sp, sp, #8	; 0x8
  5b9d78:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b9d7c:	e2880008 	add	r0, r8, #8	; 0x8
  5b9d80:	e3e01000 	mvn	r1, #0	; 0x0
  5b9d84:	eb1b2855 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b9d88:	e3500000 	cmp	r0, #0	; 0x0
  5b9d8c:	caffffea 	bgt	5b9d3c <_ZN9MenuFlash11setLanguageEPKc+0x60>
  5b9d90:	e1a00008 	mov	r0, r8
  5b9d94:	e3a01000 	mov	r1, #0	; 0x0
  5b9d98:	ebf74978 	bl	38c380 <_Z10CustomFreePvi>
  5b9d9c:	eaffffe6 	b	5b9d3c <_ZN9MenuFlash11setLanguageEPKc+0x60>
  5b9da0:	008cb7b8 	.word	0x008cb7b8
  5b9da4:	000047e0 	.word	0x000047e0
  5b9da8:	000041b8 	.word	0x000041b8
