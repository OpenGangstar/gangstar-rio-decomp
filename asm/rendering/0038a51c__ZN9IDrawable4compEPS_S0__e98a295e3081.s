/* _ZN9IDrawable4compEPS_S0_
 * IDrawable::comp(IDrawable*, IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8392
 * Address: 0x0038a51c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:IDrawable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8392
 * Status: analysis listing
 */

0038a51c <_ZN9IDrawable4compEPS_S0_>:
  38a51c:	e92d4070 	push	{r4, r5, r6, lr}
  38a520:	e5903000 	ldr	r3, [r0]
  38a524:	e1a04001 	mov	r4, r1
  38a528:	e1a0e00f 	mov	lr, pc
  38a52c:	e593f010 	ldr	pc, [r3, #16]
  38a530:	e5943000 	ldr	r3, [r4]
  38a534:	e1a05000 	mov	r5, r0
  38a538:	e1a00004 	mov	r0, r4
  38a53c:	e1a0e00f 	mov	lr, pc
  38a540:	e593f010 	ldr	pc, [r3, #16]
  38a544:	e1550000 	cmp	r5, r0
  38a548:	a3a00000 	movge	r0, #0	; 0x0
  38a54c:	b3a00001 	movlt	r0, #1	; 0x1
  38a550:	e8bd8070 	pop	{r4, r5, r6, pc}
