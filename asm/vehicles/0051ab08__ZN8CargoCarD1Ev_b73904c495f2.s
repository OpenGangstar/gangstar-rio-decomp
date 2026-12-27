/* _ZN8CargoCarD1Ev
 * CargoCar::~CargoCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33044
 * Address: 0x0051ab08  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CargoCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33044
 * Status: analysis listing
 */

0051ab08 <_ZN8CargoCarD1Ev>:
  51ab08:	e59f2038 	ldr	r2, [pc, #56]	; 51ab48 <_ZN8CargoCarD1Ev+0x40>
  51ab0c:	e59f3038 	ldr	r3, [pc, #56]	; 51ab4c <_ZN8CargoCarD1Ev+0x44>
  51ab10:	e08f2002 	add	r2, pc, r2
  51ab14:	e92d4010 	push	{r4, lr}
  51ab18:	e7923003 	ldr	r3, [r2, r3]
  51ab1c:	e1a04000 	mov	r4, r0
  51ab20:	e2800074 	add	r0, r0, #116	; 0x74
  51ab24:	e2832e16 	add	r2, r3, #352	; 0x160
  51ab28:	e2833008 	add	r3, r3, #8	; 0x8
  51ab2c:	e5842004 	str	r2, [r4, #4]
  51ab30:	e5843000 	str	r3, [r4]
  51ab34:	ebfb22b7 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51ab38:	e1a00004 	mov	r0, r4
  51ab3c:	ebfabf88 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51ab40:	e1a00004 	mov	r0, r4
  51ab44:	e8bd8010 	pop	{r4, pc}
  51ab48:	0096a994 	.word	0x0096a994
  51ab4c:	00002d7c 	.word	0x00002d7c
