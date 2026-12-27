/* _ZN4Data19ObjectSpawnFromList8finalizeEv
 * Data::ObjectSpawnFromList::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7976
 * Address: 0x005ec6f0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSpawnFromList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7976
 * Status: analysis listing
 */

005ec6f0 <_ZN4Data19ObjectSpawnFromList8finalizeEv>:
  5ec6f0:	e92d4010 	push	{r4, lr}
  5ec6f4:	e1a04000 	mov	r4, r0
  5ec6f8:	e5900010 	ldr	r0, [r0, #16]
  5ec6fc:	e3500000 	cmp	r0, #0	; 0x0
  5ec700:	08bd8010 	popeq	{r4, pc}
  5ec704:	ebf67fd8 	bl	38c66c <_ZdaPv>
  5ec708:	e3a03000 	mov	r3, #0	; 0x0
  5ec70c:	e584300c 	str	r3, [r4, #12]
  5ec710:	e5843010 	str	r3, [r4, #16]
  5ec714:	e8bd8010 	pop	{r4, pc}
