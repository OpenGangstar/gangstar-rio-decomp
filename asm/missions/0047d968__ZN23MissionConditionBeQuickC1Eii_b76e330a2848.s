/* _ZN23MissionConditionBeQuickC1Eii
 * MissionConditionBeQuick::MissionConditionBeQuick(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18932
 * Address: 0x0047d968  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionBeQuick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18932
 * Status: analysis listing
 */

0047d968 <_ZN23MissionConditionBeQuickC1Eii>:
  47d968:	e59f3020 	ldr	r3, [pc, #32]	; 47d990 <_ZN23MissionConditionBeQuickC1Eii+0x28>
  47d96c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  47d970:	e59f401c 	ldr	r4, [pc, #28]	; 47d994 <_ZN23MissionConditionBeQuickC1Eii+0x2c>
  47d974:	e08f3003 	add	r3, pc, r3
  47d978:	e9800006 	stmib	r0, {r1, r2}
  47d97c:	e7934004 	ldr	r4, [r3, r4]
  47d980:	e2844008 	add	r4, r4, #8	; 0x8
  47d984:	e5804000 	str	r4, [r0]
  47d988:	e8bd0010 	pop	{r4}
  47d98c:	e12fff1e 	bx	lr
  47d990:	00a07b30 	.word	0x00a07b30
  47d994:	000024c4 	.word	0x000024c4
