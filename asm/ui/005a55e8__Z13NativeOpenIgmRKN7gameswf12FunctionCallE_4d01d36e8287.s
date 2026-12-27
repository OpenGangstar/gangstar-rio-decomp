/* _Z13NativeOpenIgmRKN7gameswf12FunctionCallE
 * NativeOpenIgm(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23186
 * Address: 0x005a55e8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23186
 * Status: analysis listing
 */

005a55e8 <_Z13NativeOpenIgmRKN7gameswf12FunctionCallE>:
  5a55e8:	e59f3050 	ldr	r3, [pc, #80]	; 5a5640 <_Z13NativeOpenIgmRKN7gameswf12FunctionCallE+0x58>
  5a55ec:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  5a55f0:	e79f3003 	ldr	r3, [pc, r3]
  5a55f4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5a55f8:	e5930000 	ldr	r0, [r3]
  5a55fc:	ebf7b01c 	bl	391674 <_ZN11Application27cleanAllReleasedGamePadBtnsEv>
  5a5600:	ebf7ae35 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a5604:	e5902010 	ldr	r2, [r0, #16]
  5a5608:	e5903014 	ldr	r3, [r0, #20]
  5a560c:	e0620003 	rsb	r0, r2, r3
  5a5610:	e1b00140 	asrs	r0, r0, #2
  5a5614:	15130004 	ldrne	r0, [r3, #-4]
  5a5618:	ebf97fd3 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a561c:	e1a0100d 	mov	r1, sp
  5a5620:	e3a03000 	mov	r3, #0	; 0x0
  5a5624:	e58d3004 	str	r3, [sp, #4]
  5a5628:	e58d3000 	str	r3, [sp]
  5a562c:	ebf87457 	bl	3c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>
  5a5630:	ebf7acf5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a5634:	eb007a1c 	bl	5c3eac <_ZN7MenuMgr30AssociateTrackingSpotAndScriptEv>
  5a5638:	e28dd00c 	add	sp, sp, #12	; 0xc
  5a563c:	e8bd8000 	pop	{pc}
  5a5640:	008e4694 	.word	0x008e4694
