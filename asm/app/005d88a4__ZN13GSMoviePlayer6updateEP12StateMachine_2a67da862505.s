/* _ZN13GSMoviePlayer6updateEP12StateMachine
 * GSMoviePlayer::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28369
 * Address: 0x005d88a4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28369
 * Status: analysis listing
 */

005d88a4 <_ZN13GSMoviePlayer6updateEP12StateMachine>:
  5d88a4:	e92d4070 	push	{r4, r5, r6, lr}
  5d88a8:	e1a04001 	mov	r4, r1
  5d88ac:	e59f1028 	ldr	r1, [pc, #40]	; 5d88dc <_ZN13GSMoviePlayer6updateEP12StateMachine+0x38>
  5d88b0:	e3a02059 	mov	r2, #89	; 0x59
  5d88b4:	e3a03001 	mov	r3, #1	; 0x1
  5d88b8:	e3a00018 	mov	r0, #24	; 0x18
  5d88bc:	e08f1001 	add	r1, pc, r1
  5d88c0:	ebf6ce79 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5d88c4:	e1a05000 	mov	r5, r0
  5d88c8:	ebf7ada3 	bl	3c3f5c <_ZN21GSSpaceCheckAtStartupC1Ev>
  5d88cc:	e1a00004 	mov	r0, r4
  5d88d0:	e1a01005 	mov	r1, r5
  5d88d4:	e8bd4070 	pop	{r4, r5, r6, lr}
  5d88d8:	eaf73628 	b	3a6180 <_ZN12StateMachine12_switchStateEP9StateBase>
  5d88dc:	00751b94 	.word	0x00751b94
