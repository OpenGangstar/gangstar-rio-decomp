/* _ZN4Data13ActorDriveBad8finalizeEv
 * Data::ActorDriveBad::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14034
 * Address: 0x005ec304  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveBad
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14034
 * Status: analysis listing
 */

005ec304 <_ZN4Data13ActorDriveBad8finalizeEv>:
  5ec304:	e92d4010 	push	{r4, lr}
  5ec308:	e1a04000 	mov	r4, r0
  5ec30c:	e590000c 	ldr	r0, [r0, #12]
  5ec310:	e3500000 	cmp	r0, #0	; 0x0
  5ec314:	08bd8010 	popeq	{r4, pc}
  5ec318:	ebf680d3 	bl	38c66c <_ZdaPv>
  5ec31c:	e3a03000 	mov	r3, #0	; 0x0
  5ec320:	e5843008 	str	r3, [r4, #8]
  5ec324:	e584300c 	str	r3, [r4, #12]
  5ec328:	e8bd8010 	pop	{r4, pc}
