/* _ZN4Data16ScriptPlayRandom8finalizeEv
 * Data::ScriptPlayRandom::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1632
 * Address: 0x005ec818  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptPlayRandom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1632
 * Status: analysis listing
 */

005ec818 <_ZN4Data16ScriptPlayRandom8finalizeEv>:
  5ec818:	e92d4010 	push	{r4, lr}
  5ec81c:	e1a04000 	mov	r4, r0
  5ec820:	e590000c 	ldr	r0, [r0, #12]
  5ec824:	e3500000 	cmp	r0, #0	; 0x0
  5ec828:	08bd8010 	popeq	{r4, pc}
  5ec82c:	ebf67f8e 	bl	38c66c <_ZdaPv>
  5ec830:	e3a03000 	mov	r3, #0	; 0x0
  5ec834:	e5843008 	str	r3, [r4, #8]
  5ec838:	e584300c 	str	r3, [r4, #12]
  5ec83c:	e8bd8010 	pop	{r4, pc}
