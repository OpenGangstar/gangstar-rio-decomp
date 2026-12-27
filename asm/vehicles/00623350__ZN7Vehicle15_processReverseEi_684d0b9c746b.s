/* _ZN7Vehicle15_processReverseEi
 * Vehicle::_processReverse(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15465
 * Address: 0x00623350  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 15465
 * Status: analysis listing
 */

00623350 <_ZN7Vehicle15_processReverseEi>:
  623350:	e2803e52 	add	r3, r0, #1312	; 0x520
  623354:	ed907aba 	flds	s14, [r0, #744]
  623358:	e283300c 	add	r3, r3, #12	; 0xc
  62335c:	edd37a00 	flds	s15, [r3]
  623360:	ee677a67 	fnmuls	s15, s14, s15
  623364:	ee173a90 	fmrs	r3, s15
  623368:	e5803550 	str	r3, [r0, #1360]
  62336c:	e12fff1e 	bx	lr
