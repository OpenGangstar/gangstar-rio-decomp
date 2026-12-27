/* _ZN9Character13stopForObjectEv
 * Character::stopForObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8893
 * Address: 0x00576a90  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8893
 * Status: analysis listing
 */

00576a90 <_ZN9Character13stopForObjectEv>:
  576a90:	e92d4010 	push	{r4, lr}
  576a94:	e5903000 	ldr	r3, [r0]
  576a98:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  576a9c:	e1a0e00f 	mov	lr, pc
  576aa0:	e593f10c 	ldr	pc, [r3, #268]
  576aa4:	e8bd8010 	pop	{r4, pc}
