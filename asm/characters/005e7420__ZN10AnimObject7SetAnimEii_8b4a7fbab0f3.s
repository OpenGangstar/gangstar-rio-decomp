/* _ZN10AnimObject7SetAnimEii
 * AnimObject::SetAnim(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35221
 * Address: 0x005e7420  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35221
 * Status: analysis listing
 */

005e7420 <_ZN10AnimObject7SetAnimEii>:
  5e7420:	e92d4070 	push	{r4, r5, r6, lr}
  5e7424:	e1a04000 	mov	r4, r0
  5e7428:	e1a05002 	mov	r5, r2
  5e742c:	ebffffec 	bl	5e73e4 <_ZN10AnimObject7SetAnimEi>
  5e7430:	e5845018 	str	r5, [r4, #24]
  5e7434:	e8bd8070 	pop	{r4, r5, r6, pc}
