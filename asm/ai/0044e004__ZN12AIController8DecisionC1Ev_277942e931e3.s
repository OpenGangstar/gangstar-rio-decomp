/* _ZN12AIController8DecisionC1Ev
 * AIController::Decision::Decision()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9465
 * Address: 0x0044e004  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9465
 * Status: analysis listing
 */

0044e004 <_ZN12AIController8DecisionC1Ev>:
  44e004:	e92d4070 	push	{r4, r5, r6, lr}
  44e008:	e1a05000 	mov	r5, r0
  44e00c:	e3a04000 	mov	r4, #0	; 0x0
  44e010:	e0850004 	add	r0, r5, r4
  44e014:	e2844008 	add	r4, r4, #8	; 0x8
  44e018:	eb000986 	bl	450638 <_ZN13BehaviorStateC1Ev>
  44e01c:	e3540058 	cmp	r4, #88	; 0x58
  44e020:	1afffffa 	bne	44e010 <_ZN12AIController8DecisionC1Ev+0xc>
  44e024:	e3a03000 	mov	r3, #0	; 0x0
  44e028:	e1a00005 	mov	r0, r5
  44e02c:	e5853058 	str	r3, [r5, #88]
  44e030:	e8bd8070 	pop	{r4, r5, r6, pc}
