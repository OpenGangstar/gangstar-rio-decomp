/* _ZN12AIController8DecisionC2Ev
 * AIController::Decision::Decision()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2453
 * Address: 0x0044dfd4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2453
 * Status: analysis listing
 */

0044dfd4 <_ZN12AIController8DecisionC2Ev>:
  44dfd4:	e92d4070 	push	{r4, r5, r6, lr}
  44dfd8:	e1a05000 	mov	r5, r0
  44dfdc:	e3a04000 	mov	r4, #0	; 0x0
  44dfe0:	e0850004 	add	r0, r5, r4
  44dfe4:	e2844008 	add	r4, r4, #8	; 0x8
  44dfe8:	eb000992 	bl	450638 <_ZN13BehaviorStateC1Ev>
  44dfec:	e3540058 	cmp	r4, #88	; 0x58
  44dff0:	1afffffa 	bne	44dfe0 <_ZN12AIController8DecisionC2Ev+0xc>
  44dff4:	e3a03000 	mov	r3, #0	; 0x0
  44dff8:	e1a00005 	mov	r0, r5
  44dffc:	e5853058 	str	r3, [r5, #88]
  44e000:	e8bd8070 	pop	{r4, r5, r6, pc}
