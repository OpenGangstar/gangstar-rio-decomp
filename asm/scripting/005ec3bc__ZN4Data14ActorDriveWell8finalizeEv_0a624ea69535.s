/* _ZN4Data14ActorDriveWell8finalizeEv
 * Data::ActorDriveWell::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27969
 * Address: 0x005ec3bc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27969
 * Status: analysis listing
 */

005ec3bc <_ZN4Data14ActorDriveWell8finalizeEv>:
  5ec3bc:	e92d4010 	push	{r4, lr}
  5ec3c0:	e1a04000 	mov	r4, r0
  5ec3c4:	e590000c 	ldr	r0, [r0, #12]
  5ec3c8:	e3500000 	cmp	r0, #0	; 0x0
  5ec3cc:	08bd8010 	popeq	{r4, pc}
  5ec3d0:	ebf680a5 	bl	38c66c <_ZdaPv>
  5ec3d4:	e3a03000 	mov	r3, #0	; 0x0
  5ec3d8:	e5843008 	str	r3, [r4, #8]
  5ec3dc:	e584300c 	str	r3, [r4, #12]
  5ec3e0:	e8bd8010 	pop	{r4, pc}
