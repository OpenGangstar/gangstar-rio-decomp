/* _ZN9Character16SprintManagement17getCurrentStaminaEb
 * Character::SprintManagement::getCurrentStamina(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35762
 * Address: 0x0058053c  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35762
 * Status: analysis listing
 */

0058053c <_ZN9Character16SprintManagement17getCurrentStaminaEb>:
  58053c:	e3510000 	cmp	r1, #0	; 0x0
  580540:	e92d4010 	push	{r4, lr}
  580544:	e1a04000 	mov	r4, r0
  580548:	1a000020 	bne	5805d0 <_ZN9Character16SprintManagement17getCurrentStaminaEb+0x94>
  58054c:	e5d03018 	ldrb	r3, [r0, #24]
  580550:	e3530000 	cmp	r3, #0	; 0x0
  580554:	0a000002 	beq	580564 <_ZN9Character16SprintManagement17getCurrentStaminaEb+0x28>
  580558:	eddf7a37 	flds	s15, [pc, #220]
  58055c:	ee170a90 	fmrs	r0, s15
  580560:	e8bd8010 	pop	{r4, pc}
  580564:	e59f20d4 	ldr	r2, [pc, #212]	; 580640 <_ZN9Character16SprintManagement17getCurrentStaminaEb+0x104>
  580568:	e3073abc 	movw	r3, #31420	; 0x7abc
  58056c:	e3403001 	movt	r3, #1	; 0x1
  580570:	e79f2002 	ldr	r2, [pc, r2]
  580574:	e5922000 	ldr	r2, [r2]
  580578:	e7923003 	ldr	r3, [r2, r3]
  58057c:	e593301c 	ldr	r3, [r3, #28]
  580580:	e1a00003 	mov	r0, r3
  580584:	e5933000 	ldr	r3, [r3]
  580588:	e1a0e00f 	mov	lr, pc
  58058c:	e593f010 	ldr	pc, [r3, #16]
  580590:	ed946a02 	flds	s12, [r4, #8]
  580594:	eeb86a46 	fuitos	s12, s12
  580598:	edd46a03 	flds	s13, [r4, #12]
  58059c:	edd47a04 	flds	s15, [r4, #16]
  5805a0:	eef86a66 	fuitos	s13, s13
  5805a4:	eeb77a00 	fconsts	s14, #112
  5805a8:	ee050a10 	fmsr	s10, r0
  5805ac:	eef85a45 	fuitos	s11, s10
  5805b0:	ee356ac6 	fsubs	s12, s11, s12
  5805b4:	eec66a26 	fdivs	s13, s12, s13
  5805b8:	ee767aa7 	fadds	s15, s13, s15
  5805bc:	eef47a47 	fcmps	s15, s14
  5805c0:	eef1fa10 	fmstat
  5805c4:	aef07a47 	fcpysge	s15, s14
  5805c8:	ee170a90 	fmrs	r0, s15
  5805cc:	e8bd8010 	pop	{r4, pc}
  5805d0:	e59f206c 	ldr	r2, [pc, #108]	; 580644 <_ZN9Character16SprintManagement17getCurrentStaminaEb+0x108>
  5805d4:	e3073abc 	movw	r3, #31420	; 0x7abc
  5805d8:	e3403001 	movt	r3, #1	; 0x1
  5805dc:	e79f2002 	ldr	r2, [pc, r2]
  5805e0:	e5922000 	ldr	r2, [r2]
  5805e4:	e7923003 	ldr	r3, [r2, r3]
  5805e8:	e593301c 	ldr	r3, [r3, #28]
  5805ec:	e1a00003 	mov	r0, r3
  5805f0:	e5933000 	ldr	r3, [r3]
  5805f4:	e1a0e00f 	mov	lr, pc
  5805f8:	e593f010 	ldr	pc, [r3, #16]
  5805fc:	edd46a00 	flds	s13, [r4]
  580600:	eef86a66 	fuitos	s13, s13
  580604:	edd47a01 	flds	s15, [r4, #4]
  580608:	ed947a04 	flds	s14, [r4, #16]
  58060c:	eef87a67 	fuitos	s15, s15
  580610:	ee050a10 	fmsr	s10, r0
  580614:	eeb86a45 	fuitos	s12, s10
  580618:	ee766a66 	fsubs	s13, s12, s13
  58061c:	eec67aa7 	fdivs	s15, s13, s15
  580620:	ee777a67 	fsubs	s15, s14, s15
  580624:	ed9f7a04 	flds	s14, [pc, #16]
  580628:	eef57a40 	fcmpzs	s15
  58062c:	eef1fa10 	fmstat
  580630:	9ef07a47 	fcpysls	s15, s14
  580634:	ee170a90 	fmrs	r0, s15
  580638:	e8bd8010 	pop	{r4, pc}
  58063c:	00000000 	.word	0x00000000
  580640:	00909714 	.word	0x00909714
  580644:	009096a8 	.word	0x009096a8
