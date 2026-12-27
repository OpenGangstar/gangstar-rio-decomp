/* _ZN11CHudManager7snipingEv
 * CHudManager::sniping()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7503
 * Address: 0x0042237c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 7503
 * Status: analysis listing
 */

0042237c <_ZN11CHudManager7snipingEv>:
  42237c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  422380:	e5903004 	ldr	r3, [r0, #4]
  422384:	e1a04000 	mov	r4, r0
  422388:	e59f50e4 	ldr	r5, [pc, #228]	; 422474 <_ZN11CHudManager7snipingEv+0xf8>
  42238c:	e1a00003 	mov	r0, r3
  422390:	e59f70e0 	ldr	r7, [pc, #224]	; 422478 <_ZN11CHudManager7snipingEv+0xfc>
  422394:	e5933000 	ldr	r3, [r3]
  422398:	e08f5005 	add	r5, pc, r5
  42239c:	e1a0e00f 	mov	lr, pc
  4223a0:	e593f008 	ldr	pc, [r3, #8]
  4223a4:	e5943004 	ldr	r3, [r4, #4]
  4223a8:	e1a08000 	mov	r8, r0
  4223ac:	e1a00003 	mov	r0, r3
  4223b0:	e5933000 	ldr	r3, [r3]
  4223b4:	e1a0e00f 	mov	lr, pc
  4223b8:	e593f004 	ldr	pc, [r3, #4]
  4223bc:	e5943014 	ldr	r3, [r4, #20]
  4223c0:	e7956007 	ldr	r6, [r5, r7]
  4223c4:	e5843004 	str	r3, [r4, #4]
  4223c8:	e5963000 	ldr	r3, [r6]
  4223cc:	e1a00003 	mov	r0, r3
  4223d0:	e5933000 	ldr	r3, [r3]
  4223d4:	e1a0e00f 	mov	lr, pc
  4223d8:	e593f164 	ldr	pc, [r3, #356]
  4223dc:	eb009e4e 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  4223e0:	e350001f 	cmp	r0, #31	; 0x1f
  4223e4:	0a00001c 	beq	42245c <_ZN11CHudManager7snipingEv+0xe0>
  4223e8:	e5963000 	ldr	r3, [r6]
  4223ec:	e1a00003 	mov	r0, r3
  4223f0:	e5933000 	ldr	r3, [r3]
  4223f4:	e1a0e00f 	mov	lr, pc
  4223f8:	e593f164 	ldr	pc, [r3, #356]
  4223fc:	eb009e46 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  422400:	e5943014 	ldr	r3, [r4, #20]
  422404:	e350001b 	cmp	r0, #27	; 0x1b
  422408:	03a02001 	moveq	r2, #1	; 0x1
  42240c:	13a02000 	movne	r2, #0	; 0x0
  422410:	e3580000 	cmp	r8, #0	; 0x0
  422414:	e5832014 	str	r2, [r3, #20]
  422418:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  42241c:	e7953007 	ldr	r3, [r5, r7]
  422420:	e59450f8 	ldr	r5, [r4, #248]
  422424:	e5933000 	ldr	r3, [r3]
  422428:	e1a00003 	mov	r0, r3
  42242c:	e5933000 	ldr	r3, [r3]
  422430:	e1a0e00f 	mov	lr, pc
  422434:	e593f164 	ldr	pc, [r3, #356]
  422438:	e1a01000 	mov	r1, r0
  42243c:	e1a00005 	mov	r0, r5
  422440:	eb006a57 	bl	43cda4 <_ZN14WeaponSelector9setWeaponEP6Weapon>
  422444:	e5943004 	ldr	r3, [r4, #4]
  422448:	e1a00003 	mov	r0, r3
  42244c:	e5933000 	ldr	r3, [r3]
  422450:	e1a0e00f 	mov	lr, pc
  422454:	e593f000 	ldr	pc, [r3]
  422458:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  42245c:	e5943014 	ldr	r3, [r4, #20]
  422460:	e3580000 	cmp	r8, #0	; 0x0
  422464:	e3a02002 	mov	r2, #2	; 0x2
  422468:	e5832014 	str	r2, [r3, #20]
  42246c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  422470:	eaffffe9 	b	42241c <_ZN11CHudManager7snipingEv+0xa0>
  422474:	00a6310c 	.word	0x00a6310c
  422478:	00003748 	.word	0x00003748
