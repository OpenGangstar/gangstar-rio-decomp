/* _ZN30MissionConditionSetUsUpTheBombD1Ev
 * MissionConditionSetUsUpTheBomb::~MissionConditionSetUsUpTheBomb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16180
 * Address: 0x0047e990  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16180
 * Status: analysis listing
 */

0047e990 <_ZN30MissionConditionSetUsUpTheBombD1Ev>:
  47e990:	e59f3024 	ldr	r3, [pc, #36]	; 47e9bc <_ZN30MissionConditionSetUsUpTheBombD1Ev+0x2c>
  47e994:	e59f2024 	ldr	r2, [pc, #36]	; 47e9c0 <_ZN30MissionConditionSetUsUpTheBombD1Ev+0x30>
  47e998:	e08f3003 	add	r3, pc, r3
  47e99c:	e92d4010 	push	{r4, lr}
  47e9a0:	e7932002 	ldr	r2, [r3, r2]
  47e9a4:	e1a04000 	mov	r4, r0
  47e9a8:	e2822008 	add	r2, r2, #8	; 0x8
  47e9ac:	e5802000 	str	r2, [r0]
  47e9b0:	ebfffbf8 	bl	47d998 <_ZN23MissionConditionBeQuickD2Ev>
  47e9b4:	e1a00004 	mov	r0, r4
  47e9b8:	e8bd8010 	pop	{r4, pc}
  47e9bc:	00a06b0c 	.word	0x00a06b0c
  47e9c0:	00002520 	.word	0x00002520
