/* _Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE
 * NativeOnPromptAnswer(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2006
 * Address: 0x005b16f8  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2006
 * Status: analysis listing
 */

005b16f8 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE>:
  5b16f8:	e92d4070 	push	{r4, r5, r6, lr}
  5b16fc:	e1a05000 	mov	r5, r0
  5b1700:	ebf77df5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b1704:	e59f4104 	ldr	r4, [pc, #260]	; 5b1810 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x118>
  5b1708:	e08f4004 	add	r4, pc, r4
  5b170c:	e5902010 	ldr	r2, [r0, #16]
  5b1710:	e5903014 	ldr	r3, [r0, #20]
  5b1714:	e0622003 	rsb	r2, r2, r3
  5b1718:	e1b02122 	lsrs	r2, r2, #2
  5b171c:	08bd8070 	popeq	{r4, r5, r6, pc}
  5b1720:	e5133004 	ldr	r3, [r3, #-4]
  5b1724:	e3530000 	cmp	r3, #0	; 0x0
  5b1728:	08bd8070 	popeq	{r4, r5, r6, pc}
  5b172c:	e1a00003 	mov	r0, r3
  5b1730:	e5933000 	ldr	r3, [r3]
  5b1734:	e1a0e00f 	mov	lr, pc
  5b1738:	e593f008 	ldr	pc, [r3, #8]
  5b173c:	e3500000 	cmp	r0, #0	; 0x0
  5b1740:	08bd8070 	popeq	{r4, r5, r6, pc}
  5b1744:	e59f20c8 	ldr	r2, [pc, #200]	; 5b1814 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x11c>
  5b1748:	e7943002 	ldr	r3, [r4, r2]
  5b174c:	e1500003 	cmp	r0, r3
  5b1750:	1a000003 	bne	5b1764 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x6c>
  5b1754:	ea000006 	b	5b1774 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x7c>
  5b1758:	e7943002 	ldr	r3, [r4, r2]
  5b175c:	e1500003 	cmp	r0, r3
  5b1760:	0a000003 	beq	5b1774 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x7c>
  5b1764:	e5900004 	ldr	r0, [r0, #4]
  5b1768:	e3500000 	cmp	r0, #0	; 0x0
  5b176c:	1afffff9 	bne	5b1758 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x60>
  5b1770:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b1774:	ebf77dd8 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5b1778:	e5903014 	ldr	r3, [r0, #20]
  5b177c:	e5902010 	ldr	r2, [r0, #16]
  5b1780:	e0620003 	rsb	r0, r2, r3
  5b1784:	e1b00140 	asrs	r0, r0, #2
  5b1788:	15130004 	ldrne	r0, [r3, #-4]
  5b178c:	ebf94f91 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  5b1790:	e3500000 	cmp	r0, #0	; 0x0
  5b1794:	0a000009 	beq	5b17c0 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0xc8>
  5b1798:	e5d0300c 	ldrb	r3, [r0, #12]
  5b179c:	e3530000 	cmp	r3, #0	; 0x0
  5b17a0:	0a000006 	beq	5b17c0 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0xc8>
  5b17a4:	e59f206c 	ldr	r2, [pc, #108]	; 5b1818 <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x120>
  5b17a8:	e3073af9 	movw	r3, #31481	; 0x7af9
  5b17ac:	e3403001 	movt	r3, #1	; 0x1
  5b17b0:	e3a01001 	mov	r1, #1	; 0x1
  5b17b4:	e7942002 	ldr	r2, [r4, r2]
  5b17b8:	e5922000 	ldr	r2, [r2]
  5b17bc:	e7c21003 	strb	r1, [r2, r3]
  5b17c0:	ebf77c91 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b17c4:	e5900010 	ldr	r0, [r0, #16]
  5b17c8:	eb003b2e 	bl	5c0488 <_ZN14MainMenuLayout15isUpdateMessageEv>
  5b17cc:	e3500000 	cmp	r0, #0	; 0x0
  5b17d0:	08bd8070 	popeq	{r4, r5, r6, pc}
  5b17d4:	ebf77c8c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5b17d8:	e5900010 	ldr	r0, [r0, #16]
  5b17dc:	eb003b2b 	bl	5c0490 <_ZN14MainMenuLayout18ResetUpdateMessageEv>
  5b17e0:	e5953014 	ldr	r3, [r5, #20]
  5b17e4:	e595200c 	ldr	r2, [r5, #12]
  5b17e8:	e0833083 	add	r3, r3, r3, lsl #1
  5b17ec:	e5922000 	ldr	r2, [r2]
  5b17f0:	e0820103 	add	r0, r2, r3, lsl #2
  5b17f4:	eb119af7 	bl	a183d8 <_ZNK7gameswf7ASValue6toBoolEv>
  5b17f8:	e3500000 	cmp	r0, #0	; 0x0
  5b17fc:	08bd8070 	popeq	{r4, r5, r6, pc}
  5b1800:	e59f0014 	ldr	r0, [pc, #20]	; 5b181c <_Z20NativeOnPromptAnswerRKN7gameswf12FunctionCallE+0x124>
  5b1804:	e08f0000 	add	r0, pc, r0
  5b1808:	e8bd4070 	pop	{r4, r5, r6, lr}
  5b180c:	eaf6fbed 	b	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  5b1810:	008d3d9c 	.word	0x008d3d9c
  5b1814:	00003b8c 	.word	0x00003b8c
  5b1818:	000047e0 	.word	0x000047e0
  5b181c:	0079ecd0 	.word	0x0079ecd0
