/* _ZN6ParrotC1Eb
 * Parrot::Parrot(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3712
 * Address: 0x004f924c  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3712
 * Status: analysis listing
 */

004f924c <_ZN6ParrotC1Eb>:
  4f924c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f9250:	e59f5074 	ldr	r5, [pc, #116]	; 4f92cc <_ZN6ParrotC1Eb+0x80>
  4f9254:	e1a04000 	mov	r4, r0
  4f9258:	ebfff50e 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f925c:	e59f106c 	ldr	r1, [pc, #108]	; 4f92d0 <_ZN6ParrotC1Eb+0x84>
  4f9260:	e08f5005 	add	r5, pc, r5
  4f9264:	e59f2068 	ldr	r2, [pc, #104]	; 4f92d4 <_ZN6ParrotC1Eb+0x88>
  4f9268:	e3a03000 	mov	r3, #0	; 0x0
  4f926c:	e3e06000 	mvn	r6, #0	; 0x0
  4f9270:	e5843130 	str	r3, [r4, #304]
  4f9274:	e7951001 	ldr	r1, [r5, r1]
  4f9278:	e3e07000 	mvn	r7, #0	; 0x0
  4f927c:	e7952002 	ldr	r2, [r5, r2]
  4f9280:	eddf7a10 	flds	s15, [pc, #64]
  4f9284:	e2811008 	add	r1, r1, #8	; 0x8
  4f9288:	e5841110 	str	r1, [r4, #272]
  4f928c:	e3a01f46 	mov	r1, #280	; 0x118
  4f9290:	e282ce16 	add	ip, r2, #352	; 0x160
  4f9294:	e584c004 	str	ip, [r4, #4]
  4f9298:	e3a050c8 	mov	r5, #200	; 0xc8
  4f929c:	e2822008 	add	r2, r2, #8	; 0x8
  4f92a0:	e5845108 	str	r5, [r4, #264]
  4f92a4:	e1a00004 	mov	r0, r4
  4f92a8:	e18460f1 	strd	r6, [r4, r1]
  4f92ac:	e5842000 	str	r2, [r4]
  4f92b0:	edc47a4e 	fsts	s15, [r4, #312]
  4f92b4:	e5843120 	str	r3, [r4, #288]
  4f92b8:	e5843124 	str	r3, [r4, #292]
  4f92bc:	e5843128 	str	r3, [r4, #296]
  4f92c0:	e584312c 	str	r3, [r4, #300]
  4f92c4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f92c8:	00000000 	.word	0x00000000
  4f92cc:	0098c244 	.word	0x0098c244
  4f92d0:	00002e28 	.word	0x00002e28
  4f92d4:	00001c34 	.word	0x00001c34
