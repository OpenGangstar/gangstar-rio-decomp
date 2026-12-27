/* _ZN4Item7ReleaseEv
 * Item::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13131
 * Address: 0x0048ad3c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13131
 * Status: analysis listing
 */

0048ad3c <_ZN4Item7ReleaseEv>:
  48ad3c:	e92d4010 	push	{r4, lr}
  48ad40:	e5903000 	ldr	r3, [r0]
  48ad44:	e1a04000 	mov	r4, r0
  48ad48:	e1a0e00f 	mov	lr, pc
  48ad4c:	e593f008 	ldr	pc, [r3, #8]
  48ad50:	e1a00004 	mov	r0, r4
  48ad54:	e8bd4010 	pop	{r4, lr}
  48ad58:	eafcff6a 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
