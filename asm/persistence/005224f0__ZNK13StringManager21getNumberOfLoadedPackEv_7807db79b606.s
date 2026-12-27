/* _ZNK13StringManager21getNumberOfLoadedPackEv
 * StringManager::getNumberOfLoadedPack() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4393
 * Address: 0x005224f0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4393
 * Status: analysis listing
 */

005224f0 <_ZNK13StringManager21getNumberOfLoadedPackEv>:
  5224f0:	e92d4070 	push	{r4, r5, r6, lr}
  5224f4:	e3a04000 	mov	r4, #0	; 0x0
  5224f8:	e1a06000 	mov	r6, r0
  5224fc:	e1a05004 	mov	r5, r4
  522500:	e1a01004 	mov	r1, r4
  522504:	e1a00006 	mov	r0, r6
  522508:	ebffffef 	bl	5224cc <_ZNK13StringManager12isPackLoadedEj>
  52250c:	e2844001 	add	r4, r4, #1	; 0x1
  522510:	e354000a 	cmp	r4, #10	; 0xa
  522514:	e0855000 	add	r5, r5, r0
  522518:	1afffff8 	bne	522500 <_ZNK13StringManager21getNumberOfLoadedPackEv+0x10>
  52251c:	e1a00005 	mov	r0, r5
  522520:	e8bd8070 	pop	{r4, r5, r6, pc}
