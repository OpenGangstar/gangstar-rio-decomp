/* _ZN3NPCC1Eb
 * NPC::NPC(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33425
 * Address: 0x004a7198  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33425
 * Status: analysis listing
 */

004a7198 <_ZN3NPCC1Eb>:
  4a7198:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a719c:	e59f5070 	ldr	r5, [pc, #112]	; 4a7214 <_ZN3NPCC1Eb+0x7c>
  4a71a0:	e1a04000 	mov	r4, r0
  4a71a4:	eb02f8d1 	bl	5654f0 <_ZN9CharacterC2Eb>
  4a71a8:	e59f1068 	ldr	r1, [pc, #104]	; 4a7218 <_ZN3NPCC1Eb+0x80>
  4a71ac:	e08f5005 	add	r5, pc, r5
  4a71b0:	e59f2064 	ldr	r2, [pc, #100]	; 4a721c <_ZN3NPCC1Eb+0x84>
  4a71b4:	e3a03000 	mov	r3, #0	; 0x0
  4a71b8:	e3e06000 	mvn	r6, #0	; 0x0
  4a71bc:	e5843b40 	str	r3, [r4, #2880]
  4a71c0:	e7951001 	ldr	r1, [r5, r1]
  4a71c4:	e3e07000 	mvn	r7, #0	; 0x0
  4a71c8:	e7952002 	ldr	r2, [r5, r2]
  4a71cc:	e1a00004 	mov	r0, r4
  4a71d0:	e2811008 	add	r1, r1, #8	; 0x8
  4a71d4:	e5841b20 	str	r1, [r4, #2848]
  4a71d8:	e3001b28 	movw	r1, #2856	; 0xb28
  4a71dc:	e282cf87 	add	ip, r2, #540	; 0x21c
  4a71e0:	e3e05000 	mvn	r5, #0	; 0x0
  4a71e4:	e584c004 	str	ip, [r4, #4]
  4a71e8:	e5845b18 	str	r5, [r4, #2840]
  4a71ec:	e2822008 	add	r2, r2, #8	; 0x8
  4a71f0:	e18460f1 	strd	r6, [r4, r1]
  4a71f4:	e5842000 	str	r2, [r4]
  4a71f8:	e5843b0c 	str	r3, [r4, #2828]
  4a71fc:	e5c43b14 	strb	r3, [r4, #2836]
  4a7200:	e5843b30 	str	r3, [r4, #2864]
  4a7204:	e5843b34 	str	r3, [r4, #2868]
  4a7208:	e5843b38 	str	r3, [r4, #2872]
  4a720c:	e5843b3c 	str	r3, [r4, #2876]
  4a7210:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a7214:	009de2f8 	.word	0x009de2f8
  4a7218:	00002e28 	.word	0x00002e28
  4a721c:	00003c1c 	.word	0x00003c1c
