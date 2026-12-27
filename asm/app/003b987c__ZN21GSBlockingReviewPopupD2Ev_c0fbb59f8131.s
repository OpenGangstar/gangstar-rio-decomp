/* _ZN21GSBlockingReviewPopupD2Ev
 * GSBlockingReviewPopup::~GSBlockingReviewPopup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17574
 * Address: 0x003b987c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingReviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17574
 * Status: analysis listing
 */

003b987c <_ZN21GSBlockingReviewPopupD2Ev>:
  3b987c:	e59f3028 	ldr	r3, [pc, #40]	; 3b98ac <_ZN21GSBlockingReviewPopupD2Ev+0x30>
  3b9880:	e59f2028 	ldr	r2, [pc, #40]	; 3b98b0 <_ZN21GSBlockingReviewPopupD2Ev+0x34>
  3b9884:	e08f3003 	add	r3, pc, r3
  3b9888:	e92d4010 	push	{r4, lr}
  3b988c:	e7932002 	ldr	r2, [r3, r2]
  3b9890:	e1a04000 	mov	r4, r0
  3b9894:	e2822008 	add	r2, r2, #8	; 0x8
  3b9898:	e5802000 	str	r2, [r0]
  3b989c:	ebff5d23 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b98a0:	eb061fe8 	bl	541848 <_ZN12SoundManager12resumeAllSfxEv>
  3b98a4:	e1a00004 	mov	r0, r4
  3b98a8:	e8bd8010 	pop	{r4, pc}
  3b98ac:	00acbc20 	.word	0x00acbc20
  3b98b0:	00003c7c 	.word	0x00003c7c
