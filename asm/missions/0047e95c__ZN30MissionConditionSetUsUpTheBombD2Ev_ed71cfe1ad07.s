/* _ZN30MissionConditionSetUsUpTheBombD2Ev
 * MissionConditionSetUsUpTheBomb::~MissionConditionSetUsUpTheBomb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14148
 * Address: 0x0047e95c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14148
 * Status: analysis listing
 */

0047e95c <_ZN30MissionConditionSetUsUpTheBombD2Ev>:
  47e95c:	e59f3024 	ldr	r3, [pc, #36]	; 47e988 <_ZN30MissionConditionSetUsUpTheBombD2Ev+0x2c>
  47e960:	e59f2024 	ldr	r2, [pc, #36]	; 47e98c <_ZN30MissionConditionSetUsUpTheBombD2Ev+0x30>
  47e964:	e08f3003 	add	r3, pc, r3
  47e968:	e92d4010 	push	{r4, lr}
  47e96c:	e7932002 	ldr	r2, [r3, r2]
  47e970:	e1a04000 	mov	r4, r0
  47e974:	e2822008 	add	r2, r2, #8	; 0x8
  47e978:	e5802000 	str	r2, [r0]
  47e97c:	ebfffc05 	bl	47d998 <_ZN23MissionConditionBeQuickD2Ev>
  47e980:	e1a00004 	mov	r0, r4
  47e984:	e8bd8010 	pop	{r4, pc}
  47e988:	00a06b40 	.word	0x00a06b40
  47e98c:	00002520 	.word	0x00002520
