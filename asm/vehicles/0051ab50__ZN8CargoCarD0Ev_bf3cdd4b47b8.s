/* _ZN8CargoCarD0Ev
 * CargoCar::~CargoCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21030
 * Address: 0x0051ab50  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CargoCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21030
 * Status: analysis listing
 */

0051ab50 <_ZN8CargoCarD0Ev>:
  51ab50:	e59f2040 	ldr	r2, [pc, #64]	; 51ab98 <_ZN8CargoCarD0Ev+0x48>
  51ab54:	e59f3040 	ldr	r3, [pc, #64]	; 51ab9c <_ZN8CargoCarD0Ev+0x4c>
  51ab58:	e08f2002 	add	r2, pc, r2
  51ab5c:	e92d4010 	push	{r4, lr}
  51ab60:	e7923003 	ldr	r3, [r2, r3]
  51ab64:	e1a04000 	mov	r4, r0
  51ab68:	e2800074 	add	r0, r0, #116	; 0x74
  51ab6c:	e2832e16 	add	r2, r3, #352	; 0x160
  51ab70:	e2833008 	add	r3, r3, #8	; 0x8
  51ab74:	e5842004 	str	r2, [r4, #4]
  51ab78:	e5843000 	str	r3, [r4]
  51ab7c:	ebfb22a5 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51ab80:	e1a00004 	mov	r0, r4
  51ab84:	ebfabf76 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51ab88:	e1a00004 	mov	r0, r4
  51ab8c:	ebf9c6b4 	bl	38c664 <_ZdlPv>
  51ab90:	e1a00004 	mov	r0, r4
  51ab94:	e8bd8010 	pop	{r4, pc}
  51ab98:	0096a94c 	.word	0x0096a94c
  51ab9c:	00002d7c 	.word	0x00002d7c
