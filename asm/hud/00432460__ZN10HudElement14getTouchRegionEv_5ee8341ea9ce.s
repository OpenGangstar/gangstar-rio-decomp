/* _ZN10HudElement14getTouchRegionEv
 * HudElement::getTouchRegion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15466
 * Address: 0x00432460  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15466
 * Status: analysis listing
 */

00432460 <_ZN10HudElement14getTouchRegionEv>:
  432460:	edd17a16 	flds	s15, [r1, #88]
  432464:	edc07a00 	fsts	s15, [r0]
  432468:	edd17a17 	flds	s15, [r1, #92]
  43246c:	edc07a01 	fsts	s15, [r0, #4]
  432470:	edd17a18 	flds	s15, [r1, #96]
  432474:	edc07a02 	fsts	s15, [r0, #8]
  432478:	edd17a19 	flds	s15, [r1, #100]
  43247c:	edc07a03 	fsts	s15, [r0, #12]
  432480:	e12fff1e 	bx	lr
