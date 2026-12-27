/* _ZN13CollisionMeshD1Ev
 * CollisionMesh::~CollisionMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18172
 * Address: 0x003e3618  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18172
 * Status: analysis listing
 */

003e3618 <_ZN13CollisionMeshD1Ev>:
  3e3618:	e92d4010 	push	{r4, lr}
  3e361c:	e1a04000 	mov	r4, r0
  3e3620:	e5900018 	ldr	r0, [r0, #24]
  3e3624:	e3500000 	cmp	r0, #0	; 0x0
  3e3628:	0a000001 	beq	3e3634 <_ZN13CollisionMeshD1Ev+0x1c>
  3e362c:	e3a01000 	mov	r1, #0	; 0x0
  3e3630:	ebfea352 	bl	38c380 <_Z10CustomFreePvi>
  3e3634:	e594000c 	ldr	r0, [r4, #12]
  3e3638:	e3500000 	cmp	r0, #0	; 0x0
  3e363c:	0a000001 	beq	3e3648 <_ZN13CollisionMeshD1Ev+0x30>
  3e3640:	e3a01000 	mov	r1, #0	; 0x0
  3e3644:	ebfea34d 	bl	38c380 <_Z10CustomFreePvi>
  3e3648:	e5940000 	ldr	r0, [r4]
  3e364c:	e3500000 	cmp	r0, #0	; 0x0
  3e3650:	0a000001 	beq	3e365c <_ZN13CollisionMeshD1Ev+0x44>
  3e3654:	e3a01000 	mov	r1, #0	; 0x0
  3e3658:	ebfea348 	bl	38c380 <_Z10CustomFreePvi>
  3e365c:	e1a00004 	mov	r0, r4
  3e3660:	e8bd8010 	pop	{r4, pc}
