/* _ZN26MissionConditionProtectNPC8evaluateEi
 * MissionConditionProtectNPC::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36335
 * Address: 0x0047e8ac  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectNPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36335
 * Status: analysis listing
 */

0047e8ac <_ZN26MissionConditionProtectNPC8evaluateEi>:
  47e8ac:	e92d4010 	push	{r4, lr}
  47e8b0:	e5903004 	ldr	r3, [r0, #4]
  47e8b4:	e1a00003 	mov	r0, r3
  47e8b8:	e5933000 	ldr	r3, [r3]
  47e8bc:	e1a0e00f 	mov	lr, pc
  47e8c0:	e593f098 	ldr	pc, [r3, #152]
  47e8c4:	e2200001 	eor	r0, r0, #1	; 0x1
  47e8c8:	e6ef0070 	uxtb	r0, r0
  47e8cc:	e8bd8010 	pop	{r4, pc}
