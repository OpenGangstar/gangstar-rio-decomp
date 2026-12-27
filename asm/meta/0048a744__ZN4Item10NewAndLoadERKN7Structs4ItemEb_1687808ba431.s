/* _ZN4Item10NewAndLoadERKN7Structs4ItemEb
 * Item::NewAndLoad(Structs::Item const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10285
 * Address: 0x0048a744  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10285
 * Status: analysis listing
 */

0048a744 <_ZN4Item10NewAndLoadERKN7Structs4ItemEb>:
  48a744:	e92d4070 	push	{r4, r5, r6, lr}
  48a748:	e1a05000 	mov	r5, r0
  48a74c:	e1a00001 	mov	r0, r1
  48a750:	ebffffb9 	bl	48a63c <_ZN4Item3NewEb>
  48a754:	e1a01005 	mov	r1, r5
  48a758:	e1a04000 	mov	r4, r0
  48a75c:	eb000193 	bl	48adb0 <_ZN4Item4LoadERKN7Structs4ItemE>
  48a760:	e1a00004 	mov	r0, r4
  48a764:	e5943000 	ldr	r3, [r4]
  48a768:	e1a0e00f 	mov	lr, pc
  48a76c:	e593f03c 	ldr	pc, [r3, #60]
  48a770:	e1a00004 	mov	r0, r4
  48a774:	e8bd8070 	pop	{r4, r5, r6, pc}
