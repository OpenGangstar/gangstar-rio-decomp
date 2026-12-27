/* _ZN12AIController8Decision4pushEPK8Behavior
 * AIController::Decision::push(Behavior const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35079
 * Address: 0x0044e0a0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35079
 * Status: analysis listing
 */

0044e0a0 <_ZN12AIController8Decision4pushEPK8Behavior>:
  44e0a0:	e92d4010 	push	{r4, lr}
  44e0a4:	e5902058 	ldr	r2, [r0, #88]
  44e0a8:	e1a03000 	mov	r3, r0
  44e0ac:	e352000a 	cmp	r2, #10	; 0xa
  44e0b0:	c3a00000 	movgt	r0, #0	; 0x0
  44e0b4:	c8bd8010 	popgt	{r4, pc}
  44e0b8:	e0830182 	add	r0, r3, r2, lsl #3
  44e0bc:	e2822001 	add	r2, r2, #1	; 0x1
  44e0c0:	e5832058 	str	r2, [r3, #88]
  44e0c4:	eb000961 	bl	450650 <_ZN13BehaviorState5resetEPK8Behavior>
  44e0c8:	e3a00001 	mov	r0, #1	; 0x1
  44e0cc:	e8bd8010 	pop	{r4, pc}
