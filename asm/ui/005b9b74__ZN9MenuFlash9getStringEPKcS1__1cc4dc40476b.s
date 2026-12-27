/* _ZN9MenuFlash9getStringEPKcS1_
 * MenuFlash::getString(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2282
 * Address: 0x005b9b74  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2282
 * Status: analysis listing
 */

005b9b74 <_ZN9MenuFlash9getStringEPKcS1_>:
  5b9b74:	e59fc088 	ldr	ip, [pc, #136]	; 5b9c04 <_ZN9MenuFlash9getStringEPKcS1_+0x90>
  5b9b78:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5b9b7c:	e92d4030 	push	{r4, r5, lr}
  5b9b80:	e79fc00c 	ldr	ip, [pc, ip]
  5b9b84:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5b9b88:	e3403001 	movt	r3, #1	; 0x1
  5b9b8c:	e59cc000 	ldr	ip, [ip]
  5b9b90:	e1a01002 	mov	r1, r2
  5b9b94:	e1a0000d 	mov	r0, sp
  5b9b98:	e28d2004 	add	r2, sp, #4	; 0x4
  5b9b9c:	e79c5003 	ldr	r5, [ip, r3]
  5b9ba0:	ebf8ed28 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5b9ba4:	e3a01000 	mov	r1, #0	; 0x0
  5b9ba8:	e1a0000d 	mov	r0, sp
  5b9bac:	ebfda910 	bl	523ff4 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb>
  5b9bb0:	e1a01000 	mov	r1, r0
  5b9bb4:	e1a00005 	mov	r0, r5
  5b9bb8:	ebfdaa62 	bl	524548 <_ZNK13StringManager9getStringEi>
  5b9bbc:	e59d4000 	ldr	r4, [sp]
  5b9bc0:	e59f3040 	ldr	r3, [pc, #64]	; 5b9c08 <_ZN9MenuFlash9getStringEPKcS1_+0x94>
  5b9bc4:	e244400c 	sub	r4, r4, #12	; 0xc
  5b9bc8:	e79f3003 	ldr	r3, [pc, r3]
  5b9bcc:	e1540003 	cmp	r4, r3
  5b9bd0:	1a000002 	bne	5b9be0 <_ZN9MenuFlash9getStringEPKcS1_+0x6c>
  5b9bd4:	e3a00000 	mov	r0, #0	; 0x0
  5b9bd8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5b9bdc:	e8bd8030 	pop	{r4, r5, pc}
  5b9be0:	e2840008 	add	r0, r4, #8	; 0x8
  5b9be4:	e3e01000 	mvn	r1, #0	; 0x0
  5b9be8:	eb1b28bc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5b9bec:	e3500000 	cmp	r0, #0	; 0x0
  5b9bf0:	cafffff7 	bgt	5b9bd4 <_ZN9MenuFlash9getStringEPKcS1_+0x60>
  5b9bf4:	e1a00004 	mov	r0, r4
  5b9bf8:	e3a01000 	mov	r1, #0	; 0x0
  5b9bfc:	ebf749df 	bl	38c380 <_Z10CustomFreePvi>
  5b9c00:	eafffff3 	b	5b9bd4 <_ZN9MenuFlash9getStringEPKcS1_+0x60>
  5b9c04:	008d0104 	.word	0x008d0104
  5b9c08:	008cfa94 	.word	0x008cfa94
