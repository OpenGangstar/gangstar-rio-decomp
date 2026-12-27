/* _ZN16InGameMenuLayout6RenderEv
 * InGameMenuLayout::Render()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4114
 * Address: 0x005c2ed0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4114
 * Status: analysis listing
 */

005c2ed0 <_ZN16InGameMenuLayout6RenderEv>:
  5c2ed0:	e92d4010 	push	{r4, lr}
  5c2ed4:	e1a04000 	mov	r4, r0
  5c2ed8:	ebf736cb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c2edc:	e5d030b6 	ldrb	r3, [r0, #182]
  5c2ee0:	e3530000 	cmp	r3, #0	; 0x0
  5c2ee4:	18bd8010 	popne	{r4, pc}
  5c2ee8:	e1a00004 	mov	r0, r4
  5c2eec:	e8bd4010 	pop	{r4, lr}
  5c2ef0:	eaffe3f7 	b	5bbed4 <_ZN18SpecialFlashLayout6RenderEv>
