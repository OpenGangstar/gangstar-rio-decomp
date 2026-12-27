/* _ZN10GameObject3useEP9Character
 * GameObject::use(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30575
 * Address: 0x004f6cc0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 30575
 * Status: analysis listing
 */

004f6cc0 <_ZN10GameObject3useEP9Character>:
  4f6cc0:	e92d4010 	push	{r4, lr}
  4f6cc4:	e1a02001 	mov	r2, r1
  4f6cc8:	e5903000 	ldr	r3, [r0]
  4f6ccc:	e3a01003 	mov	r1, #3	; 0x3
  4f6cd0:	e1a0e00f 	mov	lr, pc
  4f6cd4:	e593f128 	ldr	pc, [r3, #296]
  4f6cd8:	e3a00001 	mov	r0, #1	; 0x1
  4f6cdc:	e8bd8010 	pop	{r4, pc}
