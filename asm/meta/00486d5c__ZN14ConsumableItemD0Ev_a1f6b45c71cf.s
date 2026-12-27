/* _ZN14ConsumableItemD0Ev
 * ConsumableItem::~ConsumableItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31283
 * Address: 0x00486d5c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31283
 * Status: analysis listing
 */

00486d5c <_ZN14ConsumableItemD0Ev>:
  486d5c:	e92d4010 	push	{r4, lr}
  486d60:	e1a04000 	mov	r4, r0
  486d64:	ebfffffb 	bl	486d58 <_ZN14ConsumableItemD1Ev>
  486d68:	e1a00004 	mov	r0, r4
  486d6c:	ebfc163c 	bl	38c664 <_ZdlPv>
  486d70:	e1a00004 	mov	r0, r4
  486d74:	e8bd8010 	pop	{r4, pc}
