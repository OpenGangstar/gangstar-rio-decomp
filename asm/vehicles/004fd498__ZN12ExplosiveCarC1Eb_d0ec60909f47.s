/* _ZN12ExplosiveCarC1Eb
 * ExplosiveCar::ExplosiveCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26223
 * Address: 0x004fd498  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26223
 * Status: analysis listing
 */

004fd498 <_ZN12ExplosiveCarC1Eb>:
  4fd498:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4fd49c:	e59f50a8 	ldr	r5, [pc, #168]	; 4fd54c <_ZN12ExplosiveCarC1Eb+0xb4>
  4fd4a0:	e1a04000 	mov	r4, r0
  4fd4a4:	ebfff231 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fd4a8:	e59f20a0 	ldr	r2, [pc, #160]	; 4fd550 <_ZN12ExplosiveCarC1Eb+0xb8>
  4fd4ac:	e08f5005 	add	r5, pc, r5
  4fd4b0:	e59f109c 	ldr	r1, [pc, #156]	; 4fd554 <_ZN12ExplosiveCarC1Eb+0xbc>
  4fd4b4:	e3a0cf5a 	mov	ip, #360	; 0x168
  4fd4b8:	e3a03000 	mov	r3, #0	; 0x0
  4fd4bc:	e3e06000 	mvn	r6, #0	; 0x0
  4fd4c0:	e7952002 	ldr	r2, [r5, r2]
  4fd4c4:	e3e07000 	mvn	r7, #0	; 0x0
  4fd4c8:	e7951001 	ldr	r1, [r5, r1]
  4fd4cc:	e1a00004 	mov	r0, r4
  4fd4d0:	e18460fc 	strd	r6, [r4, ip]
  4fd4d4:	e282ce17 	add	ip, r2, #368	; 0x170
  4fd4d8:	e2811008 	add	r1, r1, #8	; 0x8
  4fd4dc:	e2822008 	add	r2, r2, #8	; 0x8
  4fd4e0:	e58431c8 	str	r3, [r4, #456]
  4fd4e4:	e584c004 	str	ip, [r4, #4]
  4fd4e8:	e5841160 	str	r1, [r4, #352]
  4fd4ec:	e5842000 	str	r2, [r4]
  4fd4f0:	e5843158 	str	r3, [r4, #344]
  4fd4f4:	e584315c 	str	r3, [r4, #348]
  4fd4f8:	e5843170 	str	r3, [r4, #368]
  4fd4fc:	e5843174 	str	r3, [r4, #372]
  4fd500:	e5843178 	str	r3, [r4, #376]
  4fd504:	e584317c 	str	r3, [r4, #380]
  4fd508:	e5843180 	str	r3, [r4, #384]
  4fd50c:	e5c43188 	strb	r3, [r4, #392]
  4fd510:	e5843190 	str	r3, [r4, #400]
  4fd514:	e5843194 	str	r3, [r4, #404]
  4fd518:	e5843198 	str	r3, [r4, #408]
  4fd51c:	e584319c 	str	r3, [r4, #412]
  4fd520:	e58431a0 	str	r3, [r4, #416]
  4fd524:	e58431a4 	str	r3, [r4, #420]
  4fd528:	e58431a8 	str	r3, [r4, #424]
  4fd52c:	e58431ac 	str	r3, [r4, #428]
  4fd530:	e58431b0 	str	r3, [r4, #432]
  4fd534:	e58431b4 	str	r3, [r4, #436]
  4fd538:	e58431b8 	str	r3, [r4, #440]
  4fd53c:	e58431bc 	str	r3, [r4, #444]
  4fd540:	e58431c0 	str	r3, [r4, #448]
  4fd544:	e58431c4 	str	r3, [r4, #452]
  4fd548:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4fd54c:	00987ff8 	.word	0x00987ff8
  4fd550:	00002ae0 	.word	0x00002ae0
  4fd554:	00002e28 	.word	0x00002e28
