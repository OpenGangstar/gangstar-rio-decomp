/* _ZN11AnalogStick5resetEv
 * AnalogStick::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28100
 * Address: 0x00427de8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28100
 * Status: analysis listing
 */

00427de8 <_ZN11AnalogStick5resetEv>:
  427de8:	e5903024 	ldr	r3, [r0, #36]
  427dec:	eddf7a06 	flds	s15, [pc, #24]
  427df0:	edc07a20 	fsts	s15, [r0, #128]
  427df4:	edc07a1c 	fsts	s15, [r0, #112]
  427df8:	e3c33002 	bic	r3, r3, #2	; 0x2
  427dfc:	edc07a1e 	fsts	s15, [r0, #120]
  427e00:	edc07a1f 	fsts	s15, [r0, #124]
  427e04:	e5803024 	str	r3, [r0, #36]
  427e08:	e12fff1e 	bx	lr
  427e0c:	00000000 	.word	0x00000000
