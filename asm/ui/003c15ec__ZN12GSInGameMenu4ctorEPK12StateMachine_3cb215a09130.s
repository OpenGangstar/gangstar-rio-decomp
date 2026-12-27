/* _ZN12GSInGameMenu4ctorEPK12StateMachine
 * GSInGameMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4841
 * Address: 0x003c15ec  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4841
 * Status: analysis listing
 */

003c15ec <_ZN12GSInGameMenu4ctorEPK12StateMachine>:
  3c15ec:	e92d4030 	push	{r4, r5, lr}
  3c15f0:	e300315e 	movw	r3, #350	; 0x15e
  3c15f4:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3c15f8:	e5803034 	str	r3, [r0, #52]
  3c15fc:	e5803038 	str	r3, [r0, #56]
  3c1600:	e1a04000 	mov	r4, r0
  3c1604:	ebff3d85 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c1608:	e1a0500d 	mov	r5, sp
  3c160c:	eb064f53 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3c1610:	ebff3dc6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c1614:	e59f2098 	ldr	r2, [pc, #152]	; 3c16b4 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0xc8>
  3c1618:	e3a03000 	mov	r3, #0	; 0x0
  3c161c:	e08f2002 	add	r2, pc, r2
  3c1620:	e1a01000 	mov	r1, r0
  3c1624:	e1a0000d 	mov	r0, sp
  3c1628:	eb05fedf 	bl	5411ac <_ZN12SoundManager10getEmitterEPKcPKN6glitch4core8vector3dIfEE>
  3c162c:	e1a0100d 	mov	r1, sp
  3c1630:	e2840008 	add	r0, r4, #8	; 0x8
  3c1634:	eb155cd2 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  3c1638:	e1a0000d 	mov	r0, sp
  3c163c:	eb155c6d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c1640:	e1a00004 	mov	r0, r4
  3c1644:	eb000669 	bl	3c2ff0 <_ZN12GSInGameMenu12playIgmMusicEv>
  3c1648:	ebff252a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c164c:	eb0185e1 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3c1650:	e59f3060 	ldr	r3, [pc, #96]	; 3c16b8 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0xcc>
  3c1654:	e79f3003 	ldr	r3, [pc, r3]
  3c1658:	e5930000 	ldr	r0, [r3]
  3c165c:	eb05b7cd 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c1660:	e1a00004 	mov	r0, r4
  3c1664:	eb000434 	bl	3c273c <_ZN12GSInGameMenu7InitMapEv>
  3c1668:	ebff943f 	bl	3a676c <_ZN7DayTime3GetEv>
  3c166c:	e3a01001 	mov	r1, #1	; 0x1
  3c1670:	e1c021d0 	ldrd	r2, [r0, #16]
  3c1674:	e5c01034 	strb	r1, [r0, #52]
  3c1678:	e1c424f0 	strd	r2, [r4, #64]
  3c167c:	ebffdb8b 	bl	3b84b0 <_ZN9GS3DStuff18GetCurrentLocationEv>
  3c1680:	e3500002 	cmp	r0, #2	; 0x2
  3c1684:	0a000001 	beq	3c1690 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0xa4>
  3c1688:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3c168c:	e8bd8030 	pop	{r4, r5, pc}
  3c1690:	ebff3cdd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c1694:	eddf7a05 	flds	s15, [pc, #20]
  3c1698:	e3a03000 	mov	r3, #0	; 0x0
  3c169c:	edc07a36 	fsts	s15, [r0, #216]
  3c16a0:	edc07a34 	fsts	s15, [r0, #208]
  3c16a4:	edc07a35 	fsts	s15, [r0, #212]
  3c16a8:	e5c030cd 	strb	r3, [r0, #205]
  3c16ac:	eafffff5 	b	3c1688 <_ZN12GSInGameMenu4ctorEPK12StateMachine+0x9c>
  3c16b0:	00000000 	.word	0x00000000
  3c16b4:	009a5688 	.word	0x009a5688
  3c16b8:	00ac44a4 	.word	0x00ac44a4
