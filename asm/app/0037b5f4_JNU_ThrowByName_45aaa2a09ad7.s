/* JNU_ThrowByName
 * JNU_ThrowByName
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22654
 * Address: 0x0037b5f4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android platform glue
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22654
 * Status: analysis listing
 */

0037b5f4 <JNU_ThrowByName>:
  37b5f4:	e92d4070 	push	{r4, r5, r6, lr}
  37b5f8:	e5903000 	ldr	r3, [r0]
  37b5fc:	e1a04000 	mov	r4, r0
  37b600:	e1a06002 	mov	r6, r2
  37b604:	e1a0e00f 	mov	lr, pc
  37b608:	e593f018 	ldr	pc, [r3, #24]
  37b60c:	e2505000 	subs	r5, r0, #0	; 0x0
  37b610:	0a000005 	beq	37b62c <JNU_ThrowByName+0x38>
  37b614:	e1a02006 	mov	r2, r6
  37b618:	e5943000 	ldr	r3, [r4]
  37b61c:	e1a00004 	mov	r0, r4
  37b620:	e1a01005 	mov	r1, r5
  37b624:	e1a0e00f 	mov	lr, pc
  37b628:	e593f038 	ldr	pc, [r3, #56]
  37b62c:	e1a00004 	mov	r0, r4
  37b630:	e1a01005 	mov	r1, r5
  37b634:	e5943000 	ldr	r3, [r4]
  37b638:	e1a0e00f 	mov	lr, pc
  37b63c:	e593f05c 	ldr	pc, [r3, #92]
  37b640:	e8bd8070 	pop	{r4, r5, r6, pc}
