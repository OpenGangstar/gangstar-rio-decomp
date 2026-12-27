/* _ZN21GSBlockingReviewPopup6updateEP12StateMachine
 * GSBlockingReviewPopup::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30746
 * Address: 0x003b99dc  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingReviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30746
 * Status: analysis listing
 */

003b99dc <_ZN21GSBlockingReviewPopup6updateEP12StateMachine>:
  3b99dc:	e92d4070 	push	{r4, r5, r6, lr}
  3b99e0:	e1a06001 	mov	r6, r1
  3b99e4:	ebff5c08 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b99e8:	e59f40e4 	ldr	r4, [pc, #228]	; 3b9ad4 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xf8>
  3b99ec:	e08f4004 	add	r4, pc, r4
  3b99f0:	e5903004 	ldr	r3, [r0, #4]
  3b99f4:	e3530000 	cmp	r3, #0	; 0x0
  3b99f8:	0a00000a 	beq	3b9a28 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0x4c>
  3b99fc:	ebff5c02 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9a00:	e5905004 	ldr	r5, [r0, #4]
  3b9a04:	e1a00006 	mov	r0, r6
  3b9a08:	e5953000 	ldr	r3, [r5]
  3b9a0c:	e5936008 	ldr	r6, [r3, #8]
  3b9a10:	ebffb29e 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3b9a14:	ec410b16 	vmov	d6, r0, r1
  3b9a18:	eefd7bc6 	ftosizd	s15, d6
  3b9a1c:	e1a00005 	mov	r0, r5
  3b9a20:	ee171a90 	fmrs	r1, s15
  3b9a24:	e12fff36 	blx	r6
  3b9a28:	ebff5bf7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9a2c:	e5d030bc 	ldrb	r3, [r0, #188]
  3b9a30:	e3530000 	cmp	r3, #0	; 0x0
  3b9a34:	08bd8070 	popeq	{r4, r5, r6, pc}
  3b9a38:	ebff5bf3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9a3c:	e59030c0 	ldr	r3, [r0, #192]
  3b9a40:	e3530002 	cmp	r3, #2	; 0x2
  3b9a44:	0a000012 	beq	3b9a94 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xb8>
  3b9a48:	e3530001 	cmp	r3, #1	; 0x1
  3b9a4c:	0a00001d 	beq	3b9ac8 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xec>
  3b9a50:	e3530003 	cmp	r3, #3	; 0x3
  3b9a54:	0a000018 	beq	3b9abc <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xe0>
  3b9a58:	ebff5beb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9a5c:	e5903004 	ldr	r3, [r0, #4]
  3b9a60:	e3530000 	cmp	r3, #0	; 0x0
  3b9a64:	0a000007 	beq	3b9a88 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xac>
  3b9a68:	ebff5be7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9a6c:	e3a03000 	mov	r3, #0	; 0x0
  3b9a70:	e5c030f8 	strb	r3, [r0, #248]
  3b9a74:	e5c030bc 	strb	r3, [r0, #188]
  3b9a78:	e58030c0 	str	r3, [r0, #192]
  3b9a7c:	ebff5be2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b9a80:	e5900004 	ldr	r0, [r0, #4]
  3b9a84:	eb081464 	bl	5bec1c <_ZN16InGameTextLayout15hideReviewPopupEv>
  3b9a88:	ebff5d13 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3b9a8c:	e8bd4070 	pop	{r4, r5, r6, lr}
  3b9a90:	eaffb25a 	b	3a6400 <_ZN12StateMachine8popStateEv>
  3b9a94:	ebfee175 	bl	372070 <_ZN3glf15AndroidRateGameEv>
  3b9a98:	eb21dc60 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3b9a9c:	e3071395 	movw	r1, #29589	; 0x7395
  3b9aa0:	e59f3030 	ldr	r3, [pc, #48]	; 3b9ad8 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xfc>
  3b9aa4:	e7943003 	ldr	r3, [r4, r3]
  3b9aa8:	e5933000 	ldr	r3, [r3]
  3b9aac:	e593267c 	ldr	r2, [r3, #1660]
  3b9ab0:	e2822001 	add	r2, r2, #1	; 0x1
  3b9ab4:	eb0187fc 	bl	41baac <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3294>
  3b9ab8:	eaffffe6 	b	3b9a58 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0x7c>
  3b9abc:	eb21dc57 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3b9ac0:	e3071397 	movw	r1, #29591	; 0x7397
  3b9ac4:	eafffff5 	b	3b9aa0 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xc4>
  3b9ac8:	eb21dc54 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  3b9acc:	e3071396 	movw	r1, #29590	; 0x7396
  3b9ad0:	eafffff2 	b	3b9aa0 <_ZN21GSBlockingReviewPopup6updateEP12StateMachine+0xc4>
  3b9ad4:	00acbab8 	.word	0x00acbab8
  3b9ad8:	00003748 	.word	0x00003748
