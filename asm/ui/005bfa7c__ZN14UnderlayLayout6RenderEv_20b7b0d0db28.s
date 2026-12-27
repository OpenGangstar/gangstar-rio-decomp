/* _ZN14UnderlayLayout6RenderEv
 * UnderlayLayout::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27049
 * Address: 0x005bfa7c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27049
 * Status: analysis listing
 */

005bfa7c <_ZN14UnderlayLayout6RenderEv>:
  5bfa7c:	e92d4010 	push	{r4, lr}
  5bfa80:	e1a04000 	mov	r4, r0
  5bfa84:	ebf743e0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bfa88:	e5d030b6 	ldrb	r3, [r0, #182]
  5bfa8c:	e3530000 	cmp	r3, #0	; 0x0
  5bfa90:	18bd8010 	popne	{r4, pc}
  5bfa94:	ebf74461 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5bfa98:	ebfe5b9b 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5bfa9c:	e3500000 	cmp	r0, #0	; 0x0
  5bfaa0:	18bd8010 	popne	{r4, pc}
  5bfaa4:	e1a00004 	mov	r0, r4
  5bfaa8:	e8bd4010 	pop	{r4, lr}
  5bfaac:	eafff108 	b	5bbed4 <_ZN18SpecialFlashLayout6RenderEv>
