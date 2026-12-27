/* _ZN14GSMissionIntro6updateEP12StateMachine
 * GSMissionIntro::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2208
 * Address: 0x003c388c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2208
 * Status: analysis listing
 */

003c388c <_ZN14GSMissionIntro6updateEP12StateMachine>:
  3c388c:	e92d4070 	push	{r4, r5, r6, lr}
  3c3890:	ebff345d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c3894:	e5904024 	ldr	r4, [r0, #36]
  3c3898:	e5943000 	ldr	r3, [r4]
  3c389c:	e5935008 	ldr	r5, [r3, #8]
  3c38a0:	ebff358d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3c38a4:	ebff8af9 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c38a8:	ec410b16 	vmov	d6, r0, r1
  3c38ac:	eefd7bc6 	ftosizd	s15, d6
  3c38b0:	e1a00004 	mov	r0, r4
  3c38b4:	ee171a90 	fmrs	r1, s15
  3c38b8:	e12fff35 	blx	r5
  3c38bc:	e8bd8070 	pop	{r4, r5, r6, pc}
