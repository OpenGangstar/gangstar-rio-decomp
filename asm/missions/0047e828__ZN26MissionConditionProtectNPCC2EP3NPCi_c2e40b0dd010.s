/* _ZN26MissionConditionProtectNPCC2EP3NPCi
 * MissionConditionProtectNPC::MissionConditionProtectNPC(NPC*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34462
 * Address: 0x0047e828  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectNPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34462
 * Status: analysis listing
 */

0047e828 <_ZN26MissionConditionProtectNPCC2EP3NPCi>:
  47e828:	e59f3020 	ldr	r3, [pc, #32]	; 47e850 <_ZN26MissionConditionProtectNPCC2EP3NPCi+0x28>
  47e82c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  47e830:	e59f401c 	ldr	r4, [pc, #28]	; 47e854 <_ZN26MissionConditionProtectNPCC2EP3NPCi+0x2c>
  47e834:	e08f3003 	add	r3, pc, r3
  47e838:	e9800006 	stmib	r0, {r1, r2}
  47e83c:	e7934004 	ldr	r4, [r3, r4]
  47e840:	e2844008 	add	r4, r4, #8	; 0x8
  47e844:	e5804000 	str	r4, [r0]
  47e848:	e8bd0010 	pop	{r4}
  47e84c:	e12fff1e 	bx	lr
  47e850:	00a06c70 	.word	0x00a06c70
  47e854:	00002820 	.word	0x00002820
