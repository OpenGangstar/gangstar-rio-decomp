/* _ZN14MainMenuLayout17showPopDisclaimerEv
 * MainMenuLayout::showPopDisclaimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28195
 * Address: 0x005bed9c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28195
 * Status: analysis listing
 */

005bed9c <_ZN14MainMenuLayout17showPopDisclaimerEv>:
  5bed9c:	e59f305c 	ldr	r3, [pc, #92]	; 5bee00 <_ZN14MainMenuLayout17showPopDisclaimerEv+0x64>
  5beda0:	e92d4030 	push	{r4, r5, lr}
  5beda4:	e79f5003 	ldr	r5, [pc, r3]
  5beda8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5bedac:	e5953000 	ldr	r3, [r5]
  5bedb0:	e1a0400d 	mov	r4, sp
  5bedb4:	e58d3024 	str	r3, [sp, #36]
  5bedb8:	e5901004 	ldr	r1, [r0, #4]
  5bedbc:	e1a0000d 	mov	r0, sp
  5bedc0:	eb117d90 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bedc4:	e59f1038 	ldr	r1, [pc, #56]	; 5bee04 <_ZN14MainMenuLayout17showPopDisclaimerEv+0x68>
  5bedc8:	e3a02000 	mov	r2, #0	; 0x0
  5bedcc:	e1a0000d 	mov	r0, sp
  5bedd0:	e1a03002 	mov	r3, r2
  5bedd4:	e08f1001 	add	r1, pc, r1
  5bedd8:	eb0f6f53 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5beddc:	e1a0000d 	mov	r0, sp
  5bede0:	eb0f6b00 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bede4:	e59d2024 	ldr	r2, [sp, #36]
  5bede8:	e5953000 	ldr	r3, [r5]
  5bedec:	e1520003 	cmp	r2, r3
  5bedf0:	1a000001 	bne	5bedfc <_ZN14MainMenuLayout17showPopDisclaimerEv+0x60>
  5bedf4:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5bedf8:	e8bd8030 	pop	{r4, r5, pc}
  5bedfc:	ebf6c70a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bee00:	008ca738 	.word	0x008ca738
  5bee04:	00792c9c 	.word	0x00792c9c
