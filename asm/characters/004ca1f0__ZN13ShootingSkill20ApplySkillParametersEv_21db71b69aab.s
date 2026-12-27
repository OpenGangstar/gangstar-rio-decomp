/* _ZN13ShootingSkill20ApplySkillParametersEv
 * ShootingSkill::ApplySkillParameters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25366
 * Address: 0x004ca1f0  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:ShootingSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25366
 * Status: analysis listing
 */

004ca1f0 <_ZN13ShootingSkill20ApplySkillParametersEv>:
  4ca1f0:	e92d4010 	push	{r4, lr}
  4ca1f4:	e990000a 	ldmib	r0, {r1, r3}
  4ca1f8:	e1a04000 	mov	r4, r0
  4ca1fc:	e5932004 	ldr	r2, [r3, #4]
  4ca200:	eb000006 	bl	4ca220 <_ZN13ShootingSkill14SetBonusDamageEii>
  4ca204:	e5943008 	ldr	r3, [r4, #8]
  4ca208:	e1a00004 	mov	r0, r4
  4ca20c:	e5941004 	ldr	r1, [r4, #4]
  4ca210:	e5932000 	ldr	r2, [r3]
  4ca214:	e8bd4010 	pop	{r4, lr}
  4ca218:	ea000016 	b	4ca278 <_ZN13ShootingSkill16SetAccuracyBonusEii>
