/* _ZN16InGameTextLayout26setReputationGainTextShortEPKc
 * InGameTextLayout::setReputationGainTextShort(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6347
 * Address: 0x005bd830  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6347
 * Status: analysis listing
 */

005bd830 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc>:
  5bd830:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bd834:	e59f414c 	ldr	r4, [pc, #332]	; 5bd988 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x158>
  5bd838:	e59f514c 	ldr	r5, [pc, #332]	; 5bd98c <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x15c>
  5bd83c:	e24dd094 	sub	sp, sp, #148	; 0x94
  5bd840:	e08f4004 	add	r4, pc, r4
  5bd844:	e2516000 	subs	r6, r1, #0	; 0x0
  5bd848:	e58d0000 	str	r0, [sp]
  5bd84c:	e7943005 	ldr	r3, [r4, r5]
  5bd850:	e5933000 	ldr	r3, [r3]
  5bd854:	e58d308c 	str	r3, [sp, #140]
  5bd858:	0a000006 	beq	5bd878 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x48>
  5bd85c:	e1a00006 	mov	r0, r6
  5bd860:	ebf6cb3f 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5bd864:	e3500001 	cmp	r0, #1	; 0x1
  5bd868:	9a000002 	bls	5bd878 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x48>
  5bd86c:	ebf7ef52 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  5bd870:	e3500000 	cmp	r0, #0	; 0x0
  5bd874:	0a00003b 	beq	5bd968 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x138>
  5bd878:	e28d9020 	add	r9, sp, #32	; 0x20
  5bd87c:	e1a01006 	mov	r1, r6
  5bd880:	e1a00009 	mov	r0, r9
  5bd884:	e3a0b000 	mov	fp, #0	; 0x0
  5bd888:	e5cdb020 	strb	fp, [sp, #32]
  5bd88c:	e28da008 	add	sl, sp, #8	; 0x8
  5bd890:	e5cdb021 	strb	fp, [sp, #33]
  5bd894:	eb116e84 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd898:	eeb37b02 	fconstd	d7, #50
  5bd89c:	e59f10ec 	ldr	r1, [pc, #236]	; 5bd990 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x160>
  5bd8a0:	e1a0000a 	mov	r0, sl
  5bd8a4:	e3a08002 	mov	r8, #2	; 0x2
  5bd8a8:	e08f1001 	add	r1, pc, r1
  5bd8ac:	e28d3068 	add	r3, sp, #104	; 0x68
  5bd8b0:	e5cdb02d 	strb	fp, [sp, #45]
  5bd8b4:	e28d7044 	add	r7, sp, #68	; 0x44
  5bd8b8:	e58d3004 	str	r3, [sp, #4]
  5bd8bc:	e5cdb008 	strb	fp, [sp, #8]
  5bd8c0:	e5cdb009 	strb	fp, [sp, #9]
  5bd8c4:	e5cd802c 	strb	r8, [sp, #44]
  5bd8c8:	e59f60c4 	ldr	r6, [pc, #196]	; 5bd994 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x164>
  5bd8cc:	ed8d7b0c 	vstr	d7, [sp, #48]
  5bd8d0:	e08f6006 	add	r6, pc, r6
  5bd8d4:	ed8d7b0e 	vstr	d7, [sp, #56]
  5bd8d8:	eb116e73 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd8dc:	eeb27b06 	fconstd	d7, #38
  5bd8e0:	e59d3000 	ldr	r3, [sp]
  5bd8e4:	e59d0004 	ldr	r0, [sp, #4]
  5bd8e8:	e5931004 	ldr	r1, [r3, #4]
  5bd8ec:	e5cdb015 	strb	fp, [sp, #21]
  5bd8f0:	e5cd8014 	strb	r8, [sp, #20]
  5bd8f4:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd8f8:	ed8d7b0e 	vstr	d7, [sp, #56]
  5bd8fc:	eb1182c1 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd900:	e1a02009 	mov	r2, r9
  5bd904:	e1a01006 	mov	r1, r6
  5bd908:	e1a03008 	mov	r3, r8
  5bd90c:	e59d0004 	ldr	r0, [sp, #4]
  5bd910:	eb0f7485 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd914:	e59d0004 	ldr	r0, [sp, #4]
  5bd918:	eb0f7032 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd91c:	e59d3000 	ldr	r3, [sp]
  5bd920:	e1a00007 	mov	r0, r7
  5bd924:	e5931004 	ldr	r1, [r3, #4]
  5bd928:	eb1182b6 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd92c:	e1a01006 	mov	r1, r6
  5bd930:	e1a0200a 	mov	r2, sl
  5bd934:	e1a03008 	mov	r3, r8
  5bd938:	e1a00007 	mov	r0, r7
  5bd93c:	eb0f747a 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd940:	e1a00007 	mov	r0, r7
  5bd944:	eb0f7027 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd948:	e28a000c 	add	r0, sl, #12	; 0xc
  5bd94c:	eb116bdd 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd950:	e1a0000a 	mov	r0, sl
  5bd954:	eb116bdb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd958:	e289000c 	add	r0, r9, #12	; 0xc
  5bd95c:	eb116bd9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd960:	e1a00009 	mov	r0, r9
  5bd964:	eb116bd7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd968:	e7943005 	ldr	r3, [r4, r5]
  5bd96c:	e59d208c 	ldr	r2, [sp, #140]
  5bd970:	e5933000 	ldr	r3, [r3]
  5bd974:	e1520003 	cmp	r2, r3
  5bd978:	1a000001 	bne	5bd984 <_ZN16InGameTextLayout26setReputationGainTextShortEPKc+0x154>
  5bd97c:	e28dd094 	add	sp, sp, #148	; 0x94
  5bd980:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5bd984:	ebf6cc28 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd988:	008c7c64 	.word	0x008c7c64
  5bd98c:	00004038 	.word	0x00004038
  5bd990:	007b6c3c 	.word	0x007b6c3c
  5bd994:	00794078 	.word	0x00794078
