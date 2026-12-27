/* _ZN7Jetpack11SetRotationERKN6glitch4core10quaternionE
 * Jetpack::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22600
 * Address: 0x004ecf18  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 22600
 * Status: analysis listing
 */

004ecf18 <_ZN7Jetpack11SetRotationERKN6glitch4core10quaternionE>:
  4ecf18:	e92d4070 	push	{r4, r5, r6, lr}
  4ecf1c:	e1a04000 	mov	r4, r0
  4ecf20:	e1a05001 	mov	r5, r1
  4ecf24:	eb04e1b4 	bl	6255fc <_ZN7Vehicle11SetRotationERKN6glitch4core10quaternionE>
  4ecf28:	edd57a00 	flds	s15, [r5]
  4ecf2c:	ee173a90 	fmrs	r3, s15
  4ecf30:	e5843894 	str	r3, [r4, #2196]
  4ecf34:	edd57a01 	flds	s15, [r5, #4]
  4ecf38:	ee173a90 	fmrs	r3, s15
  4ecf3c:	e5843898 	str	r3, [r4, #2200]
  4ecf40:	edd57a02 	flds	s15, [r5, #8]
  4ecf44:	ee173a90 	fmrs	r3, s15
  4ecf48:	e584389c 	str	r3, [r4, #2204]
  4ecf4c:	edd57a03 	flds	s15, [r5, #12]
  4ecf50:	ee173a90 	fmrs	r3, s15
  4ecf54:	e58438a0 	str	r3, [r4, #2208]
  4ecf58:	e8bd8070 	pop	{r4, r5, r6, pc}
