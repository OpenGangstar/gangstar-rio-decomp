/* _ZN18GSBlockingTutorialC2Ev
 * GSBlockingTutorial::GSBlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 234
 * Address: 0x003b9644  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 234
 * Status: analysis listing
 */

003b9644 <_ZN18GSBlockingTutorialC2Ev>:
  3b9644:	e59f3028 	ldr	r3, [pc, #40]	; 3b9674 <_ZN18GSBlockingTutorialC2Ev+0x30>
  3b9648:	e59f2028 	ldr	r2, [pc, #40]	; 3b9678 <_ZN18GSBlockingTutorialC2Ev+0x34>
  3b964c:	e08f3003 	add	r3, pc, r3
  3b9650:	e92d4010 	push	{r4, lr}
  3b9654:	e7932002 	ldr	r2, [r3, r2]
  3b9658:	e1a04000 	mov	r4, r0
  3b965c:	e2822008 	add	r2, r2, #8	; 0x8
  3b9660:	e5802000 	str	r2, [r0]
  3b9664:	ebff5db1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b9668:	eb062063 	bl	5417fc <_ZN12SoundManager11pauseAllSfxEv>
  3b966c:	e1a00004 	mov	r0, r4
  3b9670:	e8bd8010 	pop	{r4, pc}
  3b9674:	00acbe58 	.word	0x00acbe58
  3b9678:	000007c8 	.word	0x000007c8
