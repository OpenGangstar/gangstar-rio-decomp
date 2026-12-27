/* _ZN15GSCarRentalMenu4ctorEPK12StateMachine
 * GSCarRentalMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14690
 * Address: 0x003ba250  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14690
 * Status: analysis listing
 */

003ba250 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine>:
  3ba250:	e59f3094 	ldr	r3, [pc, #148]	; 3ba2ec <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0x9c>
  3ba254:	e92d4010 	push	{r4, lr}
  3ba258:	e79f3003 	ldr	r3, [pc, r3]
  3ba25c:	e24dd028 	sub	sp, sp, #40	; 0x28
  3ba260:	e1a04000 	mov	r4, r0
  3ba264:	e5930000 	ldr	r0, [r3]
  3ba268:	eb05d4ca 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3ba26c:	ebff5a6b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ba270:	eb066c3a 	bl	555360 <_ZN13ScriptManager5pauseEv>
  3ba274:	ebff421f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba278:	eb01a2d6 	bl	422dd8 <_ZN11CHudManager4hideEv>
  3ba27c:	ebff421d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ba280:	eb01a93e 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3ba284:	ebffb138 	bl	3a676c <_ZN7DayTime3GetEv>
  3ba288:	e1c021d0 	ldrd	r2, [r0, #16]
  3ba28c:	e1c421f0 	strd	r2, [r4, #16]
  3ba290:	e3a03000 	mov	r3, #0	; 0x0
  3ba294:	e5c03034 	strb	r3, [r0, #52]
  3ba298:	e59f3050 	ldr	r3, [pc, #80]	; 3ba2f0 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0xa0>
  3ba29c:	e79f3003 	ldr	r3, [pc, r3]
  3ba2a0:	e5d33000 	ldrb	r3, [r3]
  3ba2a4:	e3530000 	cmp	r3, #0	; 0x0
  3ba2a8:	1a000009 	bne	3ba2d4 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0x84>
  3ba2ac:	ebff5a9f 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ba2b0:	e59f203c 	ldr	r2, [pc, #60]	; 3ba2f4 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0xa4>
  3ba2b4:	e3a03001 	mov	r3, #1	; 0x1
  3ba2b8:	e1a0400d 	mov	r4, sp
  3ba2bc:	e08f2002 	add	r2, pc, r2
  3ba2c0:	e1a01000 	mov	r1, r0
  3ba2c4:	e1a0000d 	mov	r0, sp
  3ba2c8:	eb017fb4 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3ba2cc:	e1a0000d 	mov	r0, sp
  3ba2d0:	eb157948 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3ba2d4:	e59f301c 	ldr	r3, [pc, #28]	; 3ba2f8 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0xa8>
  3ba2d8:	e3a02001 	mov	r2, #1	; 0x1
  3ba2dc:	e79f3003 	ldr	r3, [pc, r3]
  3ba2e0:	e5c32000 	strb	r2, [r3]
  3ba2e4:	e28dd028 	add	sp, sp, #40	; 0x28
  3ba2e8:	e8bd8010 	pop	{r4, pc}
  3ba2ec:	00acb8a0 	.word	0x00acb8a0
  3ba2f0:	00acef38 	.word	0x00acef38
  3ba2f4:	009730b4 	.word	0x009730b4
  3ba2f8:	00acf030 	.word	0x00acf030
