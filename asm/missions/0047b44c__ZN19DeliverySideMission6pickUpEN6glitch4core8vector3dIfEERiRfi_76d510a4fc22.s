/* _ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi
 * DeliverySideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3040
 * Address: 0x0047b44c  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3040
 * Status: analysis listing
 */

0047b44c <_ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi>:
  47b44c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  47b450:	e2806028 	add	r6, r0, #40	; 0x28
  47b454:	e24dd068 	sub	sp, sp, #104	; 0x68
  47b458:	e1a04001 	mov	r4, r1
  47b45c:	e1a05000 	mov	r5, r0
  47b460:	e1a01006 	mov	r1, r6
  47b464:	e28d0050 	add	r0, sp, #80	; 0x50
  47b468:	edd47a00 	flds	s15, [r4]
  47b46c:	e1a08002 	mov	r8, r2
  47b470:	edcd7a14 	fsts	s15, [sp, #80]
  47b474:	e1a07003 	mov	r7, r3
  47b478:	edd47a01 	flds	s15, [r4, #4]
  47b47c:	edcd7a15 	fsts	s15, [sp, #84]
  47b480:	edd47a02 	flds	s15, [r4, #8]
  47b484:	edcd7a16 	fsts	s15, [sp, #88]
  47b488:	eb0002a0 	bl	47bf10 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10Checkpoint13GameAllocatorIS6_EE>
  47b48c:	e250a000 	subs	sl, r0, #0	; 0x0
  47b490:	0a000048 	beq	47b5b8 <_ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x16c>
  47b494:	e1a00006 	mov	r0, r6
  47b498:	e3a0a001 	mov	sl, #1	; 0x1
  47b49c:	eb000222 	bl	47bd2c <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>
  47b4a0:	e5952008 	ldr	r2, [r5, #8]
  47b4a4:	e28d0064 	add	r0, sp, #100	; 0x64
  47b4a8:	e28d1060 	add	r1, sp, #96	; 0x60
  47b4ac:	e3a03f4b 	mov	r3, #300	; 0x12c
  47b4b0:	e3a0ce19 	mov	ip, #400	; 0x190
  47b4b4:	e58dc000 	str	ip, [sp]
  47b4b8:	e3a0cf96 	mov	ip, #600	; 0x258
  47b4bc:	e58dc004 	str	ip, [sp, #4]
  47b4c0:	e3a0cfaf 	mov	ip, #700	; 0x2bc
  47b4c4:	e58dc008 	str	ip, [sp, #8]
  47b4c8:	eb0002b3 	bl	47bf9c <_ZN11SideMission8getRangeERfS0_iiiii>
  47b4cc:	e59d2064 	ldr	r2, [sp, #100]
  47b4d0:	e28d1044 	add	r1, sp, #68	; 0x44
  47b4d4:	e59d3060 	ldr	r3, [sp, #96]
  47b4d8:	e3a00064 	mov	r0, #100	; 0x64
  47b4dc:	e58da000 	str	sl, [sp]
  47b4e0:	e3e0c000 	mvn	ip, #0	; 0x0
  47b4e4:	edd47a00 	flds	s15, [r4]
  47b4e8:	edcd7a11 	fsts	s15, [sp, #68]
  47b4ec:	edd47a01 	flds	s15, [r4, #4]
  47b4f0:	edcd7a12 	fsts	s15, [sp, #72]
  47b4f4:	edd47a02 	flds	s15, [r4, #8]
  47b4f8:	e58dc05c 	str	ip, [sp, #92]
  47b4fc:	edcd7a13 	fsts	s15, [sp, #76]
  47b500:	e28dc05c 	add	ip, sp, #92	; 0x5c
  47b504:	e58dc004 	str	ip, [sp, #4]
  47b508:	eb000059 	bl	47b674 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftR11TriangleUID>
  47b50c:	e28d9038 	add	r9, sp, #56	; 0x38
  47b510:	e28d6020 	add	r6, sp, #32	; 0x20
  47b514:	e1a03000 	mov	r3, r0
  47b518:	e5850034 	str	r0, [r5, #52]
  47b51c:	e1a01000 	mov	r1, r0
  47b520:	edd47a00 	flds	s15, [r4]
  47b524:	e1a00009 	mov	r0, r9
  47b528:	edcd7a0b 	fsts	s15, [sp, #44]
  47b52c:	edd47a01 	flds	s15, [r4, #4]
  47b530:	edcd7a0c 	fsts	s15, [sp, #48]
  47b534:	edd47a02 	flds	s15, [r4, #8]
  47b538:	edcd7a0d 	fsts	s15, [sp, #52]
  47b53c:	e5933000 	ldr	r3, [r3]
  47b540:	e1a0e00f 	mov	lr, pc
  47b544:	e593f06c 	ldr	pc, [r3, #108]
  47b548:	e1a01009 	mov	r1, r9
  47b54c:	e3a02050 	mov	r2, #80	; 0x50
  47b550:	e5953008 	ldr	r3, [r5, #8]
  47b554:	e28d002c 	add	r0, sp, #44	; 0x2c
  47b558:	eb0002aa 	bl	47c008 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  47b55c:	e5953034 	ldr	r3, [r5, #52]
  47b560:	edd47a02 	flds	s15, [r4, #8]
  47b564:	edcd7a07 	fsts	s15, [sp, #28]
  47b568:	e1a01003 	mov	r1, r3
  47b56c:	edd47a00 	flds	s15, [r4]
  47b570:	edcd7a05 	fsts	s15, [sp, #20]
  47b574:	edd47a01 	flds	s15, [r4, #4]
  47b578:	edcd7a06 	fsts	s15, [sp, #24]
  47b57c:	e5933000 	ldr	r3, [r3]
  47b580:	e1a09000 	mov	r9, r0
  47b584:	e1a00006 	mov	r0, r6
  47b588:	e1a0e00f 	mov	lr, pc
  47b58c:	e593f06c 	ldr	pc, [r3, #108]
  47b590:	e1a01006 	mov	r1, r6
  47b594:	e5953008 	ldr	r3, [r5, #8]
  47b598:	e28d0014 	add	r0, sp, #20	; 0x14
  47b59c:	e3a02032 	mov	r2, #50	; 0x32
  47b5a0:	eb0002c9 	bl	47c0cc <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  47b5a4:	e5889000 	str	r9, [r8]
  47b5a8:	edd77a00 	flds	s15, [r7]
  47b5ac:	ee070a10 	fmsr	s14, r0
  47b5b0:	ee777a87 	fadds	s15, s15, s14
  47b5b4:	edc77a00 	fsts	s15, [r7]
  47b5b8:	e1a0000a 	mov	r0, sl
  47b5bc:	e28dd068 	add	sp, sp, #104	; 0x68
  47b5c0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
