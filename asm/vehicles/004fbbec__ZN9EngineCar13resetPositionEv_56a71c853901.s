/* _ZN9EngineCar13resetPositionEv
 * EngineCar::resetPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12233
 * Address: 0x004fbbec  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12233
 * Status: analysis listing
 */

004fbbec <_ZN9EngineCar13resetPositionEv>:
  4fbbec:	eddf6a0b 	flds	s13, [pc, #44]
  4fbbf0:	edd07a46 	flds	s15, [r0, #280]
  4fbbf4:	e5903170 	ldr	r3, [r0, #368]
  4fbbf8:	e5901174 	ldr	r1, [r0, #372]
  4fbbfc:	ea000003 	b	4fbc10 <_ZN9EngineCar13resetPositionEv+0x24>
  4fbc00:	e4932004 	ldr	r2, [r3], #4
  4fbc04:	ed927a46 	flds	s14, [r2, #280]
  4fbc08:	ee377a26 	fadds	s14, s14, s13
  4fbc0c:	ee777a87 	fadds	s15, s15, s14
  4fbc10:	e1530001 	cmp	r3, r1
  4fbc14:	1afffff9 	bne	4fbc00 <_ZN9EngineCar13resetPositionEv+0x14>
  4fbc18:	ee171a90 	fmrs	r1, s15
  4fbc1c:	eafffe52 	b	4fb56c <_ZN9EngineCar11SetPositionEf>
  4fbc20:	42700000 	.word	0x42700000
