/* _ZN9FPSCamera16incVerticalAngleEf
 * FPSCamera::incVerticalAngle(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30634
 * Address: 0x005072e0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30634
 * Status: analysis listing
 */

005072e0 <_ZN9FPSCamera16incVerticalAngleEf>:
  5072e0:	ee071a90 	fmsr	s15, r1
  5072e4:	eef57ac0 	fcmpezs	s15
  5072e8:	eef1fa10 	fmstat
  5072ec:	da000007 	ble	507310 <_ZN9FPSCamera16incVerticalAngleEf+0x30>
  5072f0:	eef36a0e 	fconsts	s13, #62
  5072f4:	ed907a12 	flds	s14, [r0, #72]
  5072f8:	eeb47ae6 	fcmpes	s14, s13
  5072fc:	eef1fa10 	fmstat
  507300:	5a000002 	bpl	507310 <_ZN9FPSCamera16incVerticalAngleEf+0x30>
  507304:	ee777a87 	fadds	s15, s15, s14
  507308:	edc07a12 	fsts	s15, [r0, #72]
  50730c:	e12fff1e 	bx	lr
  507310:	eef57ac0 	fcmpezs	s15
  507314:	eef1fa10 	fmstat
  507318:	512fff1e 	bxpl	lr
  50731c:	ed907a12 	flds	s14, [r0, #72]
  507320:	eddf6a04 	flds	s13, [pc, #16]
  507324:	eeb47ae6 	fcmpes	s14, s13
  507328:	eef1fa10 	fmstat
  50732c:	ce777a87 	faddsgt	s15, s15, s14
  507330:	cdc07a12 	fstsgt	s15, [r0, #72]
  507334:	e12fff1e 	bx	lr
  507338:	c2700000 	.word	0xc2700000
