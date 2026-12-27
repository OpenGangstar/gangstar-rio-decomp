/* _ZN26MissionConditionProtectNPCC1EP3NPCi
 * MissionConditionProtectNPC::MissionConditionProtectNPC(NPC*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29167
 * Address: 0x0047e858  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectNPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29167
 * Status: analysis listing
 */

0047e858 <_ZN26MissionConditionProtectNPCC1EP3NPCi>:
  47e858:	e59f3020 	ldr	r3, [pc, #32]	; 47e880 <_ZN26MissionConditionProtectNPCC1EP3NPCi+0x28>
  47e85c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  47e860:	e59f401c 	ldr	r4, [pc, #28]	; 47e884 <_ZN26MissionConditionProtectNPCC1EP3NPCi+0x2c>
  47e864:	e08f3003 	add	r3, pc, r3
  47e868:	e9800006 	stmib	r0, {r1, r2}
  47e86c:	e7934004 	ldr	r4, [r3, r4]
  47e870:	e2844008 	add	r4, r4, #8	; 0x8
  47e874:	e5804000 	str	r4, [r0]
  47e878:	e8bd0010 	pop	{r4}
  47e87c:	e12fff1e 	bx	lr
  47e880:	00a06c40 	.word	0x00a06c40
  47e884:	00002820 	.word	0x00002820
