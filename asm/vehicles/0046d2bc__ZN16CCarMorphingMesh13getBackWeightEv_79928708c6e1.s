/* _ZN16CCarMorphingMesh13getBackWeightEv
 * CCarMorphingMesh::getBackWeight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 809
 * Address: 0x0046d2bc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 809
 * Status: analysis listing
 */

0046d2bc <_ZN16CCarMorphingMesh13getBackWeightEv>:
  46d2bc:	e5902038 	ldr	r2, [r0, #56]
  46d2c0:	e5903034 	ldr	r3, [r0, #52]
  46d2c4:	e0632002 	rsb	r2, r3, r2
  46d2c8:	e1a021c2 	asr	r2, r2, #3
  46d2cc:	e3520002 	cmp	r2, #2	; 0x2
  46d2d0:	93a00000 	movls	r0, #0	; 0x0
  46d2d4:	85930014 	ldrhi	r0, [r3, #20]
  46d2d8:	e12fff1e 	bx	lr
