/* _ZNK18ConsumableSelector23translateConsumableTypeEi
 * ConsumableSelector::translateConsumableType(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25328
 * Address: 0x00429968  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25328
 * Status: analysis listing
 */

00429968 <_ZNK18ConsumableSelector23translateConsumableTypeEi>:
  429968:	e3510003 	cmp	r1, #3	; 0x3
  42996c:	83e00000 	mvnhi	r0, #0	; 0x0
  429970:	812fff1e 	bxhi	lr
  429974:	e59f3008 	ldr	r3, [pc, #8]	; 429984 <_ZNK18ConsumableSelector23translateConsumableTypeEi+0x1c>
  429978:	e08f3003 	add	r3, pc, r3
  42997c:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  429980:	e12fff1e 	bx	lr
  429984:	0090d940 	.word	0x0090d940
