/* _ZN4Item11SetPositionERKN6glitch4core8vector3dIfEE
 * Item::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15939
 * Address: 0x0048b0c4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15939
 * Status: analysis listing
 */

0048b0c4 <_ZN4Item11SetPositionERKN6glitch4core8vector3dIfEE>:
  48b0c4:	e92d4070 	push	{r4, r5, r6, lr}
  48b0c8:	e1a05000 	mov	r5, r0
  48b0cc:	e1a04001 	mov	r4, r1
  48b0d0:	ebfd096c 	bl	3cd688 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  48b0d4:	e1a00005 	mov	r0, r5
  48b0d8:	e1a01004 	mov	r1, r4
  48b0dc:	e8bd4070 	pop	{r4, r5, r6, lr}
  48b0e0:	ea00f5fd 	b	4c88dc <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>
