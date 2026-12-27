/* _ZN18ConsumableSelector13setConsumableEN14ConsumableType4EnumE
 * ConsumableSelector::setConsumable(ConsumableType::Enum)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30850
 * Address: 0x00429954  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30850
 * Status: analysis listing
 */

00429954 <_ZN18ConsumableSelector13setConsumableEN14ConsumableType4EnumE>:
  429954:	e92d4010 	push	{r4, lr}
  429958:	e1a04000 	mov	r4, r0
  42995c:	eb000001 	bl	429968 <_ZNK18ConsumableSelector23translateConsumableTypeEi>
  429960:	e5840068 	str	r0, [r4, #104]
  429964:	e8bd8010 	pop	{r4, pc}
