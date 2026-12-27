/* _ZN18GSBlockingTutorialD1Ev
 * GSBlockingTutorial::~GSBlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1162
 * Address: 0x003b96ec  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1162
 * Status: analysis listing
 */

003b96ec <_ZN18GSBlockingTutorialD1Ev>:
  3b96ec:	e59f3028 	ldr	r3, [pc, #40]	; 3b971c <_ZN18GSBlockingTutorialD1Ev+0x30>
  3b96f0:	e59f2028 	ldr	r2, [pc, #40]	; 3b9720 <_ZN18GSBlockingTutorialD1Ev+0x34>
  3b96f4:	e08f3003 	add	r3, pc, r3
  3b96f8:	e92d4010 	push	{r4, lr}
  3b96fc:	e7932002 	ldr	r2, [r3, r2]
  3b9700:	e1a04000 	mov	r4, r0
  3b9704:	e2822008 	add	r2, r2, #8	; 0x8
  3b9708:	e5802000 	str	r2, [r0]
  3b970c:	ebff5d87 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b9710:	eb06204c 	bl	541848 <_ZN12SoundManager12resumeAllSfxEv>
  3b9714:	e1a00004 	mov	r0, r4
  3b9718:	e8bd8010 	pop	{r4, pc}
  3b971c:	00acbdb0 	.word	0x00acbdb0
  3b9720:	000007c8 	.word	0x000007c8
