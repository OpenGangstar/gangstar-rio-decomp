/* _ZN10TimedScopeC1EPKcb
 * TimedScope::TimedScope(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12553
 * Address: 0x00391460  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12553
 * Status: analysis listing
 */

00391460 <_ZN10TimedScopeC1EPKcb>:
  391460:	e92d4010 	push	{r4, lr}
  391464:	e5801000 	str	r1, [r0]
  391468:	e5c02004 	strb	r2, [r0, #4]
  39146c:	e1a04000 	mov	r4, r0
  391470:	eb00004c 	bl	3915a8 <_Z9GetDevicev>
  391474:	e590301c 	ldr	r3, [r0, #28]
  391478:	e1a00003 	mov	r0, r3
  39147c:	e5933000 	ldr	r3, [r3]
  391480:	e1a0e00f 	mov	lr, pc
  391484:	e593f00c 	ldr	pc, [r3, #12]
  391488:	e5840008 	str	r0, [r4, #8]
  39148c:	e1a00004 	mov	r0, r4
  391490:	e8bd8010 	pop	{r4, pc}
