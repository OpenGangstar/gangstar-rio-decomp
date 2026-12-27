/* _ZN10GameObjectD1Ev
 * GameObject::~GameObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19714
 * Address: 0x004a3f88  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 19714
 * Status: analysis listing
 */

004a3f88 <_ZN10GameObjectD1Ev>:
  4a3f88:	e59f2038 	ldr	r2, [pc, #56]	; 4a3fc8 <_ZN10GameObjectD1Ev+0x40>
  4a3f8c:	e59f3038 	ldr	r3, [pc, #56]	; 4a3fcc <_ZN10GameObjectD1Ev+0x44>
  4a3f90:	e08f2002 	add	r2, pc, r2
  4a3f94:	e92d4010 	push	{r4, lr}
  4a3f98:	e7923003 	ldr	r3, [r2, r3]
  4a3f9c:	e1a04000 	mov	r4, r0
  4a3fa0:	e2800074 	add	r0, r0, #116	; 0x74
  4a3fa4:	e2832e16 	add	r2, r3, #352	; 0x160
  4a3fa8:	e2833008 	add	r3, r3, #8	; 0x8
  4a3fac:	e5842004 	str	r2, [r4, #4]
  4a3fb0:	e5843000 	str	r3, [r4]
  4a3fb4:	ebfcfd97 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4a3fb8:	e1a00004 	mov	r0, r4
  4a3fbc:	ebfc9a68 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a3fc0:	e1a00004 	mov	r0, r4
  4a3fc4:	e8bd8010 	pop	{r4, pc}
  4a3fc8:	009e1514 	.word	0x009e1514
  4a3fcc:	00002d7c 	.word	0x00002d7c
