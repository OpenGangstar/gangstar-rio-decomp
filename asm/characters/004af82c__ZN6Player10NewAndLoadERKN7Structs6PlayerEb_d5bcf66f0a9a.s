/* _ZN6Player10NewAndLoadERKN7Structs6PlayerEb
 * Player::NewAndLoad(Structs::Player const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25129
 * Address: 0x004af82c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25129
 * Status: analysis listing
 */

004af82c <_ZN6Player10NewAndLoadERKN7Structs6PlayerEb>:
  4af82c:	e92d4070 	push	{r4, r5, r6, lr}
  4af830:	e1a05000 	mov	r5, r0
  4af834:	e1a00001 	mov	r0, r1
  4af838:	ebffffa6 	bl	4af6d8 <_ZN6Player3NewEb>
  4af83c:	e1a01005 	mov	r1, r5
  4af840:	e3a02000 	mov	r2, #0	; 0x0
  4af844:	e1a04000 	mov	r4, r0
  4af848:	e5903000 	ldr	r3, [r0]
  4af84c:	e1a0e00f 	mov	lr, pc
  4af850:	e593f208 	ldr	pc, [r3, #520]
  4af854:	e1a00004 	mov	r0, r4
  4af858:	e5943000 	ldr	r3, [r4]
  4af85c:	e1a0e00f 	mov	lr, pc
  4af860:	e593f03c 	ldr	pc, [r3, #60]
  4af864:	e1a00004 	mov	r0, r4
  4af868:	e8bd8070 	pop	{r4, r5, r6, pc}
