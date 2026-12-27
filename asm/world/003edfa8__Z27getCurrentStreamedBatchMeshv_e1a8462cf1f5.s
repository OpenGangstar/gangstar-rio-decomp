/* _Z27getCurrentStreamedBatchMeshv
 * getCurrentStreamedBatchMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21634
 * Address: 0x003edfa8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:getCurrentStreamedBatchMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21634
 * Status: analysis listing
 */

003edfa8 <_Z27getCurrentStreamedBatchMeshv>:
  3edfa8:	e59f3010 	ldr	r3, [pc, #16]	; 3edfc0 <_Z27getCurrentStreamedBatchMeshv+0x18>
  3edfac:	e92d4010 	push	{r4, lr}
  3edfb0:	e79f0003 	ldr	r0, [pc, r3]
  3edfb4:	eb00008d 	bl	3ee1f0 <_ZN5World12getWorldPartEv>
  3edfb8:	e5900020 	ldr	r0, [r0, #32]
  3edfbc:	e8bd8010 	pop	{r4, pc}
  3edfc0:	00a99aa8 	.word	0x00a99aa8
