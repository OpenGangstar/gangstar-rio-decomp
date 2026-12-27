/* _ZN15GSCarRentalMenu4dtorEPK12StateMachine
 * GSCarRentalMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16855
 * Address: 0x003ba2fc  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16855
 * Status: analysis listing
 */

003ba2fc <_ZN15GSCarRentalMenu4dtorEPK12StateMachine>:
  3ba2fc:	e59f20c8 	ldr	r2, [pc, #200]	; 3ba3cc <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0xd0>
  3ba300:	e3a03000 	mov	r3, #0	; 0x0
  3ba304:	e92d4010 	push	{r4, lr}
  3ba308:	e79f2002 	ldr	r2, [pc, r2]
  3ba30c:	e24dd028 	sub	sp, sp, #40	; 0x28
  3ba310:	e1a04000 	mov	r4, r0
  3ba314:	e5c23000 	strb	r3, [r2]
  3ba318:	e59f20b0 	ldr	r2, [pc, #176]	; 3ba3d0 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0xd4>
  3ba31c:	e79f2002 	ldr	r2, [pc, r2]
  3ba320:	e5c23000 	strb	r3, [r2]
  3ba324:	e59f20a8 	ldr	r2, [pc, #168]	; 3ba3d4 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0xd8>
  3ba328:	e79f2002 	ldr	r2, [pc, r2]
  3ba32c:	e5c23000 	strb	r3, [r2]
  3ba330:	e5d03008 	ldrb	r3, [r0, #8]
  3ba334:	e3530000 	cmp	r3, #0	; 0x0
  3ba338:	1a000012 	bne	3ba388 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0x8c>
  3ba33c:	ebff5a37 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ba340:	e1a0400d 	mov	r4, sp
  3ba344:	eb066c08 	bl	55536c <_ZN13ScriptManager6resumeEv>
  3ba348:	ebff5a78 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ba34c:	e59f1084 	ldr	r1, [pc, #132]	; 3ba3d8 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0xdc>
  3ba350:	e3a02000 	mov	r2, #0	; 0x0
  3ba354:	e08f1001 	add	r1, pc, r1
  3ba358:	eb061c69 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  3ba35c:	ebff5a73 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ba360:	e59f2074 	ldr	r2, [pc, #116]	; 3ba3dc <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0xe0>
  3ba364:	e3a03000 	mov	r3, #0	; 0x0
  3ba368:	e08f2002 	add	r2, pc, r2
  3ba36c:	e1a01000 	mov	r1, r0
  3ba370:	e1a0000d 	mov	r0, sp
  3ba374:	eb017f89 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3ba378:	e1a0000d 	mov	r0, sp
  3ba37c:	eb15791d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3ba380:	e28dd028 	add	sp, sp, #40	; 0x28
  3ba384:	e8bd8010 	pop	{r4, pc}
  3ba388:	ebffb0f7 	bl	3a676c <_ZN7DayTime3GetEv>
  3ba38c:	e1c421d0 	ldrd	r2, [r4, #16]
  3ba390:	e1c021f0 	strd	r2, [r0, #16]
  3ba394:	ebff599c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba398:	e5903028 	ldr	r3, [r0, #40]
  3ba39c:	e1a04000 	mov	r4, r0
  3ba3a0:	e3530000 	cmp	r3, #0	; 0x0
  3ba3a4:	0a000003 	beq	3ba3b8 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0xbc>
  3ba3a8:	e1a00003 	mov	r0, r3
  3ba3ac:	e5933000 	ldr	r3, [r3]
  3ba3b0:	e1a0e00f 	mov	lr, pc
  3ba3b4:	e593f004 	ldr	pc, [r3, #4]
  3ba3b8:	e3a03000 	mov	r3, #0	; 0x0
  3ba3bc:	e5843028 	str	r3, [r4, #40]
  3ba3c0:	ebff5991 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba3c4:	eb080169 	bl	5ba970 <_ZN7MenuMgr19RemoveUnusedTextureEv>
  3ba3c8:	eaffffdb 	b	3ba33c <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0x40>
  3ba3cc:	00acefe8 	.word	0x00acefe8
  3ba3d0:	00acc5e8 	.word	0x00acc5e8
  3ba3d4:	00acb9b4 	.word	0x00acb9b4
  3ba3d8:	0097301c 	.word	0x0097301c
  3ba3dc:	00972fa4 	.word	0x00972fa4
