/* _ZNK13StringManager12isPackLoadedEj
 * StringManager::isPackLoaded(unsigned int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35493
 * Address: 0x005224cc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35493
 * Status: analysis listing
 */

005224cc <_ZNK13StringManager12isPackLoadedEj>:
  5224cc:	e590001c 	ldr	r0, [r0, #28]
  5224d0:	e1500001 	cmp	r0, r1
  5224d4:	13a00000 	movne	r0, #0	; 0x0
  5224d8:	03a00001 	moveq	r0, #1	; 0x1
  5224dc:	e12fff1e 	bx	lr
