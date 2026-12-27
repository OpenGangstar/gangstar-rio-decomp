/* _Z12grabAllInOnePKcb
 * grabAllInOne(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35766
 * Address: 0x005631ec  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:grabAllInOne
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35766
 * Status: analysis listing
 */

005631ec <_Z12grabAllInOnePKcb>:
  5631ec:	e92d4010 	push	{r4, lr}
  5631f0:	e3a03000 	mov	r3, #0	; 0x0
  5631f4:	e1a04000 	mov	r4, r0
  5631f8:	ebfffd98 	bl	562860 <_Z12grabAllInOnePKcbb>
  5631fc:	e1a00004 	mov	r0, r4
  563200:	e8bd8010 	pop	{r4, pc}
