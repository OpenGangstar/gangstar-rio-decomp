/* _ZN13StrengthSkill20ApplySkillParametersEv
 * StrengthSkill::ApplySkillParameters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18842
 * Address: 0x004ca128  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:StrengthSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18842
 * Status: analysis listing
 */

004ca128 <_ZN13StrengthSkill20ApplySkillParametersEv>:
  4ca128:	e92d4010 	push	{r4, lr}
  4ca12c:	e990000a 	ldmib	r0, {r1, r3}
  4ca130:	e1a04000 	mov	r4, r0
  4ca134:	e5932000 	ldr	r2, [r3]
  4ca138:	eb000006 	bl	4ca158 <_ZN13StrengthSkill19SetBonusMeleeDamageEii>
  4ca13c:	e5943008 	ldr	r3, [r4, #8]
  4ca140:	e1a00004 	mov	r0, r4
  4ca144:	e5941004 	ldr	r1, [r4, #4]
  4ca148:	e5932004 	ldr	r2, [r3, #4]
  4ca14c:	e8bd4010 	pop	{r4, lr}
  4ca150:	ea000016 	b	4ca1b0 <_ZN13StrengthSkill25SetNaturalArmorAbsorptionEii>
