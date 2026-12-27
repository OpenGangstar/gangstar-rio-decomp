/* _ZN16PhysicAttributes18GetPathPosTriangleEiR11TriangleUID
 * PhysicAttributes::GetPathPosTriangle(int, TriangleUID&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2119
 * Address: 0x003de5c0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 2119
 * Status: analysis listing
 */

003de5c0 <_ZN16PhysicAttributes18GetPathPosTriangleEiR11TriangleUID>:
  3de5c0:	e5903058 	ldr	r3, [r0, #88]
  3de5c4:	e2433001 	sub	r3, r3, #1	; 0x1
  3de5c8:	e1530001 	cmp	r3, r1
  3de5cc:	d3a00000 	movle	r0, #0	; 0x0
  3de5d0:	c5903030 	ldrgt	r3, [r0, #48]
  3de5d4:	c3a00001 	movgt	r0, #1	; 0x1
  3de5d8:	c7933101 	ldrgt	r3, [r3, r1, lsl #2]
  3de5dc:	c5823000 	strgt	r3, [r2]
  3de5e0:	e12fff1e 	bx	lr
