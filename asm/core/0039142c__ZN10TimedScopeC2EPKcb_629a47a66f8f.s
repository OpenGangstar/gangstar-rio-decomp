/* _ZN10TimedScopeC2EPKcb
 * TimedScope::TimedScope(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32469
 * Address: 0x0039142c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedScope
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32469
 * Status: analysis listing
 */

0039142c <_ZN10TimedScopeC2EPKcb>:
  39142c:	e92d4010 	push	{r4, lr}
  391430:	e5801000 	str	r1, [r0]
  391434:	e5c02004 	strb	r2, [r0, #4]
  391438:	e1a04000 	mov	r4, r0
  39143c:	eb000059 	bl	3915a8 <_Z9GetDevicev>
  391440:	e590301c 	ldr	r3, [r0, #28]
  391444:	e1a00003 	mov	r0, r3
  391448:	e5933000 	ldr	r3, [r3]
  39144c:	e1a0e00f 	mov	lr, pc
  391450:	e593f00c 	ldr	pc, [r3, #12]
  391454:	e5840008 	str	r0, [r4, #8]
  391458:	e1a00004 	mov	r0, r4
  39145c:	e8bd8010 	pop	{r4, pc}
