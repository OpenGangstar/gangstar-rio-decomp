/* _ZN8Airplane12playDriveSfxEj
 * Airplane::playDriveSfx(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36247
 * Address: 0x004d42c0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 36247
 * Status: analysis listing
 */

004d42c0 <_ZN8Airplane12playDriveSfxEj>:
  4d42c0:	e5903518 	ldr	r3, [r0, #1304]
  4d42c4:	e3130010 	tst	r3, #16	; 0x10
  4d42c8:	012fff1e 	bxeq	lr
  4d42cc:	e3510001 	cmp	r1, #1	; 0x1
  4d42d0:	912fff1e 	bxls	lr
  4d42d4:	ea052ffb 	b	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
