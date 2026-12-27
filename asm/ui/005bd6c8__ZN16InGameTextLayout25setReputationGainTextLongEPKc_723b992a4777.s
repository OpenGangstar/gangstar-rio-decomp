/* _ZN16InGameTextLayout25setReputationGainTextLongEPKc
 * InGameTextLayout::setReputationGainTextLong(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2109
 * Address: 0x005bd6c8  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2109
 * Status: analysis listing
 */

005bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>:
  5bd6c8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bd6cc:	e59f414c 	ldr	r4, [pc, #332]	; 5bd820 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x158>
  5bd6d0:	e59f514c 	ldr	r5, [pc, #332]	; 5bd824 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x15c>
  5bd6d4:	e24dd094 	sub	sp, sp, #148	; 0x94
  5bd6d8:	e08f4004 	add	r4, pc, r4
  5bd6dc:	e2516000 	subs	r6, r1, #0	; 0x0
  5bd6e0:	e58d0000 	str	r0, [sp]
  5bd6e4:	e7943005 	ldr	r3, [r4, r5]
  5bd6e8:	e5933000 	ldr	r3, [r3]
  5bd6ec:	e58d308c 	str	r3, [sp, #140]
  5bd6f0:	0a000006 	beq	5bd710 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x48>
  5bd6f4:	e1a00006 	mov	r0, r6
  5bd6f8:	ebf6cb99 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5bd6fc:	e3500001 	cmp	r0, #1	; 0x1
  5bd700:	9a000002 	bls	5bd710 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x48>
  5bd704:	ebf7efac 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  5bd708:	e3500000 	cmp	r0, #0	; 0x0
  5bd70c:	0a00003b 	beq	5bd800 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x138>
  5bd710:	e28d9020 	add	r9, sp, #32	; 0x20
  5bd714:	e1a01006 	mov	r1, r6
  5bd718:	e1a00009 	mov	r0, r9
  5bd71c:	e3a0b000 	mov	fp, #0	; 0x0
  5bd720:	e5cdb020 	strb	fp, [sp, #32]
  5bd724:	e28da008 	add	sl, sp, #8	; 0x8
  5bd728:	e5cdb021 	strb	fp, [sp, #33]
  5bd72c:	eb116ede 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd730:	eeb27b06 	fconstd	d7, #38
  5bd734:	e59f10ec 	ldr	r1, [pc, #236]	; 5bd828 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x160>
  5bd738:	e1a0000a 	mov	r0, sl
  5bd73c:	e3a08002 	mov	r8, #2	; 0x2
  5bd740:	e08f1001 	add	r1, pc, r1
  5bd744:	e28d3068 	add	r3, sp, #104	; 0x68
  5bd748:	e5cdb02d 	strb	fp, [sp, #45]
  5bd74c:	e28d7044 	add	r7, sp, #68	; 0x44
  5bd750:	e58d3004 	str	r3, [sp, #4]
  5bd754:	e5cdb008 	strb	fp, [sp, #8]
  5bd758:	e5cdb009 	strb	fp, [sp, #9]
  5bd75c:	e5cd802c 	strb	r8, [sp, #44]
  5bd760:	e59f60c4 	ldr	r6, [pc, #196]	; 5bd82c <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x164>
  5bd764:	ed8d7b0c 	vstr	d7, [sp, #48]
  5bd768:	e08f6006 	add	r6, pc, r6
  5bd76c:	ed8d7b0e 	vstr	d7, [sp, #56]
  5bd770:	eb116ecd 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd774:	eeb37b02 	fconstd	d7, #50
  5bd778:	e59d3000 	ldr	r3, [sp]
  5bd77c:	e59d0004 	ldr	r0, [sp, #4]
  5bd780:	e5931004 	ldr	r1, [r3, #4]
  5bd784:	e5cdb015 	strb	fp, [sp, #21]
  5bd788:	e5cd8014 	strb	r8, [sp, #20]
  5bd78c:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd790:	ed8d7b0e 	vstr	d7, [sp, #56]
  5bd794:	eb11831b 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd798:	e1a02009 	mov	r2, r9
  5bd79c:	e1a01006 	mov	r1, r6
  5bd7a0:	e1a03008 	mov	r3, r8
  5bd7a4:	e59d0004 	ldr	r0, [sp, #4]
  5bd7a8:	eb0f74df 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd7ac:	e59d0004 	ldr	r0, [sp, #4]
  5bd7b0:	eb0f708c 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd7b4:	e59d3000 	ldr	r3, [sp]
  5bd7b8:	e1a00007 	mov	r0, r7
  5bd7bc:	e5931004 	ldr	r1, [r3, #4]
  5bd7c0:	eb118310 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd7c4:	e1a01006 	mov	r1, r6
  5bd7c8:	e1a0200a 	mov	r2, sl
  5bd7cc:	e1a03008 	mov	r3, r8
  5bd7d0:	e1a00007 	mov	r0, r7
  5bd7d4:	eb0f74d4 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd7d8:	e1a00007 	mov	r0, r7
  5bd7dc:	eb0f7081 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd7e0:	e28a000c 	add	r0, sl, #12	; 0xc
  5bd7e4:	eb116c37 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd7e8:	e1a0000a 	mov	r0, sl
  5bd7ec:	eb116c35 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd7f0:	e289000c 	add	r0, r9, #12	; 0xc
  5bd7f4:	eb116c33 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd7f8:	e1a00009 	mov	r0, r9
  5bd7fc:	eb116c31 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd800:	e7943005 	ldr	r3, [r4, r5]
  5bd804:	e59d208c 	ldr	r2, [sp, #140]
  5bd808:	e5933000 	ldr	r3, [r3]
  5bd80c:	e1520003 	cmp	r2, r3
  5bd810:	1a000001 	bne	5bd81c <_ZN16InGameTextLayout25setReputationGainTextLongEPKc+0x154>
  5bd814:	e28dd094 	add	sp, sp, #148	; 0x94
  5bd818:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5bd81c:	ebf6cc82 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd820:	008c7dcc 	.word	0x008c7dcc
  5bd824:	00004038 	.word	0x00004038
  5bd828:	007b6da4 	.word	0x007b6da4
  5bd82c:	007941e0 	.word	0x007941e0
