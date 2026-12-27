/* _ZN16InGameTextLayout6RenderEv
 * InGameTextLayout::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14185
 * Address: 0x005bc714  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14185
 * Status: analysis listing
 */

005bc714 <_ZN16InGameTextLayout6RenderEv>:
  5bc714:	e92d4010 	push	{r4, lr}
  5bc718:	e1a04000 	mov	r4, r0
  5bc71c:	ebf750ba 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bc720:	e5d030b6 	ldrb	r3, [r0, #182]
  5bc724:	e3530000 	cmp	r3, #0	; 0x0
  5bc728:	18bd8010 	popne	{r4, pc}
  5bc72c:	e5d43009 	ldrb	r3, [r4, #9]
  5bc730:	e3530000 	cmp	r3, #0	; 0x0
  5bc734:	18bd8010 	popne	{r4, pc}
  5bc738:	e1a00004 	mov	r0, r4
  5bc73c:	e8bd4010 	pop	{r4, lr}
  5bc740:	eafffde3 	b	5bbed4 <_ZN18SpecialFlashLayout6RenderEv>
