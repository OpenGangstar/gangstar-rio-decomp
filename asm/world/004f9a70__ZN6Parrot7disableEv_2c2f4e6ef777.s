/* _ZN6Parrot7disableEv
 * Parrot::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10279
 * Address: 0x004f9a70  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10279
 * Status: analysis listing
 */

004f9a70 <_ZN6Parrot7disableEv>:
  4f9a70:	e92d4010 	push	{r4, lr}
  4f9a74:	e1a04000 	mov	r4, r0
  4f9a78:	ebffffdd 	bl	4f99f4 <_ZN6Parrot14_cleanupSoundsEv>
  4f9a7c:	e1a00004 	mov	r0, r4
  4f9a80:	e8bd4010 	pop	{r4, lr}
  4f9a84:	eafff4d6 	b	4f6de4 <_ZN10GameObject7disableEv>
