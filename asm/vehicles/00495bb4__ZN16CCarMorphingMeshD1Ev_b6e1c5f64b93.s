/* _ZN16CCarMorphingMeshD1Ev
 * CCarMorphingMesh::~CCarMorphingMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31533
 * Address: 0x00495bb4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31533
 * Status: analysis listing
 */

00495bb4 <_ZN16CCarMorphingMeshD1Ev>:
  495bb4:	e59f3024 	ldr	r3, [pc, #36]	; 495be0 <_ZN16CCarMorphingMeshD1Ev+0x2c>
  495bb8:	e59f2024 	ldr	r2, [pc, #36]	; 495be4 <_ZN16CCarMorphingMeshD1Ev+0x30>
  495bbc:	e08f3003 	add	r3, pc, r3
  495bc0:	e92d4010 	push	{r4, lr}
  495bc4:	e7932002 	ldr	r2, [r3, r2]
  495bc8:	e1a04000 	mov	r4, r0
  495bcc:	e2822008 	add	r2, r2, #8	; 0x8
  495bd0:	e5802000 	str	r2, [r0]
  495bd4:	eb0e0574 	bl	8171ac <_ZN6glitch7collada13CMorphingMeshD2Ev>
  495bd8:	e1a00004 	mov	r0, r4
  495bdc:	e8bd8010 	pop	{r4, pc}
  495be0:	009ef8e8 	.word	0x009ef8e8
  495be4:	00002cd8 	.word	0x00002cd8
