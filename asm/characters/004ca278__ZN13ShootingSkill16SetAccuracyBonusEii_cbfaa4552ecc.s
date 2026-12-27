/* _ZN13ShootingSkill16SetAccuracyBonusEii
 * ShootingSkill::SetAccuracyBonus(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13301
 * Address: 0x004ca278  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:ShootingSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13301
 * Status: analysis listing
 */

004ca278 <_ZN13ShootingSkill16SetAccuracyBonusEii>:
  4ca278:	eeb77b00 	fconstd	d7, #112
  4ca27c:	ed9f5b0f 	vldr	d5, [pc, #60]	; 4ca2c0 <_ZN13ShootingSkill16SetAccuracyBonusEii+0x48>
  4ca280:	e0020291 	mul	r2, r1, r2
  4ca284:	ee042a10 	fmsr	s8, r2
  4ca288:	eddf6a0e 	flds	s13, [pc, #56]
  4ca28c:	e59f3038 	ldr	r3, [pc, #56]	; 4ca2cc <_ZN13ShootingSkill16SetAccuracyBonusEii+0x54>
  4ca290:	e79f3003 	ldr	r3, [pc, r3]
  4ca294:	e5933000 	ldr	r3, [r3]
  4ca298:	eeb84bc4 	fsitod	d4, s8
  4ca29c:	ee047b05 	fmacd	d7, d4, d5
  4ca2a0:	eef77bc7 	fcvtsd	s15, d7
  4ca2a4:	eef47a66 	fcmps	s15, s13
  4ca2a8:	eef1fa10 	fmstat
  4ca2ac:	4ef07a66 	fcpysmi	s15, s13
  4ca2b0:	ee172a90 	fmrs	r2, s15
  4ca2b4:	e5832a30 	str	r2, [r3, #2608]
  4ca2b8:	e12fff1e 	bx	lr
  4ca2bc:	e320f000 	nop	{0}
  4ca2c0:	47ae147b 	.word	0x47ae147b
  4ca2c4:	bf847ae1 	.word	0xbf847ae1
  4ca2c8:	00000000 	.word	0x00000000
  4ca2cc:	009be95c 	.word	0x009be95c
