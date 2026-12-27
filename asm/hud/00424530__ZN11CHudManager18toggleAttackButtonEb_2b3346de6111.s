/* _ZN11CHudManager18toggleAttackButtonEb
 * CHudManager::toggleAttackButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31869
 * Address: 0x00424530  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 31869
 * Status: analysis listing
 */

00424530 <_ZN11CHudManager18toggleAttackButtonEb>:
  424530:	e92d4070 	push	{r4, r5, r6, lr}
  424534:	e2515000 	subs	r5, r1, #0	; 0x0
  424538:	e1a04000 	mov	r4, r0
  42453c:	0a000019 	beq	4245a8 <_ZN11CHudManager18toggleAttackButtonEb+0x78>
  424540:	e5943004 	ldr	r3, [r4, #4]
  424544:	e1a00003 	mov	r0, r3
  424548:	e5933000 	ldr	r3, [r3]
  42454c:	e1a0e00f 	mov	lr, pc
  424550:	e593f010 	ldr	pc, [r3, #16]
  424554:	e3500000 	cmp	r0, #0	; 0x0
  424558:	1a00000e 	bne	424598 <_ZN11CHudManager18toggleAttackButtonEb+0x68>
  42455c:	e5943004 	ldr	r3, [r4, #4]
  424560:	e1a00003 	mov	r0, r3
  424564:	e5933000 	ldr	r3, [r3]
  424568:	e1a0e00f 	mov	lr, pc
  42456c:	e593f014 	ldr	pc, [r3, #20]
  424570:	e3500000 	cmp	r0, #0	; 0x0
  424574:	1a000017 	bne	4245d8 <_ZN11CHudManager18toggleAttackButtonEb+0xa8>
  424578:	e3550000 	cmp	r5, #0	; 0x0
  42457c:	1a000019 	bne	4245e8 <_ZN11CHudManager18toggleAttackButtonEb+0xb8>
  424580:	e5943064 	ldr	r3, [r4, #100]
  424584:	e1a00003 	mov	r0, r3
  424588:	e5933000 	ldr	r3, [r3]
  42458c:	e1a0e00f 	mov	lr, pc
  424590:	e593f010 	ldr	pc, [r3, #16]
  424594:	e8bd8070 	pop	{r4, r5, r6, pc}
  424598:	e594000c 	ldr	r0, [r4, #12]
  42459c:	e1a01005 	mov	r1, r5
  4245a0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4245a4:	eaff3930 	b	3f2a6c <_ZN11CDrivingHud18toggleAttackButtonEb>
  4245a8:	e5903044 	ldr	r3, [r0, #68]
  4245ac:	e1a00003 	mov	r0, r3
  4245b0:	e5933000 	ldr	r3, [r3]
  4245b4:	e1a0e00f 	mov	lr, pc
  4245b8:	e593f038 	ldr	pc, [r3, #56]
  4245bc:	e3500000 	cmp	r0, #0	; 0x0
  4245c0:	0a00000e 	beq	424600 <_ZN11CHudManager18toggleAttackButtonEb+0xd0>
  4245c4:	e59f308c 	ldr	r3, [pc, #140]	; 424658 <_ZN11CHudManager18toggleAttackButtonEb+0x128>
  4245c8:	e79f3003 	ldr	r3, [pc, r3]
  4245cc:	e5930000 	ldr	r0, [r3]
  4245d0:	eb02506f 	bl	4b8794 <_ZN6Player14attackReleasedEv>
  4245d4:	eaffffd9 	b	424540 <_ZN11CHudManager18toggleAttackButtonEb+0x10>
  4245d8:	e5940010 	ldr	r0, [r4, #16]
  4245dc:	e1a01005 	mov	r1, r5
  4245e0:	e8bd4070 	pop	{r4, r5, r6, lr}
  4245e4:	eaff3e10 	b	3f3e2c <_ZN10CFlyingHud18toggleAttackButtonEb>
  4245e8:	e5943064 	ldr	r3, [r4, #100]
  4245ec:	e1a00003 	mov	r0, r3
  4245f0:	e5933000 	ldr	r3, [r3]
  4245f4:	e1a0e00f 	mov	lr, pc
  4245f8:	e593f014 	ldr	pc, [r3, #20]
  4245fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  424600:	e5943078 	ldr	r3, [r4, #120]
  424604:	e1a00003 	mov	r0, r3
  424608:	e5933000 	ldr	r3, [r3]
  42460c:	e1a0e00f 	mov	lr, pc
  424610:	e593f038 	ldr	pc, [r3, #56]
  424614:	e3500000 	cmp	r0, #0	; 0x0
  424618:	1affffe9 	bne	4245c4 <_ZN11CHudManager18toggleAttackButtonEb+0x94>
  42461c:	e5943080 	ldr	r3, [r4, #128]
  424620:	e1a00003 	mov	r0, r3
  424624:	e5933000 	ldr	r3, [r3]
  424628:	e1a0e00f 	mov	lr, pc
  42462c:	e593f038 	ldr	pc, [r3, #56]
  424630:	e3500000 	cmp	r0, #0	; 0x0
  424634:	1affffe2 	bne	4245c4 <_ZN11CHudManager18toggleAttackButtonEb+0x94>
  424638:	e5943064 	ldr	r3, [r4, #100]
  42463c:	e1a00003 	mov	r0, r3
  424640:	e5933000 	ldr	r3, [r3]
  424644:	e1a0e00f 	mov	lr, pc
  424648:	e593f038 	ldr	pc, [r3, #56]
  42464c:	e3500000 	cmp	r0, #0	; 0x0
  424650:	0affffba 	beq	424540 <_ZN11CHudManager18toggleAttackButtonEb+0x10>
  424654:	eaffffda 	b	4245c4 <_ZN11CHudManager18toggleAttackButtonEb+0x94>
  424658:	00a64624 	.word	0x00a64624
