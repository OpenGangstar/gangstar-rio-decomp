/* _ZN6Parrot5cleanEv
 * Parrot::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21162
 * Address: 0x004f9888  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21162
 * Status: analysis listing
 */

004f9888 <_ZN6Parrot5cleanEv>:
  4f9888:	e92d4010 	push	{r4, lr}
  4f988c:	e1a04000 	mov	r4, r0
  4f9890:	eb000057 	bl	4f99f4 <_ZN6Parrot14_cleanupSoundsEv>
  4f9894:	e1a00004 	mov	r0, r4
  4f9898:	e8bd4010 	pop	{r4, lr}
  4f989c:	eafff703 	b	4f74b0 <_ZN10GameObject5cleanEv>
