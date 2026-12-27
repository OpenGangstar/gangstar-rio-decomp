/* _ZN11TrackingLog21AddEntryInAppPurchaseEPKcii
 * TrackingLog::AddEntryInAppPurchase(char const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34149
 * Address: 0x0055c7ec  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 34149
 * Status: analysis listing
 */

0055c7ec <_ZN11TrackingLog21AddEntryInAppPurchaseEPKcii>:
  55c7ec:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  55c7f0:	e59f40b4 	ldr	r4, [pc, #180]	; 55c8ac <_ZN11TrackingLog21AddEntryInAppPurchaseEPKcii+0xc0>
  55c7f4:	e59f50b4 	ldr	r5, [pc, #180]	; 55c8b0 <_ZN11TrackingLog21AddEntryInAppPurchaseEPKcii+0xc4>
  55c7f8:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c7fc:	e08f4004 	add	r4, pc, r4
  55c800:	e1a0a002 	mov	sl, r2
  55c804:	e28d6004 	add	r6, sp, #4	; 0x4
  55c808:	e1a07000 	mov	r7, r0
  55c80c:	e7942005 	ldr	r2, [r4, r5]
  55c810:	e1a00006 	mov	r0, r6
  55c814:	e302c3d8 	movw	ip, #9176	; 0x23d8
  55c818:	e1a08003 	mov	r8, r3
  55c81c:	e58dc004 	str	ip, [sp, #4]
  55c820:	e3e03000 	mvn	r3, #0	; 0x0
  55c824:	e282200c 	add	r2, r2, #12	; 0xc
  55c828:	e58d3028 	str	r3, [sp, #40]
  55c82c:	e58d3010 	str	r3, [sp, #16]
  55c830:	e58d3014 	str	r3, [sp, #20]
  55c834:	e58d3018 	str	r3, [sp, #24]
  55c838:	e58d301c 	str	r3, [sp, #28]
  55c83c:	e58d3020 	str	r3, [sp, #32]
  55c840:	e58d3024 	str	r3, [sp, #36]
  55c844:	e58d2034 	str	r2, [sp, #52]
  55c848:	e3a02000 	mov	r2, #0	; 0x0
  55c84c:	e58d200c 	str	r2, [sp, #12]
  55c850:	eb000264 	bl	55d1e8 <_ZN16TrackingLogEntry14setStringParamEPKc>
  55c854:	e1a00007 	mov	r0, r7
  55c858:	e1a01006 	mov	r1, r6
  55c85c:	e3580000 	cmp	r8, #0	; 0x0
  55c860:	158da020 	strne	sl, [sp, #32]
  55c864:	058da024 	streq	sl, [sp, #36]
  55c868:	ebfffe18 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c86c:	e7943005 	ldr	r3, [r4, r5]
  55c870:	e59d4034 	ldr	r4, [sp, #52]
  55c874:	e244400c 	sub	r4, r4, #12	; 0xc
  55c878:	e1540003 	cmp	r4, r3
  55c87c:	1a000001 	bne	55c888 <_ZN11TrackingLog21AddEntryInAppPurchaseEPKcii+0x9c>
  55c880:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c884:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  55c888:	e2840008 	add	r0, r4, #8	; 0x8
  55c88c:	e3e01000 	mvn	r1, #0	; 0x0
  55c890:	eb1c9d92 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c894:	e3500000 	cmp	r0, #0	; 0x0
  55c898:	cafffff8 	bgt	55c880 <_ZN11TrackingLog21AddEntryInAppPurchaseEPKcii+0x94>
  55c89c:	e1a00004 	mov	r0, r4
  55c8a0:	e3a01000 	mov	r1, #0	; 0x0
  55c8a4:	ebf8beb5 	bl	38c380 <_Z10CustomFreePvi>
  55c8a8:	eafffff4 	b	55c880 <_ZN11TrackingLog21AddEntryInAppPurchaseEPKcii+0x94>
  55c8ac:	00928ca8 	.word	0x00928ca8
  55c8b0:	000041b8 	.word	0x000041b8
