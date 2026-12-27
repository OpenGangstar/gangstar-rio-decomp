/* _ZN18GSBlockingTutorial4ctorEPK12StateMachine
 * GSBlockingTutorial::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14898
 * Address: 0x003b9740  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14898
 * Status: analysis listing
 */

003b9740 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine>:
  3b9740:	e59f3080 	ldr	r3, [pc, #128]	; 3b97c8 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x88>
  3b9744:	e92d4010 	push	{r4, lr}
  3b9748:	e79f3003 	ldr	r3, [pc, r3]
  3b974c:	e5933000 	ldr	r3, [r3]
  3b9750:	e3530000 	cmp	r3, #0	; 0x0
  3b9754:	0a000002 	beq	3b9764 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x24>
  3b9758:	e5d3310e 	ldrb	r3, [r3, #270]
  3b975c:	e3530000 	cmp	r3, #0	; 0x0
  3b9760:	1a000015 	bne	3b97bc <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x7c>
  3b9764:	e59f3060 	ldr	r3, [pc, #96]	; 3b97cc <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x8c>
  3b9768:	e3a02001 	mov	r2, #1	; 0x1
  3b976c:	e79f3003 	ldr	r3, [pc, r3]
  3b9770:	e5930000 	ldr	r0, [r3]
  3b9774:	e59f3054 	ldr	r3, [pc, #84]	; 3b97d0 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x90>
  3b9778:	e79f3003 	ldr	r3, [pc, r3]
  3b977c:	e5c32000 	strb	r2, [r3]
  3b9780:	eb05d784 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3b9784:	ebff5d25 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b9788:	eb066ef4 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3b978c:	ebff44d9 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b9790:	eb01a5b2 	bl	422e60 <_ZN11CHudManager4lockEv>
  3b9794:	ebff5c9c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9798:	e5903004 	ldr	r3, [r0, #4]
  3b979c:	e3530000 	cmp	r3, #0	; 0x0
  3b97a0:	0a000002 	beq	3b97b0 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x70>
  3b97a4:	ebff5c98 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b97a8:	e5900004 	ldr	r0, [r0, #4]
  3b97ac:	eb0814df 	bl	5beb30 <_ZN16InGameTextLayout13closeTutorialEv>
  3b97b0:	ebff5d5e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b97b4:	e8bd4010 	pop	{r4, lr}
  3b97b8:	ea06242b 	b	54286c <_ZN12SoundManager13beginCutsceneEv>
  3b97bc:	ebff5c92 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b97c0:	eb082f2c 	bl	5c5478 <_ZN7MenuMgr15ApplyPostEffectEv>
  3b97c4:	eaffffe6 	b	3b9764 <_ZN18GSBlockingTutorial4ctorEPK12StateMachine+0x24>
  3b97c8:	00acd754 	.word	0x00acd754
  3b97cc:	00acc38c 	.word	0x00acc38c
  3b97d0:	00ad085c 	.word	0x00ad085c
