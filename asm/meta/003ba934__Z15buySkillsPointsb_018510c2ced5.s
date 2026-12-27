/* _Z15buySkillsPointsb
 * buySkillsPoints(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33127
 * Address: 0x003ba934  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:buySkillsPoints
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33127
 * Status: analysis listing
 */

003ba934 <_Z15buySkillsPointsb>:
  3ba934:	e59f3010 	ldr	r3, [pc, #16]	; 3ba94c <_Z15buySkillsPointsb+0x18>
  3ba938:	e3a01005 	mov	r1, #5	; 0x5
  3ba93c:	e79f3003 	ldr	r3, [pc, r3]
  3ba940:	e5930000 	ldr	r0, [r3]
  3ba944:	e2800eb1 	add	r0, r0, #2832	; 0xb10
  3ba948:	ea043d7d 	b	4c9f44 <_ZN6Skills13AddSkillPointEi>
  3ba94c:	00ace2b0 	.word	0x00ace2b0
