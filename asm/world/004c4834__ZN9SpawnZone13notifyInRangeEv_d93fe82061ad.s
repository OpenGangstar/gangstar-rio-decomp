/* _ZN9SpawnZone13notifyInRangeEv
 * SpawnZone::notifyInRange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32365
 * Address: 0x004c4834  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32365
 * Status: analysis listing
 */

004c4834 <_ZN9SpawnZone13notifyInRangeEv>:
  4c4834:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4c4838:	e59f307c 	ldr	r3, [pc, #124]	; 4c48bc <_ZN9SpawnZone13notifyInRangeEv+0x88>
  4c483c:	e5902050 	ldr	r2, [r0, #80]
  4c4840:	e1a05000 	mov	r5, r0
  4c4844:	e59f1074 	ldr	r1, [pc, #116]	; 4c48c0 <_ZN9SpawnZone13notifyInRangeEv+0x8c>
  4c4848:	e08f3003 	add	r3, pc, r3
  4c484c:	e1a06302 	lsl	r6, r2, #6
  4c4850:	e7938001 	ldr	r8, [r3, r1]
  4c4854:	e0466182 	sub	r6, r6, r2, lsl #3
  4c4858:	e0886006 	add	r6, r8, r6
  4c485c:	e59630b4 	ldr	r3, [r6, #180]
  4c4860:	e59620b8 	ldr	r2, [r6, #184]
  4c4864:	e0632002 	rsb	r2, r3, r2
  4c4868:	e1b02122 	lsrs	r2, r2, #2
  4c486c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4c4870:	e3a02000 	mov	r2, #0	; 0x0
  4c4874:	e28670b8 	add	r7, r6, #184	; 0xb8
  4c4878:	e1a04002 	mov	r4, r2
  4c487c:	e28660b4 	add	r6, r6, #180	; 0xb4
  4c4880:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  4c4884:	e1a01005 	mov	r1, r5
  4c4888:	e2844001 	add	r4, r4, #1	; 0x1
  4c488c:	e1a00303 	lsl	r0, r3, #6
  4c4890:	e0403183 	sub	r3, r0, r3, lsl #3
  4c4894:	e28300a0 	add	r0, r3, #160	; 0xa0
  4c4898:	e0880000 	add	r0, r8, r0
  4c489c:	ebffdd65 	bl	4bbe38 <_ZN13SpawnMetatype4GrabEP9SpawnZone>
  4c48a0:	e5963000 	ldr	r3, [r6]
  4c48a4:	e5971000 	ldr	r1, [r7]
  4c48a8:	e1a02004 	mov	r2, r4
  4c48ac:	e0631001 	rsb	r1, r3, r1
  4c48b0:	e1540141 	cmp	r4, r1, asr #2
  4c48b4:	3afffff1 	bcc	4c4880 <_ZN9SpawnZone13notifyInRangeEv+0x4c>
  4c48b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4c48bc:	009c0c5c 	.word	0x009c0c5c
  4c48c0:	000029f4 	.word	0x000029f4
