/* _ZN12DrivingSkill20SetAccelerationBonusEii
 * DrivingSkill::SetAccelerationBonus(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32379
 * Address: 0x004ca0e0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32379
 * Status: analysis listing
 */

004ca0e0 <_ZN12DrivingSkill20SetAccelerationBonusEii>:
  4ca0e0:	eeb77b00 	fconstd	d7, #112
  4ca0e4:	ed9f6b0b 	vldr	d6, [pc, #44]	; 4ca118 <_ZN12DrivingSkill20SetAccelerationBonusEii+0x38>
  4ca0e8:	e0020291 	mul	r2, r1, r2
  4ca0ec:	ee052a10 	fmsr	s10, r2
  4ca0f0:	e59f3028 	ldr	r3, [pc, #40]	; 4ca120 <_ZN12DrivingSkill20SetAccelerationBonusEii+0x40>
  4ca0f4:	e79f3003 	ldr	r3, [pc, r3]
  4ca0f8:	e5933000 	ldr	r3, [r3]
  4ca0fc:	eeb85bc5 	fsitod	d5, s10
  4ca100:	ee057b06 	fmacd	d7, d5, d6
  4ca104:	eeb77bc7 	fcvtsd	s14, d7
  4ca108:	ee172a10 	fmrs	r2, s14
  4ca10c:	e5832614 	str	r2, [r3, #1556]
  4ca110:	e12fff1e 	bx	lr
  4ca114:	e320f000 	nop	{0}
  4ca118:	47ae147b 	.word	0x47ae147b
  4ca11c:	3f847ae1 	.word	0x3f847ae1
  4ca120:	009beaf8 	.word	0x009beaf8
