/* _ZN6GSMain8MainMenu6updateEPS_
 * GSMain::MainMenu::update(GSMain*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30530
 * Address: 0x003c73f8  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30530
 * Status: analysis listing
 */

003c73f8 <_ZN6GSMain8MainMenu6updateEPS_>:
  3c73f8:	e92d4070 	push	{r4, r5, r6, lr}
  3c73fc:	e1a04000 	mov	r4, r0
  3c7400:	e1a05001 	mov	r5, r1
  3c7404:	ebff2580 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c7408:	e5942010 	ldr	r2, [r4, #16]
  3c740c:	e5943014 	ldr	r3, [r4, #20]
  3c7410:	e1520003 	cmp	r2, r3
  3c7414:	e5906010 	ldr	r6, [r0, #16]
  3c7418:	0a000003 	beq	3c742c <_ZN6GSMain8MainMenu6updateEPS_+0x34>
  3c741c:	e1a00006 	mov	r0, r6
  3c7420:	eb07e418 	bl	5c0488 <_ZN14MainMenuLayout15isUpdateMessageEv>
  3c7424:	e3500000 	cmp	r0, #0	; 0x0
  3c7428:	0a000006 	beq	3c7448 <_ZN6GSMain8MainMenu6updateEPS_+0x50>
  3c742c:	e5953008 	ldr	r3, [r5, #8]
  3c7430:	e5d330b4 	ldrb	r3, [r3, #180]
  3c7434:	e3530000 	cmp	r3, #0	; 0x0
  3c7438:	08bd8070 	popeq	{r4, r5, r6, pc}
  3c743c:	ebff26a6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c7440:	e8bd4070 	pop	{r4, r5, r6, lr}
  3c7444:	eaff7bed 	b	3a6400 <_ZN12StateMachine8popStateEv>
  3c7448:	e1a00006 	mov	r0, r6
  3c744c:	eb07e397 	bl	5c02b0 <_ZN14MainMenuLayout14isAlertVisibleEv>
  3c7450:	e3500000 	cmp	r0, #0	; 0x0
  3c7454:	1afffff4 	bne	3c742c <_ZN6GSMain8MainMenu6updateEPS_+0x34>
  3c7458:	e5943010 	ldr	r3, [r4, #16]
  3c745c:	e1a00006 	mov	r0, r6
  3c7460:	e5931000 	ldr	r1, [r3]
  3c7464:	eb07e341 	bl	5c0170 <_ZN14MainMenuLayout9showAlertEi>
  3c7468:	e5942010 	ldr	r2, [r4, #16]
  3c746c:	e5943014 	ldr	r3, [r4, #20]
  3c7470:	e1520003 	cmp	r2, r3
  3c7474:	02423004 	subeq	r3, r2, #4	; 0x4
  3c7478:	0a00000b 	beq	3c74ac <_ZN6GSMain8MainMenu6updateEPS_+0xb4>
  3c747c:	e2433004 	sub	r3, r3, #4	; 0x4
  3c7480:	e1520003 	cmp	r2, r3
  3c7484:	2a000008 	bcs	3c74ac <_ZN6GSMain8MainMenu6updateEPS_+0xb4>
  3c7488:	e5921000 	ldr	r1, [r2]
  3c748c:	e5930000 	ldr	r0, [r3]
  3c7490:	e4820004 	str	r0, [r2], #4
  3c7494:	e4031004 	str	r1, [r3], #-4
  3c7498:	e1520003 	cmp	r2, r3
  3c749c:	3afffff9 	bcc	3c7488 <_ZN6GSMain8MainMenu6updateEPS_+0x90>
  3c74a0:	e5943014 	ldr	r3, [r4, #20]
  3c74a4:	e5942010 	ldr	r2, [r4, #16]
  3c74a8:	e2433004 	sub	r3, r3, #4	; 0x4
  3c74ac:	e1520003 	cmp	r2, r3
  3c74b0:	e5843014 	str	r3, [r4, #20]
  3c74b4:	0affffdc 	beq	3c742c <_ZN6GSMain8MainMenu6updateEPS_+0x34>
  3c74b8:	e2433004 	sub	r3, r3, #4	; 0x4
  3c74bc:	e1520003 	cmp	r2, r3
  3c74c0:	2affffd9 	bcs	3c742c <_ZN6GSMain8MainMenu6updateEPS_+0x34>
  3c74c4:	e5921000 	ldr	r1, [r2]
  3c74c8:	e5930000 	ldr	r0, [r3]
  3c74cc:	e4820004 	str	r0, [r2], #4
  3c74d0:	e4031004 	str	r1, [r3], #-4
  3c74d4:	e1520003 	cmp	r2, r3
  3c74d8:	3afffff9 	bcc	3c74c4 <_ZN6GSMain8MainMenu6updateEPS_+0xcc>
  3c74dc:	e5953008 	ldr	r3, [r5, #8]
  3c74e0:	e5d330b4 	ldrb	r3, [r3, #180]
  3c74e4:	e3530000 	cmp	r3, #0	; 0x0
  3c74e8:	08bd8070 	popeq	{r4, r5, r6, pc}
  3c74ec:	eaffffd2 	b	3c743c <_ZN6GSMain8MainMenu6updateEPS_+0x44>
