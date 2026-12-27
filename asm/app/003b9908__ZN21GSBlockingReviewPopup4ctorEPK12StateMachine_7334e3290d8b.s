/* _ZN21GSBlockingReviewPopup4ctorEPK12StateMachine
 * GSBlockingReviewPopup::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13189
 * Address: 0x003b9908  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingReviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13189
 * Status: analysis listing
 */

003b9908 <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine>:
  3b9908:	e59f308c 	ldr	r3, [pc, #140]	; 3b999c <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine+0x94>
  3b990c:	e92d4010 	push	{r4, lr}
  3b9910:	e79f3003 	ldr	r3, [pc, r3]
  3b9914:	e5933000 	ldr	r3, [r3]
  3b9918:	e3530000 	cmp	r3, #0	; 0x0
  3b991c:	0a000002 	beq	3b992c <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine+0x24>
  3b9920:	e5d3310e 	ldrb	r3, [r3, #270]
  3b9924:	e3530000 	cmp	r3, #0	; 0x0
  3b9928:	1a000018 	bne	3b9990 <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine+0x88>
  3b992c:	e59f306c 	ldr	r3, [pc, #108]	; 3b99a0 <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine+0x98>
  3b9930:	e3a02001 	mov	r2, #1	; 0x1
  3b9934:	e79f3003 	ldr	r3, [pc, r3]
  3b9938:	e5930000 	ldr	r0, [r3]
  3b993c:	e59f3060 	ldr	r3, [pc, #96]	; 3b99a4 <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine+0x9c>
  3b9940:	e79f3003 	ldr	r3, [pc, r3]
  3b9944:	e5c32000 	strb	r2, [r3]
  3b9948:	eb05d712 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3b994c:	ebff5cb3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b9950:	eb066e82 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3b9954:	ebff4467 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b9958:	eb01a540 	bl	422e60 <_ZN11CHudManager4lockEv>
  3b995c:	ebff5c2a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9960:	e5903004 	ldr	r3, [r0, #4]
  3b9964:	e3530000 	cmp	r3, #0	; 0x0
  3b9968:	0a000005 	beq	3b9984 <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine+0x7c>
  3b996c:	ebff5c26 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9970:	e5900004 	ldr	r0, [r0, #4]
  3b9974:	eb081569 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3b9978:	ebff5c23 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b997c:	e5900004 	ldr	r0, [r0, #4]
  3b9980:	eb081485 	bl	5beb9c <_ZN16InGameTextLayout15showReviewPopupEv>
  3b9984:	ebff5ce9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b9988:	e8bd4010 	pop	{r4, lr}
  3b998c:	ea0623b6 	b	54286c <_ZN12SoundManager13beginCutsceneEv>
  3b9990:	ebff5c1d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9994:	eb082eb7 	bl	5c5478 <_ZN7MenuMgr15ApplyPostEffectEv>
  3b9998:	eaffffe3 	b	3b992c <_ZN21GSBlockingReviewPopup4ctorEPK12StateMachine+0x24>
  3b999c:	00acd58c 	.word	0x00acd58c
  3b99a0:	00acc1c4 	.word	0x00acc1c4
  3b99a4:	00ad0694 	.word	0x00ad0694
