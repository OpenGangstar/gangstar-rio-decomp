/* _ZN13StrengthSkill25SetNaturalArmorAbsorptionEii
 * StrengthSkill::SetNaturalArmorAbsorption(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30818
 * Address: 0x004ca1b0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:StrengthSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30818
 * Status: analysis listing
 */

004ca1b0 <_ZN13StrengthSkill25SetNaturalArmorAbsorptionEii>:
  4ca1b0:	e0020291 	mul	r2, r1, r2
  4ca1b4:	ee062a10 	fmsr	s12, r2
  4ca1b8:	eeb86bc6 	fsitod	d6, s12
  4ca1bc:	ed9f7b07 	vldr	d7, [pc, #28]	; 4ca1e0 <_ZN13StrengthSkill25SetNaturalArmorAbsorptionEii+0x30>
  4ca1c0:	e59f3020 	ldr	r3, [pc, #32]	; 4ca1e8 <_ZN13StrengthSkill25SetNaturalArmorAbsorptionEii+0x38>
  4ca1c4:	e79f3003 	ldr	r3, [pc, r3]
  4ca1c8:	e5933000 	ldr	r3, [r3]
  4ca1cc:	ee267b07 	fmuld	d7, d6, d7
  4ca1d0:	eef77bc7 	fcvtsd	s15, d7
  4ca1d4:	ee172a90 	fmrs	r2, s15
  4ca1d8:	e5832604 	str	r2, [r3, #1540]
  4ca1dc:	e12fff1e 	bx	lr
  4ca1e0:	47ae147b 	.word	0x47ae147b
  4ca1e4:	3f847ae1 	.word	0x3f847ae1
  4ca1e8:	009bea28 	.word	0x009bea28
