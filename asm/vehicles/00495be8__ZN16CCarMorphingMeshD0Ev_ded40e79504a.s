/* _ZN16CCarMorphingMeshD0Ev
 * CCarMorphingMesh::~CCarMorphingMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6357
 * Address: 0x00495be8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6357
 * Status: analysis listing
 */

00495be8 <_ZN16CCarMorphingMeshD0Ev>:
  495be8:	e59f302c 	ldr	r3, [pc, #44]	; 495c1c <_ZN16CCarMorphingMeshD0Ev+0x34>
  495bec:	e59f202c 	ldr	r2, [pc, #44]	; 495c20 <_ZN16CCarMorphingMeshD0Ev+0x38>
  495bf0:	e08f3003 	add	r3, pc, r3
  495bf4:	e92d4010 	push	{r4, lr}
  495bf8:	e7932002 	ldr	r2, [r3, r2]
  495bfc:	e1a04000 	mov	r4, r0
  495c00:	e2822008 	add	r2, r2, #8	; 0x8
  495c04:	e5802000 	str	r2, [r0]
  495c08:	eb0e0567 	bl	8171ac <_ZN6glitch7collada13CMorphingMeshD2Ev>
  495c0c:	e1a00004 	mov	r0, r4
  495c10:	ebfbda93 	bl	38c664 <_ZdlPv>
  495c14:	e1a00004 	mov	r0, r4
  495c18:	e8bd8010 	pop	{r4, pc}
  495c1c:	009ef8b4 	.word	0x009ef8b4
  495c20:	00002cd8 	.word	0x00002cd8
