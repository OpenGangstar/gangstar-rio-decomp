/* _ZN7GasTankD0Ev
 * GasTank::~GasTank()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14211
 * Address: 0x004f7a48  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14211
 * Status: analysis listing
 */

004f7a48 <_ZN7GasTankD0Ev>:
  4f7a48:	e59f2040 	ldr	r2, [pc, #64]	; 4f7a90 <_ZN7GasTankD0Ev+0x48>
  4f7a4c:	e59f3040 	ldr	r3, [pc, #64]	; 4f7a94 <_ZN7GasTankD0Ev+0x4c>
  4f7a50:	e08f2002 	add	r2, pc, r2
  4f7a54:	e92d4010 	push	{r4, lr}
  4f7a58:	e7923003 	ldr	r3, [r2, r3]
  4f7a5c:	e1a04000 	mov	r4, r0
  4f7a60:	e2800074 	add	r0, r0, #116	; 0x74
  4f7a64:	e2832e16 	add	r2, r3, #352	; 0x160
  4f7a68:	e2833008 	add	r3, r3, #8	; 0x8
  4f7a6c:	e5842004 	str	r2, [r4, #4]
  4f7a70:	e5843000 	str	r3, [r4]
  4f7a74:	ebfbaee7 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4f7a78:	e1a00004 	mov	r0, r4
  4f7a7c:	ebfb4bb8 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4f7a80:	e1a00004 	mov	r0, r4
  4f7a84:	ebfa52f6 	bl	38c664 <_ZdlPv>
  4f7a88:	e1a00004 	mov	r0, r4
  4f7a8c:	e8bd8010 	pop	{r4, pc}
  4f7a90:	0098da54 	.word	0x0098da54
  4f7a94:	00002d7c 	.word	0x00002d7c
