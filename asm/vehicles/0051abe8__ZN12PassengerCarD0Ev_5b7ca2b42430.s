/* _ZN12PassengerCarD0Ev
 * PassengerCar::~PassengerCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21632
 * Address: 0x0051abe8  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:PassengerCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21632
 * Status: analysis listing
 */

0051abe8 <_ZN12PassengerCarD0Ev>:
  51abe8:	e59f2040 	ldr	r2, [pc, #64]	; 51ac30 <_ZN12PassengerCarD0Ev+0x48>
  51abec:	e59f3040 	ldr	r3, [pc, #64]	; 51ac34 <_ZN12PassengerCarD0Ev+0x4c>
  51abf0:	e08f2002 	add	r2, pc, r2
  51abf4:	e92d4010 	push	{r4, lr}
  51abf8:	e7923003 	ldr	r3, [r2, r3]
  51abfc:	e1a04000 	mov	r4, r0
  51ac00:	e2800074 	add	r0, r0, #116	; 0x74
  51ac04:	e2832e16 	add	r2, r3, #352	; 0x160
  51ac08:	e2833008 	add	r3, r3, #8	; 0x8
  51ac0c:	e5842004 	str	r2, [r4, #4]
  51ac10:	e5843000 	str	r3, [r4]
  51ac14:	ebfb227f 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51ac18:	e1a00004 	mov	r0, r4
  51ac1c:	ebfabf50 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51ac20:	e1a00004 	mov	r0, r4
  51ac24:	ebf9c68e 	bl	38c664 <_ZdlPv>
  51ac28:	e1a00004 	mov	r0, r4
  51ac2c:	e8bd8010 	pop	{r4, pc}
  51ac30:	0096a8b4 	.word	0x0096a8b4
  51ac34:	00002d7c 	.word	0x00002d7c
