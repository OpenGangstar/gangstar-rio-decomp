/* _ZN7ASpriteC2EP11IFileStream
 * ASprite::ASprite(IFileStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33468
 * Address: 0x005eaccc  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 33468
 * Status: analysis listing
 */

005eaccc <_ZN7ASpriteC2EP11IFileStream>:
  5eaccc:	e59f30f8 	ldr	r3, [pc, #248]	; 5eadcc <_ZN7ASpriteC2EP11IFileStream+0x100>
  5eacd0:	e3e0c000 	mvn	ip, #0	; 0x0
  5eacd4:	e59f20f4 	ldr	r2, [pc, #244]	; 5eadd0 <_ZN7ASpriteC2EP11IFileStream+0x104>
  5eacd8:	e08f3003 	add	r3, pc, r3
  5eacdc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5eace0:	e7932002 	ldr	r2, [r3, r2]
  5eace4:	e1a05001 	mov	r5, r1
  5eace8:	e1a04000 	mov	r4, r0
  5eacec:	e3a0e001 	mov	lr, #1	; 0x1
  5eacf0:	e3a01000 	mov	r1, #0	; 0x0
  5eacf4:	e5c0e025 	strb	lr, [r0, #37]
  5eacf8:	e2822008 	add	r2, r2, #8	; 0x8
  5eacfc:	e580102c 	str	r1, [r0, #44]
  5ead00:	e1a00005 	mov	r0, r5
  5ead04:	e584c034 	str	ip, [r4, #52]
  5ead08:	e5c4e00c 	strb	lr, [r4, #12]
  5ead0c:	e584c030 	str	ip, [r4, #48]
  5ead10:	e5842000 	str	r2, [r4]
  5ead14:	e5841004 	str	r1, [r4, #4]
  5ead18:	e5841010 	str	r1, [r4, #16]
  5ead1c:	e5c41024 	strb	r1, [r4, #36]
  5ead20:	e5841028 	str	r1, [r4, #40]
  5ead24:	e5953000 	ldr	r3, [r5]
  5ead28:	e1a0e00f 	mov	lr, pc
  5ead2c:	e593f020 	ldr	pc, [r3, #32]
  5ead30:	e3a02000 	mov	r2, #0	; 0x0
  5ead34:	e3a03000 	mov	r3, #0	; 0x0
  5ead38:	e1a08000 	mov	r8, r0
  5ead3c:	e1a09001 	mov	r9, r1
  5ead40:	e1a00005 	mov	r0, r5
  5ead44:	e5951000 	ldr	r1, [r5]
  5ead48:	e1a0e00f 	mov	lr, pc
  5ead4c:	e591f01c 	ldr	pc, [r1, #28]
  5ead50:	e5953000 	ldr	r3, [r5]
  5ead54:	e1a00005 	mov	r0, r5
  5ead58:	e1a0e00f 	mov	lr, pc
  5ead5c:	e593f008 	ldr	pc, [r3, #8]
  5ead60:	e59f106c 	ldr	r1, [pc, #108]	; 5eadd4 <_ZN7ASpriteC2EP11IFileStream+0x108>
  5ead64:	e3a02f6f 	mov	r2, #444	; 0x1bc
  5ead68:	e3a03002 	mov	r3, #2	; 0x2
  5ead6c:	e08f1001 	add	r1, pc, r1
  5ead70:	ebf6854d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ead74:	e5953000 	ldr	r3, [r5]
  5ead78:	e5937014 	ldr	r7, [r3, #20]
  5ead7c:	e1a06000 	mov	r6, r0
  5ead80:	e1a00005 	mov	r0, r5
  5ead84:	e1a0e00f 	mov	lr, pc
  5ead88:	e593f008 	ldr	pc, [r3, #8]
  5ead8c:	e1a02000 	mov	r2, r0
  5ead90:	e1a03001 	mov	r3, r1
  5ead94:	e1a00005 	mov	r0, r5
  5ead98:	e1a01006 	mov	r1, r6
  5ead9c:	e12fff37 	blx	r7
  5eada0:	e1a02008 	mov	r2, r8
  5eada4:	e1a03009 	mov	r3, r9
  5eada8:	e1a00005 	mov	r0, r5
  5eadac:	e5951000 	ldr	r1, [r5]
  5eadb0:	e1a0e00f 	mov	lr, pc
  5eadb4:	e591f01c 	ldr	pc, [r1, #28]
  5eadb8:	e1a00004 	mov	r0, r4
  5eadbc:	e1a01006 	mov	r1, r6
  5eadc0:	eb0000f6 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5eadc4:	e1a00004 	mov	r0, r4
  5eadc8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5eadcc:	0089a7cc 	.word	0x0089a7cc
  5eadd0:	00000e44 	.word	0x00000e44
  5eadd4:	00768314 	.word	0x00768314
