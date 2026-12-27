/* _ZN10HudElement13SetElemRegionEffff
 * HudElement::SetElemRegion(float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34883
 * Address: 0x00432484  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34883
 * Status: analysis listing
 */

00432484 <_ZN10HudElement13SetElemRegionEffff>:
  432484:	eddd7a00 	flds	s15, [sp]
  432488:	e5801058 	str	r1, [r0, #88]
  43248c:	edc07a19 	fsts	s15, [r0, #100]
  432490:	e580205c 	str	r2, [r0, #92]
  432494:	e5803060 	str	r3, [r0, #96]
  432498:	e12fff1e 	bx	lr
