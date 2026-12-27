/* _ZN11HealthSkill20ApplySkillParametersEv
 * HealthSkill::ApplySkillParameters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7130
 * Address: 0x004c9f90  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7130
 * Status: analysis listing
 */

004c9f90 <_ZN11HealthSkill20ApplySkillParametersEv>:
  4c9f90:	e92d4010 	push	{r4, lr}
  4c9f94:	e990000a 	ldmib	r0, {r1, r3}
  4c9f98:	e1a04000 	mov	r4, r0
  4c9f9c:	e5932000 	ldr	r2, [r3]
  4c9fa0:	eb000006 	bl	4c9fc0 <_ZN11HealthSkill22SetSprintDurationBonusEii>
  4c9fa4:	e5943008 	ldr	r3, [r4, #8]
  4c9fa8:	e1a00004 	mov	r0, r4
  4c9fac:	e5941004 	ldr	r1, [r4, #4]
  4c9fb0:	e5932004 	ldr	r2, [r3, #4]
  4c9fb4:	e8bd4010 	pop	{r4, lr}
  4c9fb8:	ea000012 	b	4ca008 <_ZN11HealthSkill14SetHealthBonusEii>
