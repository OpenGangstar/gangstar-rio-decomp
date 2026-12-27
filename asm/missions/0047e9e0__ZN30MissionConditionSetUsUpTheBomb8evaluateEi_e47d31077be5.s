/* _ZN30MissionConditionSetUsUpTheBomb8evaluateEi
 * MissionConditionSetUsUpTheBomb::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20869
 * Address: 0x0047e9e0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20869
 * Status: analysis listing
 */

0047e9e0 <_ZN30MissionConditionSetUsUpTheBomb8evaluateEi>:
  47e9e0:	e92d4070 	push	{r4, r5, r6, lr}
  47e9e4:	e1a05000 	mov	r5, r0
  47e9e8:	ebfffc25 	bl	47da84 <_ZN23MissionConditionBeQuick8evaluateEi>
  47e9ec:	e2504000 	subs	r4, r0, #0	; 0x0
  47e9f0:	13a00001 	movne	r0, #1	; 0x1
  47e9f4:	18bd8070 	popne	{r4, r5, r6, pc}
  47e9f8:	e595300c 	ldr	r3, [r5, #12]
  47e9fc:	e3a01001 	mov	r1, #1	; 0x1
  47ea00:	e1a02001 	mov	r2, r1
  47ea04:	e1a00003 	mov	r0, r3
  47ea08:	e5933000 	ldr	r3, [r3]
  47ea0c:	e1a0e00f 	mov	lr, pc
  47ea10:	e593f190 	ldr	pc, [r3, #400]
  47ea14:	e1a00004 	mov	r0, r4
  47ea18:	e8bd8070 	pop	{r4, r5, r6, pc}
