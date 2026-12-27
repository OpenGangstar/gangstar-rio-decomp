/* _ZN7ASpriteC1EP11IFileStream
 * ASprite::ASprite(IFileStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22905
 * Address: 0x005eadd8  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 22905
 * Status: analysis listing
 */

005eadd8 <_ZN7ASpriteC1EP11IFileStream>:
  5eadd8:	e59f30f8 	ldr	r3, [pc, #248]	; 5eaed8 <_ZN7ASpriteC1EP11IFileStream+0x100>
  5eaddc:	e3e0c000 	mvn	ip, #0	; 0x0
  5eade0:	e59f20f4 	ldr	r2, [pc, #244]	; 5eaedc <_ZN7ASpriteC1EP11IFileStream+0x104>
  5eade4:	e08f3003 	add	r3, pc, r3
  5eade8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5eadec:	e7932002 	ldr	r2, [r3, r2]
  5eadf0:	e1a05001 	mov	r5, r1
  5eadf4:	e1a04000 	mov	r4, r0
  5eadf8:	e3a0e001 	mov	lr, #1	; 0x1
  5eadfc:	e3a01000 	mov	r1, #0	; 0x0
  5eae00:	e5c0e025 	strb	lr, [r0, #37]
  5eae04:	e2822008 	add	r2, r2, #8	; 0x8
  5eae08:	e580102c 	str	r1, [r0, #44]
  5eae0c:	e1a00005 	mov	r0, r5
  5eae10:	e584c034 	str	ip, [r4, #52]
  5eae14:	e5c4e00c 	strb	lr, [r4, #12]
  5eae18:	e584c030 	str	ip, [r4, #48]
  5eae1c:	e5842000 	str	r2, [r4]
  5eae20:	e5841004 	str	r1, [r4, #4]
  5eae24:	e5841010 	str	r1, [r4, #16]
  5eae28:	e5c41024 	strb	r1, [r4, #36]
  5eae2c:	e5841028 	str	r1, [r4, #40]
  5eae30:	e5953000 	ldr	r3, [r5]
  5eae34:	e1a0e00f 	mov	lr, pc
  5eae38:	e593f020 	ldr	pc, [r3, #32]
  5eae3c:	e3a02000 	mov	r2, #0	; 0x0
  5eae40:	e3a03000 	mov	r3, #0	; 0x0
  5eae44:	e1a08000 	mov	r8, r0
  5eae48:	e1a09001 	mov	r9, r1
  5eae4c:	e1a00005 	mov	r0, r5
  5eae50:	e5951000 	ldr	r1, [r5]
  5eae54:	e1a0e00f 	mov	lr, pc
  5eae58:	e591f01c 	ldr	pc, [r1, #28]
  5eae5c:	e5953000 	ldr	r3, [r5]
  5eae60:	e1a00005 	mov	r0, r5
  5eae64:	e1a0e00f 	mov	lr, pc
  5eae68:	e593f008 	ldr	pc, [r3, #8]
  5eae6c:	e59f106c 	ldr	r1, [pc, #108]	; 5eaee0 <_ZN7ASpriteC1EP11IFileStream+0x108>
  5eae70:	e3a02f6f 	mov	r2, #444	; 0x1bc
  5eae74:	e3a03002 	mov	r3, #2	; 0x2
  5eae78:	e08f1001 	add	r1, pc, r1
  5eae7c:	ebf6850a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5eae80:	e5953000 	ldr	r3, [r5]
  5eae84:	e5937014 	ldr	r7, [r3, #20]
  5eae88:	e1a06000 	mov	r6, r0
  5eae8c:	e1a00005 	mov	r0, r5
  5eae90:	e1a0e00f 	mov	lr, pc
  5eae94:	e593f008 	ldr	pc, [r3, #8]
  5eae98:	e1a02000 	mov	r2, r0
  5eae9c:	e1a03001 	mov	r3, r1
  5eaea0:	e1a00005 	mov	r0, r5
  5eaea4:	e1a01006 	mov	r1, r6
  5eaea8:	e12fff37 	blx	r7
  5eaeac:	e1a02008 	mov	r2, r8
  5eaeb0:	e1a03009 	mov	r3, r9
  5eaeb4:	e1a00005 	mov	r0, r5
  5eaeb8:	e5951000 	ldr	r1, [r5]
  5eaebc:	e1a0e00f 	mov	lr, pc
  5eaec0:	e591f01c 	ldr	pc, [r1, #28]
  5eaec4:	e1a00004 	mov	r0, r4
  5eaec8:	e1a01006 	mov	r1, r6
  5eaecc:	eb0000b3 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5eaed0:	e1a00004 	mov	r0, r4
  5eaed4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5eaed8:	0089a6c0 	.word	0x0089a6c0
  5eaedc:	00000e44 	.word	0x00000e44
  5eaee0:	00768208 	.word	0x00768208
