/* _ZNK16CCarMorphingMesh17isCarMorphingMeshEv
 * CCarMorphingMesh::isCarMorphingMesh() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7511
 * Address: 0x0046d1ac  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7511
 * Status: analysis listing
 */

0046d1ac <_ZNK16CCarMorphingMesh17isCarMorphingMeshEv>:
  46d1ac:	e5900054 	ldr	r0, [r0, #84]
  46d1b0:	e3053246 	movw	r3, #21062	; 0x5246
  46d1b4:	e3443d4f 	movt	r3, #19791	; 0x4d4f
  46d1b8:	e1500003 	cmp	r0, r3
  46d1bc:	13a00000 	movne	r0, #0	; 0x0
  46d1c0:	03a00001 	moveq	r0, #1	; 0x1
  46d1c4:	e12fff1e 	bx	lr
