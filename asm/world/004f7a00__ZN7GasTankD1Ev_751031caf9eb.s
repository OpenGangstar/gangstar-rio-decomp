/* _ZN7GasTankD1Ev
 * GasTank::~GasTank()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5285
 * Address: 0x004f7a00  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5285
 * Status: analysis listing
 */

004f7a00 <_ZN7GasTankD1Ev>:
  4f7a00:	e59f2038 	ldr	r2, [pc, #56]	; 4f7a40 <_ZN7GasTankD1Ev+0x40>
  4f7a04:	e59f3038 	ldr	r3, [pc, #56]	; 4f7a44 <_ZN7GasTankD1Ev+0x44>
  4f7a08:	e08f2002 	add	r2, pc, r2
  4f7a0c:	e92d4010 	push	{r4, lr}
  4f7a10:	e7923003 	ldr	r3, [r2, r3]
  4f7a14:	e1a04000 	mov	r4, r0
  4f7a18:	e2800074 	add	r0, r0, #116	; 0x74
  4f7a1c:	e2832e16 	add	r2, r3, #352	; 0x160
  4f7a20:	e2833008 	add	r3, r3, #8	; 0x8
  4f7a24:	e5842004 	str	r2, [r4, #4]
  4f7a28:	e5843000 	str	r3, [r4]
  4f7a2c:	ebfbaef9 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4f7a30:	e1a00004 	mov	r0, r4
  4f7a34:	ebfb4bca 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4f7a38:	e1a00004 	mov	r0, r4
  4f7a3c:	e8bd8010 	pop	{r4, pc}
  4f7a40:	0098da9c 	.word	0x0098da9c
  4f7a44:	00002d7c 	.word	0x00002d7c
