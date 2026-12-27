/* _ZN6Parrot9OnDespawnEv
 * Parrot::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8989
 * Address: 0x004f9a88  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8989
 * Status: analysis listing
 */

004f9a88 <_ZN6Parrot9OnDespawnEv>:
  4f9a88:	e92d4010 	push	{r4, lr}
  4f9a8c:	e1a04000 	mov	r4, r0
  4f9a90:	ebffffd7 	bl	4f99f4 <_ZN6Parrot14_cleanupSoundsEv>
  4f9a94:	e1a00004 	mov	r0, r4
  4f9a98:	e8bd4010 	pop	{r4, lr}
  4f9a9c:	eafff609 	b	4f72c8 <_ZN10GameObject9OnDespawnEv>
