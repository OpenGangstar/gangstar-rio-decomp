/* _ZN26MissionConditionProtectCar8evaluateEi
 * MissionConditionProtectCar::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1939
 * Address: 0x0047e7e8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1939
 * Status: analysis listing
 */

0047e7e8 <_ZN26MissionConditionProtectCar8evaluateEi>:
  47e7e8:	e92d4010 	push	{r4, lr}
  47e7ec:	e5903004 	ldr	r3, [r0, #4]
  47e7f0:	e1a04000 	mov	r4, r0
  47e7f4:	e1a00003 	mov	r0, r3
  47e7f8:	e5933000 	ldr	r3, [r3]
  47e7fc:	e1a0e00f 	mov	lr, pc
  47e800:	e593f098 	ldr	pc, [r3, #152]
  47e804:	e3500000 	cmp	r0, #0	; 0x0
  47e808:	03a00001 	moveq	r0, #1	; 0x1
  47e80c:	15943004 	ldrne	r3, [r4, #4]
  47e810:	15d3056d 	ldrbne	r0, [r3, #1389]
  47e814:	12200001 	eorne	r0, r0, #1	; 0x1
  47e818:	e8bd8010 	pop	{r4, pc}
