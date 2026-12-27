/* _ZN14MainMenuLayout16hideReviewPopup2Ev
 * MainMenuLayout::hideReviewPopup2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13452
 * Address: 0x005bed1c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13452
 * Status: analysis listing
 */

005bed1c <_ZN14MainMenuLayout16hideReviewPopup2Ev>:
  5bed1c:	e59f306c 	ldr	r3, [pc, #108]	; 5bed90 <_ZN14MainMenuLayout16hideReviewPopup2Ev+0x74>
  5bed20:	e92d4030 	push	{r4, r5, lr}
  5bed24:	e79f5003 	ldr	r5, [pc, r3]
  5bed28:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5bed2c:	e5953000 	ldr	r3, [r5]
  5bed30:	e1a0400d 	mov	r4, sp
  5bed34:	e58d3024 	str	r3, [sp, #36]
  5bed38:	e5901004 	ldr	r1, [r0, #4]
  5bed3c:	e1a0000d 	mov	r0, sp
  5bed40:	eb117db0 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bed44:	e59f1048 	ldr	r1, [pc, #72]	; 5bed94 <_ZN14MainMenuLayout16hideReviewPopup2Ev+0x78>
  5bed48:	e3a02000 	mov	r2, #0	; 0x0
  5bed4c:	e1a0000d 	mov	r0, sp
  5bed50:	e1a03002 	mov	r3, r2
  5bed54:	e08f1001 	add	r1, pc, r1
  5bed58:	eb0f6f73 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bed5c:	e1a0000d 	mov	r0, sp
  5bed60:	eb0f6b20 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bed64:	e59d2024 	ldr	r2, [sp, #36]
  5bed68:	e5953000 	ldr	r3, [r5]
  5bed6c:	e1520003 	cmp	r2, r3
  5bed70:	e59f3020 	ldr	r3, [pc, #32]	; 5bed98 <_ZN14MainMenuLayout16hideReviewPopup2Ev+0x7c>
  5bed74:	e3a02000 	mov	r2, #0	; 0x0
  5bed78:	e79f3003 	ldr	r3, [pc, r3]
  5bed7c:	e5832000 	str	r2, [r3]
  5bed80:	1a000001 	bne	5bed8c <_ZN14MainMenuLayout16hideReviewPopup2Ev+0x70>
  5bed84:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5bed88:	e8bd8030 	pop	{r4, r5, pc}
  5bed8c:	ebf6c726 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bed90:	008ca7b8 	.word	0x008ca7b8
  5bed94:	00792d08 	.word	0x00792d08
  5bed98:	008c95ec 	.word	0x008c95ec
