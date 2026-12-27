/* _ZN11HealthSkill22SetSprintDurationBonusEii
 * HealthSkill::SetSprintDurationBonus(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17709
 * Address: 0x004c9fc0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17709
 * Status: analysis listing
 */

004c9fc0 <_ZN11HealthSkill22SetSprintDurationBonusEii>:
  4c9fc0:	eeb77b00 	fconstd	d7, #112
  4c9fc4:	ed9f6b0b 	vldr	d6, [pc, #44]	; 4c9ff8 <_ZN11HealthSkill22SetSprintDurationBonusEii+0x38>
  4c9fc8:	e0020291 	mul	r2, r1, r2
  4c9fcc:	ee052a10 	fmsr	s10, r2
  4c9fd0:	e59f3028 	ldr	r3, [pc, #40]	; 4ca000 <_ZN11HealthSkill22SetSprintDurationBonusEii+0x40>
  4c9fd4:	e79f3003 	ldr	r3, [pc, r3]
  4c9fd8:	e5933000 	ldr	r3, [r3]
  4c9fdc:	eeb85bc5 	fsitod	d5, s10
  4c9fe0:	ee057b06 	fmacd	d7, d5, d6
  4c9fe4:	eeb77bc7 	fcvtsd	s14, d7
  4c9fe8:	ee172a10 	fmrs	r2, s14
  4c9fec:	e58325e4 	str	r2, [r3, #1508]
  4c9ff0:	e12fff1e 	bx	lr
  4c9ff4:	e320f000 	nop	{0}
  4c9ff8:	47ae147b 	.word	0x47ae147b
  4c9ffc:	3f847ae1 	.word	0x3f847ae1
  4ca000:	009bec18 	.word	0x009bec18
