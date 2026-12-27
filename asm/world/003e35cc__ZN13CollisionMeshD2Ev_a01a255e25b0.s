/* _ZN13CollisionMeshD2Ev
 * CollisionMesh::~CollisionMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7861
 * Address: 0x003e35cc  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7861
 * Status: analysis listing
 */

003e35cc <_ZN13CollisionMeshD2Ev>:
  3e35cc:	e92d4010 	push	{r4, lr}
  3e35d0:	e1a04000 	mov	r4, r0
  3e35d4:	e5900018 	ldr	r0, [r0, #24]
  3e35d8:	e3500000 	cmp	r0, #0	; 0x0
  3e35dc:	0a000001 	beq	3e35e8 <_ZN13CollisionMeshD2Ev+0x1c>
  3e35e0:	e3a01000 	mov	r1, #0	; 0x0
  3e35e4:	ebfea365 	bl	38c380 <_Z10CustomFreePvi>
  3e35e8:	e594000c 	ldr	r0, [r4, #12]
  3e35ec:	e3500000 	cmp	r0, #0	; 0x0
  3e35f0:	0a000001 	beq	3e35fc <_ZN13CollisionMeshD2Ev+0x30>
  3e35f4:	e3a01000 	mov	r1, #0	; 0x0
  3e35f8:	ebfea360 	bl	38c380 <_Z10CustomFreePvi>
  3e35fc:	e5940000 	ldr	r0, [r4]
  3e3600:	e3500000 	cmp	r0, #0	; 0x0
  3e3604:	0a000001 	beq	3e3610 <_ZN13CollisionMeshD2Ev+0x44>
  3e3608:	e3a01000 	mov	r1, #0	; 0x0
  3e360c:	ebfea35b 	bl	38c380 <_Z10CustomFreePvi>
  3e3610:	e1a00004 	mov	r0, r4
  3e3614:	e8bd8010 	pop	{r4, pc}
