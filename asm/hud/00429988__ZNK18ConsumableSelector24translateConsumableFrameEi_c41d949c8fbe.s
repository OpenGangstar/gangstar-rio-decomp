/* _ZNK18ConsumableSelector24translateConsumableFrameEi
 * ConsumableSelector::translateConsumableFrame(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21640
 * Address: 0x00429988  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21640
 * Status: analysis listing
 */

00429988 <_ZNK18ConsumableSelector24translateConsumableFrameEi>:
  429988:	e24110e2 	sub	r1, r1, #226	; 0xe2
  42998c:	e3510003 	cmp	r1, #3	; 0x3
  429990:	83e00000 	mvnhi	r0, #0	; 0x0
  429994:	812fff1e 	bxhi	lr
  429998:	e59f3008 	ldr	r3, [pc, #8]	; 4299a8 <_ZNK18ConsumableSelector24translateConsumableFrameEi+0x20>
  42999c:	e08f3003 	add	r3, pc, r3
  4299a0:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  4299a4:	e12fff1e 	bx	lr
  4299a8:	0090d92c 	.word	0x0090d92c
