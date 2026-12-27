/* _Z4HideRKN6glitch5scene12SCompileInfoE
 * Hide(glitch::scene::SCompileInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34434
 * Address: 0x00529adc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:Hide
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34434
 * Status: analysis listing
 */

00529adc <_Z4HideRKN6glitch5scene12SCompileInfoE>:
  529adc:	e1d031bc 	ldrh	r3, [r0, #28]
  529ae0:	e3c33001 	bic	r3, r3, #1	; 0x1
  529ae4:	e1c031bc 	strh	r3, [r0, #28]
  529ae8:	e12fff1e 	bx	lr
