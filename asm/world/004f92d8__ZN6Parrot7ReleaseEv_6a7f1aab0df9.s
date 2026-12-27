/* _ZN6Parrot7ReleaseEv
 * Parrot::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26356
 * Address: 0x004f92d8  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26356
 * Status: analysis listing
 */

004f92d8 <_ZN6Parrot7ReleaseEv>:
  4f92d8:	e92d4010 	push	{r4, lr}
  4f92dc:	e1a04000 	mov	r4, r0
  4f92e0:	eb0001c3 	bl	4f99f4 <_ZN6Parrot14_cleanupSoundsEv>
  4f92e4:	e1a00004 	mov	r0, r4
  4f92e8:	e8bd4010 	pop	{r4, lr}
  4f92ec:	eafff52d 	b	4f67a8 <_ZN10GameObject7ReleaseEv>
