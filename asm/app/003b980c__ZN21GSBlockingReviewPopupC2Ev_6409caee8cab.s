/* _ZN21GSBlockingReviewPopupC2Ev
 * GSBlockingReviewPopup::GSBlockingReviewPopup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21017
 * Address: 0x003b980c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingReviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21017
 * Status: analysis listing
 */

003b980c <_ZN21GSBlockingReviewPopupC2Ev>:
  3b980c:	e59f3028 	ldr	r3, [pc, #40]	; 3b983c <_ZN21GSBlockingReviewPopupC2Ev+0x30>
  3b9810:	e59f2028 	ldr	r2, [pc, #40]	; 3b9840 <_ZN21GSBlockingReviewPopupC2Ev+0x34>
  3b9814:	e08f3003 	add	r3, pc, r3
  3b9818:	e92d4010 	push	{r4, lr}
  3b981c:	e7932002 	ldr	r2, [r3, r2]
  3b9820:	e1a04000 	mov	r4, r0
  3b9824:	e2822008 	add	r2, r2, #8	; 0x8
  3b9828:	e5802000 	str	r2, [r0]
  3b982c:	ebff5d3f 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b9830:	eb061ff1 	bl	5417fc <_ZN12SoundManager11pauseAllSfxEv>
  3b9834:	e1a00004 	mov	r0, r4
  3b9838:	e8bd8010 	pop	{r4, pc}
  3b983c:	00acbc90 	.word	0x00acbc90
  3b9840:	00003c7c 	.word	0x00003c7c
