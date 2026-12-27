/* _ZN21GSBlockingReviewPopupD1Ev
 * GSBlockingReviewPopup::~GSBlockingReviewPopup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2646
 * Address: 0x003b98b4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingReviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2646
 * Status: analysis listing
 */

003b98b4 <_ZN21GSBlockingReviewPopupD1Ev>:
  3b98b4:	e59f3028 	ldr	r3, [pc, #40]	; 3b98e4 <_ZN21GSBlockingReviewPopupD1Ev+0x30>
  3b98b8:	e59f2028 	ldr	r2, [pc, #40]	; 3b98e8 <_ZN21GSBlockingReviewPopupD1Ev+0x34>
  3b98bc:	e08f3003 	add	r3, pc, r3
  3b98c0:	e92d4010 	push	{r4, lr}
  3b98c4:	e7932002 	ldr	r2, [r3, r2]
  3b98c8:	e1a04000 	mov	r4, r0
  3b98cc:	e2822008 	add	r2, r2, #8	; 0x8
  3b98d0:	e5802000 	str	r2, [r0]
  3b98d4:	ebff5d15 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b98d8:	eb061fda 	bl	541848 <_ZN12SoundManager12resumeAllSfxEv>
  3b98dc:	e1a00004 	mov	r0, r4
  3b98e0:	e8bd8010 	pop	{r4, pc}
  3b98e4:	00acbbe8 	.word	0x00acbbe8
  3b98e8:	00003c7c 	.word	0x00003c7c
