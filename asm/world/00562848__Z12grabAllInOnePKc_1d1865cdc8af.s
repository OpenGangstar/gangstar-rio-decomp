/* _Z12grabAllInOnePKc
 * grabAllInOne(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20721
 * Address: 0x00562848  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:grabAllInOne
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20721
 * Status: analysis listing
 */

00562848 <_Z12grabAllInOnePKc>:
  562848:	e92d4010 	push	{r4, lr}
  56284c:	e3a02001 	mov	r2, #1	; 0x1
  562850:	e1a04000 	mov	r4, r0
  562854:	eb000264 	bl	5631ec <_Z12grabAllInOnePKcb>
  562858:	e1a00004 	mov	r0, r4
  56285c:	e8bd8010 	pop	{r4, pc}
