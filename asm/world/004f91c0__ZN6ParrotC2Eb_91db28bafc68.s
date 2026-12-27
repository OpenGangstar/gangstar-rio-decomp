/* _ZN6ParrotC2Eb
 * Parrot::Parrot(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28004
 * Address: 0x004f91c0  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28004
 * Status: analysis listing
 */

004f91c0 <_ZN6ParrotC2Eb>:
  4f91c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f91c4:	e59f5074 	ldr	r5, [pc, #116]	; 4f9240 <_ZN6ParrotC2Eb+0x80>
  4f91c8:	e1a04000 	mov	r4, r0
  4f91cc:	ebfff531 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f91d0:	e59f106c 	ldr	r1, [pc, #108]	; 4f9244 <_ZN6ParrotC2Eb+0x84>
  4f91d4:	e08f5005 	add	r5, pc, r5
  4f91d8:	e59f2068 	ldr	r2, [pc, #104]	; 4f9248 <_ZN6ParrotC2Eb+0x88>
  4f91dc:	e3a03000 	mov	r3, #0	; 0x0
  4f91e0:	e3e06000 	mvn	r6, #0	; 0x0
  4f91e4:	e5843130 	str	r3, [r4, #304]
  4f91e8:	e7951001 	ldr	r1, [r5, r1]
  4f91ec:	e3e07000 	mvn	r7, #0	; 0x0
  4f91f0:	e7952002 	ldr	r2, [r5, r2]
  4f91f4:	eddf7a10 	flds	s15, [pc, #64]
  4f91f8:	e2811008 	add	r1, r1, #8	; 0x8
  4f91fc:	e5841110 	str	r1, [r4, #272]
  4f9200:	e3a01f46 	mov	r1, #280	; 0x118
  4f9204:	e282ce16 	add	ip, r2, #352	; 0x160
  4f9208:	e584c004 	str	ip, [r4, #4]
  4f920c:	e3a050c8 	mov	r5, #200	; 0xc8
  4f9210:	e2822008 	add	r2, r2, #8	; 0x8
  4f9214:	e5845108 	str	r5, [r4, #264]
  4f9218:	e1a00004 	mov	r0, r4
  4f921c:	e18460f1 	strd	r6, [r4, r1]
  4f9220:	e5842000 	str	r2, [r4]
  4f9224:	edc47a4e 	fsts	s15, [r4, #312]
  4f9228:	e5843120 	str	r3, [r4, #288]
  4f922c:	e5843124 	str	r3, [r4, #292]
  4f9230:	e5843128 	str	r3, [r4, #296]
  4f9234:	e584312c 	str	r3, [r4, #300]
  4f9238:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f923c:	00000000 	.word	0x00000000
  4f9240:	0098c2d0 	.word	0x0098c2d0
  4f9244:	00002e28 	.word	0x00002e28
  4f9248:	00001c34 	.word	0x00001c34
