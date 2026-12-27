/* _ZN6Skills6decodeEv
 * Skills::decode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34971
 * Address: 0x004c8bb4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34971
 * Status: analysis listing
 */

004c8bb4 <_ZN6Skills6decodeEv>:
  4c8bb4:	e92d4010 	push	{r4, lr}
  4c8bb8:	e1a04000 	mov	r4, r0
  4c8bbc:	e5900028 	ldr	r0, [r0, #40]
  4c8bc0:	e5941024 	ldr	r1, [r4, #36]
  4c8bc4:	ebfae259 	bl	381530 <__aeabi_idiv>
  4c8bc8:	e1d432b0 	ldrh	r3, [r4, #32]
  4c8bcc:	e1530000 	cmp	r3, r0
  4c8bd0:	11c402b0 	strhne	r0, [r4, #32]
  4c8bd4:	e8bd8010 	pop	{r4, pc}
