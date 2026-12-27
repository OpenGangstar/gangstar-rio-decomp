/* _ZN12DrivingSkill20ApplySkillParametersEv
 * DrivingSkill::ApplySkillParameters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3262
 * Address: 0x004ca0d0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3262
 * Status: analysis listing
 */

004ca0d0 <_ZN12DrivingSkill20ApplySkillParametersEv>:
  4ca0d0:	e990000a 	ldmib	r0, {r1, r3}
  4ca0d4:	e5932000 	ldr	r2, [r3]
  4ca0d8:	ea000000 	b	4ca0e0 <_ZN12DrivingSkill20SetAccelerationBonusEii>
