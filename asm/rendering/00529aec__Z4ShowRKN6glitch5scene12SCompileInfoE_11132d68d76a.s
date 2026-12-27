/* _Z4ShowRKN6glitch5scene12SCompileInfoE
 * Show(glitch::scene::SCompileInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 592
 * Address: 0x00529aec  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:Show
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 592
 * Status: analysis listing
 */

00529aec <_Z4ShowRKN6glitch5scene12SCompileInfoE>:
  529aec:	e1d031bc 	ldrh	r3, [r0, #28]
  529af0:	e3833001 	orr	r3, r3, #1	; 0x1
  529af4:	e1c031bc 	strh	r3, [r0, #28]
  529af8:	e12fff1e 	bx	lr
