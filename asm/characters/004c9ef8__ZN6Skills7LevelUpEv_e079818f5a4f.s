/* _ZN6Skills7LevelUpEv
 * Skills::LevelUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11642
 * Address: 0x004c9ef8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11642
 * Status: analysis listing
 */

004c9ef8 <_ZN6Skills7LevelUpEv>:
  4c9ef8:	e92d4010 	push	{r4, lr}
  4c9efc:	e1a04000 	mov	r4, r0
  4c9f00:	ebfffb2b 	bl	4c8bb4 <_ZN6Skills6decodeEv>
  4c9f04:	e1a00004 	mov	r0, r4
  4c9f08:	e1d432b0 	ldrh	r3, [r4, #32]
  4c9f0c:	e594201c 	ldr	r2, [r4, #28]
  4c9f10:	e0823003 	add	r3, r2, r3
  4c9f14:	e1c432b0 	strh	r3, [r4, #32]
  4c9f18:	e8bd4010 	pop	{r4, lr}
  4c9f1c:	eafffb07 	b	4c8b40 <_ZN6Skills6encodeEv>
