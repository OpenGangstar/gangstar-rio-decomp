/* _ZN14MainMenuLayout16showReviewPopup2Ev
 * MainMenuLayout::showReviewPopup2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22751
 * Address: 0x005bec9c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22751
 * Status: analysis listing
 */

005bec9c <_ZN14MainMenuLayout16showReviewPopup2Ev>:
  5bec9c:	e59f306c 	ldr	r3, [pc, #108]	; 5bed10 <_ZN14MainMenuLayout16showReviewPopup2Ev+0x74>
  5beca0:	e92d4030 	push	{r4, r5, lr}
  5beca4:	e79f5003 	ldr	r5, [pc, r3]
  5beca8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5becac:	e5953000 	ldr	r3, [r5]
  5becb0:	e1a0400d 	mov	r4, sp
  5becb4:	e58d3024 	str	r3, [sp, #36]
  5becb8:	e5901004 	ldr	r1, [r0, #4]
  5becbc:	e1a0000d 	mov	r0, sp
  5becc0:	eb117dd0 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5becc4:	e59f1048 	ldr	r1, [pc, #72]	; 5bed14 <_ZN14MainMenuLayout16showReviewPopup2Ev+0x78>
  5becc8:	e3a02000 	mov	r2, #0	; 0x0
  5beccc:	e1a0000d 	mov	r0, sp
  5becd0:	e1a03002 	mov	r3, r2
  5becd4:	e08f1001 	add	r1, pc, r1
  5becd8:	eb0f6f93 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5becdc:	e1a0000d 	mov	r0, sp
  5bece0:	eb0f6b40 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bece4:	e59d2024 	ldr	r2, [sp, #36]
  5bece8:	e5953000 	ldr	r3, [r5]
  5becec:	e1520003 	cmp	r2, r3
  5becf0:	e59f3020 	ldr	r3, [pc, #32]	; 5bed18 <_ZN14MainMenuLayout16showReviewPopup2Ev+0x7c>
  5becf4:	e3a02001 	mov	r2, #1	; 0x1
  5becf8:	e79f3003 	ldr	r3, [pc, r3]
  5becfc:	e5832000 	str	r2, [r3]
  5bed00:	1a000001 	bne	5bed0c <_ZN14MainMenuLayout16showReviewPopup2Ev+0x70>
  5bed04:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5bed08:	e8bd8030 	pop	{r4, r5, pc}
  5bed0c:	ebf6c746 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bed10:	008ca838 	.word	0x008ca838
  5bed14:	00792d74 	.word	0x00792d74
  5bed18:	008c966c 	.word	0x008c966c
