/* _Z10GetMemStatR7MemStat
 * GetMemStat(MemStat&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17780
 * Address: 0x0038c250  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetMemStat
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17780
 * Status: analysis listing
 */

0038c250 <_Z10GetMemStatR7MemStat>:
  38c250:	e92d4010 	push	{r4, lr}
  38c254:	e1a04000 	mov	r4, r0
  38c258:	ebffffd3 	bl	38c1ac <_Z9GetMemMgrv>
  38c25c:	e590301c 	ldr	r3, [r0, #28]
  38c260:	e5843004 	str	r3, [r4, #4]
  38c264:	e590300c 	ldr	r3, [r0, #12]
  38c268:	e5843000 	str	r3, [r4]
  38c26c:	e8bd8010 	pop	{r4, pc}
