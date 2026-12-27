/* _ZN18GSBlockingTutorialD2Ev
 * GSBlockingTutorial::~GSBlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20811
 * Address: 0x003b96b4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20811
 * Status: analysis listing
 */

003b96b4 <_ZN18GSBlockingTutorialD2Ev>:
  3b96b4:	e59f3028 	ldr	r3, [pc, #40]	; 3b96e4 <_ZN18GSBlockingTutorialD2Ev+0x30>
  3b96b8:	e59f2028 	ldr	r2, [pc, #40]	; 3b96e8 <_ZN18GSBlockingTutorialD2Ev+0x34>
  3b96bc:	e08f3003 	add	r3, pc, r3
  3b96c0:	e92d4010 	push	{r4, lr}
  3b96c4:	e7932002 	ldr	r2, [r3, r2]
  3b96c8:	e1a04000 	mov	r4, r0
  3b96cc:	e2822008 	add	r2, r2, #8	; 0x8
  3b96d0:	e5802000 	str	r2, [r0]
  3b96d4:	ebff5d95 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b96d8:	eb06205a 	bl	541848 <_ZN12SoundManager12resumeAllSfxEv>
  3b96dc:	e1a00004 	mov	r0, r4
  3b96e0:	e8bd8010 	pop	{r4, pc}
  3b96e4:	00acbde8 	.word	0x00acbde8
  3b96e8:	000007c8 	.word	0x000007c8
