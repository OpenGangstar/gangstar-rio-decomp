/* _ZN10GameObjectD0Ev
 * GameObject::~GameObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6311
 * Address: 0x004a3fd0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 6311
 * Status: analysis listing
 */

004a3fd0 <_ZN10GameObjectD0Ev>:
  4a3fd0:	e59f2040 	ldr	r2, [pc, #64]	; 4a4018 <_ZN10GameObjectD0Ev+0x48>
  4a3fd4:	e59f3040 	ldr	r3, [pc, #64]	; 4a401c <_ZN10GameObjectD0Ev+0x4c>
  4a3fd8:	e08f2002 	add	r2, pc, r2
  4a3fdc:	e92d4010 	push	{r4, lr}
  4a3fe0:	e7923003 	ldr	r3, [r2, r3]
  4a3fe4:	e1a04000 	mov	r4, r0
  4a3fe8:	e2800074 	add	r0, r0, #116	; 0x74
  4a3fec:	e2832e16 	add	r2, r3, #352	; 0x160
  4a3ff0:	e2833008 	add	r3, r3, #8	; 0x8
  4a3ff4:	e5842004 	str	r2, [r4, #4]
  4a3ff8:	e5843000 	str	r3, [r4]
  4a3ffc:	ebfcfd85 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4a4000:	e1a00004 	mov	r0, r4
  4a4004:	ebfc9a56 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4a4008:	e1a00004 	mov	r0, r4
  4a400c:	ebfba194 	bl	38c664 <_ZdlPv>
  4a4010:	e1a00004 	mov	r0, r4
  4a4014:	e8bd8010 	pop	{r4, pc}
  4a4018:	009e14cc 	.word	0x009e14cc
  4a401c:	00002d7c 	.word	0x00002d7c
