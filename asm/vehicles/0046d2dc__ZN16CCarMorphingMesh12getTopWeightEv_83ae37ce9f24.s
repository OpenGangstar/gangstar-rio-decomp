/* _ZN16CCarMorphingMesh12getTopWeightEv
 * CCarMorphingMesh::getTopWeight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31634
 * Address: 0x0046d2dc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31634
 * Status: analysis listing
 */

0046d2dc <_ZN16CCarMorphingMesh12getTopWeightEv>:
  46d2dc:	e5902038 	ldr	r2, [r0, #56]
  46d2e0:	e5903034 	ldr	r3, [r0, #52]
  46d2e4:	e0632002 	rsb	r2, r3, r2
  46d2e8:	e1a021c2 	asr	r2, r2, #3
  46d2ec:	e3520003 	cmp	r2, #3	; 0x3
  46d2f0:	93a00000 	movls	r0, #0	; 0x0
  46d2f4:	8593001c 	ldrhi	r0, [r3, #28]
  46d2f8:	e12fff1e 	bx	lr
