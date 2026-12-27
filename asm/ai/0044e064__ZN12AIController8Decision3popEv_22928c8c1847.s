/* _ZN12AIController8Decision3popEv
 * AIController::Decision::pop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13677
 * Address: 0x0044e064  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13677
 * Status: analysis listing
 */

0044e064 <_ZN12AIController8Decision3popEv>:
  44e064:	e92d4010 	push	{r4, lr}
  44e068:	e1a04000 	mov	r4, r0
  44e06c:	e5900058 	ldr	r0, [r0, #88]
  44e070:	e3500000 	cmp	r0, #0	; 0x0
  44e074:	d3a00000 	movle	r0, #0	; 0x0
  44e078:	d8bd8010 	pople	{r4, pc}
  44e07c:	e2400001 	sub	r0, r0, #1	; 0x1
  44e080:	e3a01000 	mov	r1, #0	; 0x0
  44e084:	e0840180 	add	r0, r4, r0, lsl #3
  44e088:	eb000970 	bl	450650 <_ZN13BehaviorState5resetEPK8Behavior>
  44e08c:	e5943058 	ldr	r3, [r4, #88]
  44e090:	e3a00001 	mov	r0, #1	; 0x1
  44e094:	e2433001 	sub	r3, r3, #1	; 0x1
  44e098:	e5843058 	str	r3, [r4, #88]
  44e09c:	e8bd8010 	pop	{r4, pc}
