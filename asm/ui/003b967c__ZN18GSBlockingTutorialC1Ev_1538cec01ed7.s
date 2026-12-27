/* _ZN18GSBlockingTutorialC1Ev
 * GSBlockingTutorial::GSBlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2436
 * Address: 0x003b967c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2436
 * Status: analysis listing
 */

003b967c <_ZN18GSBlockingTutorialC1Ev>:
  3b967c:	e59f3028 	ldr	r3, [pc, #40]	; 3b96ac <_ZN18GSBlockingTutorialC1Ev+0x30>
  3b9680:	e59f2028 	ldr	r2, [pc, #40]	; 3b96b0 <_ZN18GSBlockingTutorialC1Ev+0x34>
  3b9684:	e08f3003 	add	r3, pc, r3
  3b9688:	e92d4010 	push	{r4, lr}
  3b968c:	e7932002 	ldr	r2, [r3, r2]
  3b9690:	e1a04000 	mov	r4, r0
  3b9694:	e2822008 	add	r2, r2, #8	; 0x8
  3b9698:	e5802000 	str	r2, [r0]
  3b969c:	ebff5da3 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b96a0:	eb062055 	bl	5417fc <_ZN12SoundManager11pauseAllSfxEv>
  3b96a4:	e1a00004 	mov	r0, r4
  3b96a8:	e8bd8010 	pop	{r4, pc}
  3b96ac:	00acbe20 	.word	0x00acbe20
  3b96b0:	000007c8 	.word	0x000007c8
