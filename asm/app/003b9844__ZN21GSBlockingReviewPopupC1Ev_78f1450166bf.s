/* _ZN21GSBlockingReviewPopupC1Ev
 * GSBlockingReviewPopup::GSBlockingReviewPopup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33597
 * Address: 0x003b9844  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingReviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33597
 * Status: analysis listing
 */

003b9844 <_ZN21GSBlockingReviewPopupC1Ev>:
  3b9844:	e59f3028 	ldr	r3, [pc, #40]	; 3b9874 <_ZN21GSBlockingReviewPopupC1Ev+0x30>
  3b9848:	e59f2028 	ldr	r2, [pc, #40]	; 3b9878 <_ZN21GSBlockingReviewPopupC1Ev+0x34>
  3b984c:	e08f3003 	add	r3, pc, r3
  3b9850:	e92d4010 	push	{r4, lr}
  3b9854:	e7932002 	ldr	r2, [r3, r2]
  3b9858:	e1a04000 	mov	r4, r0
  3b985c:	e2822008 	add	r2, r2, #8	; 0x8
  3b9860:	e5802000 	str	r2, [r0]
  3b9864:	ebff5d31 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b9868:	eb061fe3 	bl	5417fc <_ZN12SoundManager11pauseAllSfxEv>
  3b986c:	e1a00004 	mov	r0, r4
  3b9870:	e8bd8010 	pop	{r4, pc}
  3b9874:	00acbc58 	.word	0x00acbc58
  3b9878:	00003c7c 	.word	0x00003c7c
