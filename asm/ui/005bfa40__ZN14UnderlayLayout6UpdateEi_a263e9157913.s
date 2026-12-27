/* _ZN14UnderlayLayout6UpdateEi
 * UnderlayLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20127
 * Address: 0x005bfa40  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20127
 * Status: analysis listing
 */

005bfa40 <_ZN14UnderlayLayout6UpdateEi>:
  5bfa40:	e92d4070 	push	{r4, r5, r6, lr}
  5bfa44:	e1a04000 	mov	r4, r0
  5bfa48:	e1a05001 	mov	r5, r1
  5bfa4c:	ebf743ee 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bfa50:	e5d030b6 	ldrb	r3, [r0, #182]
  5bfa54:	e3530000 	cmp	r3, #0	; 0x0
  5bfa58:	18bd8070 	popne	{r4, r5, r6, pc}
  5bfa5c:	ebf7446f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5bfa60:	ebfe5ba9 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5bfa64:	e3500000 	cmp	r0, #0	; 0x0
  5bfa68:	18bd8070 	popne	{r4, r5, r6, pc}
  5bfa6c:	e1a00004 	mov	r0, r4
  5bfa70:	e1a01005 	mov	r1, r5
  5bfa74:	e8bd4070 	pop	{r4, r5, r6, lr}
  5bfa78:	eaffef8f 	b	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
