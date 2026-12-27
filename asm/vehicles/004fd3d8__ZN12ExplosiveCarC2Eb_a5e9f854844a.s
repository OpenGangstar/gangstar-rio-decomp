/* _ZN12ExplosiveCarC2Eb
 * ExplosiveCar::ExplosiveCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33645
 * Address: 0x004fd3d8  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33645
 * Status: analysis listing
 */

004fd3d8 <_ZN12ExplosiveCarC2Eb>:
  4fd3d8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4fd3dc:	e59f50a8 	ldr	r5, [pc, #168]	; 4fd48c <_ZN12ExplosiveCarC2Eb+0xb4>
  4fd3e0:	e1a04000 	mov	r4, r0
  4fd3e4:	ebfff261 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fd3e8:	e59f20a0 	ldr	r2, [pc, #160]	; 4fd490 <_ZN12ExplosiveCarC2Eb+0xb8>
  4fd3ec:	e08f5005 	add	r5, pc, r5
  4fd3f0:	e59f109c 	ldr	r1, [pc, #156]	; 4fd494 <_ZN12ExplosiveCarC2Eb+0xbc>
  4fd3f4:	e3a0cf5a 	mov	ip, #360	; 0x168
  4fd3f8:	e3a03000 	mov	r3, #0	; 0x0
  4fd3fc:	e3e06000 	mvn	r6, #0	; 0x0
  4fd400:	e7952002 	ldr	r2, [r5, r2]
  4fd404:	e3e07000 	mvn	r7, #0	; 0x0
  4fd408:	e7951001 	ldr	r1, [r5, r1]
  4fd40c:	e1a00004 	mov	r0, r4
  4fd410:	e18460fc 	strd	r6, [r4, ip]
  4fd414:	e282ce17 	add	ip, r2, #368	; 0x170
  4fd418:	e2811008 	add	r1, r1, #8	; 0x8
  4fd41c:	e2822008 	add	r2, r2, #8	; 0x8
  4fd420:	e58431c8 	str	r3, [r4, #456]
  4fd424:	e584c004 	str	ip, [r4, #4]
  4fd428:	e5841160 	str	r1, [r4, #352]
  4fd42c:	e5842000 	str	r2, [r4]
  4fd430:	e5843158 	str	r3, [r4, #344]
  4fd434:	e584315c 	str	r3, [r4, #348]
  4fd438:	e5843170 	str	r3, [r4, #368]
  4fd43c:	e5843174 	str	r3, [r4, #372]
  4fd440:	e5843178 	str	r3, [r4, #376]
  4fd444:	e584317c 	str	r3, [r4, #380]
  4fd448:	e5843180 	str	r3, [r4, #384]
  4fd44c:	e5c43188 	strb	r3, [r4, #392]
  4fd450:	e5843190 	str	r3, [r4, #400]
  4fd454:	e5843194 	str	r3, [r4, #404]
  4fd458:	e5843198 	str	r3, [r4, #408]
  4fd45c:	e584319c 	str	r3, [r4, #412]
  4fd460:	e58431a0 	str	r3, [r4, #416]
  4fd464:	e58431a4 	str	r3, [r4, #420]
  4fd468:	e58431a8 	str	r3, [r4, #424]
  4fd46c:	e58431ac 	str	r3, [r4, #428]
  4fd470:	e58431b0 	str	r3, [r4, #432]
  4fd474:	e58431b4 	str	r3, [r4, #436]
  4fd478:	e58431b8 	str	r3, [r4, #440]
  4fd47c:	e58431bc 	str	r3, [r4, #444]
  4fd480:	e58431c0 	str	r3, [r4, #448]
  4fd484:	e58431c4 	str	r3, [r4, #452]
  4fd488:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4fd48c:	009880b8 	.word	0x009880b8
  4fd490:	00002ae0 	.word	0x00002ae0
  4fd494:	00002e28 	.word	0x00002e28
