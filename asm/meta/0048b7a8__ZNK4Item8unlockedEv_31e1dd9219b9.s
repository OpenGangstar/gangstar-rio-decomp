/* _ZNK4Item8unlockedEv
 * Item::unlocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25337
 * Address: 0x0048b7a8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25337
 * Status: analysis listing
 */

0048b7a8 <_ZNK4Item8unlockedEv>:
  48b7a8:	e5903094 	ldr	r3, [r0, #148]
  48b7ac:	e5900090 	ldr	r0, [r0, #144]
  48b7b0:	e1530000 	cmp	r3, r0
  48b7b4:	33a00000 	movcc	r0, #0	; 0x0
  48b7b8:	312fff1e 	bxcc	lr
  48b7bc:	e2500000 	subs	r0, r0, #0	; 0x0
  48b7c0:	13a00001 	movne	r0, #1	; 0x1
  48b7c4:	e12fff1e 	bx	lr
