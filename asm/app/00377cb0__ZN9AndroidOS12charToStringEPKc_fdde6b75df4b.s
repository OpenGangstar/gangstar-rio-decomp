/* _ZN9AndroidOS12charToStringEPKc
 * AndroidOS::charToString(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18323
 * Address: 0x00377cb0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidOS
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18323
 * Status: analysis listing
 */

00377cb0 <_ZN9AndroidOS12charToStringEPKc>:
  377cb0:	e92d4010 	push	{r4, lr}
  377cb4:	e1a04000 	mov	r4, r0
  377cb8:	ebfffe37 	bl	37759c <AndroidOS_GetEnv>
  377cbc:	e1a01004 	mov	r1, r4
  377cc0:	e5903000 	ldr	r3, [r0]
  377cc4:	e1a0e00f 	mov	lr, pc
  377cc8:	e593f29c 	ldr	pc, [r3, #668]
  377ccc:	e8bd8010 	pop	{r4, pc}
