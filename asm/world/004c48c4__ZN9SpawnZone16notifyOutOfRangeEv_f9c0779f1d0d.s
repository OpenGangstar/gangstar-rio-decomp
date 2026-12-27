/* _ZN9SpawnZone16notifyOutOfRangeEv
 * SpawnZone::notifyOutOfRange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32163
 * Address: 0x004c48c4  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32163
 * Status: analysis listing
 */

004c48c4 <_ZN9SpawnZone16notifyOutOfRangeEv>:
  4c48c4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4c48c8:	e59f3074 	ldr	r3, [pc, #116]	; 4c4944 <_ZN9SpawnZone16notifyOutOfRangeEv+0x80>
  4c48cc:	e5902050 	ldr	r2, [r0, #80]
  4c48d0:	e59f1070 	ldr	r1, [pc, #112]	; 4c4948 <_ZN9SpawnZone16notifyOutOfRangeEv+0x84>
  4c48d4:	e08f3003 	add	r3, pc, r3
  4c48d8:	e1a05302 	lsl	r5, r2, #6
  4c48dc:	e7937001 	ldr	r7, [r3, r1]
  4c48e0:	e0455182 	sub	r5, r5, r2, lsl #3
  4c48e4:	e0875005 	add	r5, r7, r5
  4c48e8:	e59530b4 	ldr	r3, [r5, #180]
  4c48ec:	e59520b8 	ldr	r2, [r5, #184]
  4c48f0:	e0632002 	rsb	r2, r3, r2
  4c48f4:	e1b02122 	lsrs	r2, r2, #2
  4c48f8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4c48fc:	e3a02000 	mov	r2, #0	; 0x0
  4c4900:	e28560b8 	add	r6, r5, #184	; 0xb8
  4c4904:	e1a04002 	mov	r4, r2
  4c4908:	e28550b4 	add	r5, r5, #180	; 0xb4
  4c490c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  4c4910:	e2844001 	add	r4, r4, #1	; 0x1
  4c4914:	e1a00303 	lsl	r0, r3, #6
  4c4918:	e0403183 	sub	r3, r0, r3, lsl #3
  4c491c:	e28300a0 	add	r0, r3, #160	; 0xa0
  4c4920:	e0870000 	add	r0, r7, r0
  4c4924:	ebffde1a 	bl	4bc194 <_ZN13SpawnMetatype4DropEv>
  4c4928:	e5953000 	ldr	r3, [r5]
  4c492c:	e5961000 	ldr	r1, [r6]
  4c4930:	e1a02004 	mov	r2, r4
  4c4934:	e0631001 	rsb	r1, r3, r1
  4c4938:	e1540141 	cmp	r4, r1, asr #2
  4c493c:	3afffff2 	bcc	4c490c <_ZN9SpawnZone16notifyOutOfRangeEv+0x48>
  4c4940:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4c4944:	009c0bd0 	.word	0x009c0bd0
  4c4948:	000029f4 	.word	0x000029f4
