/* _ZN12PassengerCarD1Ev
 * PassengerCar::~PassengerCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9228
 * Address: 0x0051aba0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:PassengerCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9228
 * Status: analysis listing
 */

0051aba0 <_ZN12PassengerCarD1Ev>:
  51aba0:	e59f2038 	ldr	r2, [pc, #56]	; 51abe0 <_ZN12PassengerCarD1Ev+0x40>
  51aba4:	e59f3038 	ldr	r3, [pc, #56]	; 51abe4 <_ZN12PassengerCarD1Ev+0x44>
  51aba8:	e08f2002 	add	r2, pc, r2
  51abac:	e92d4010 	push	{r4, lr}
  51abb0:	e7923003 	ldr	r3, [r2, r3]
  51abb4:	e1a04000 	mov	r4, r0
  51abb8:	e2800074 	add	r0, r0, #116	; 0x74
  51abbc:	e2832e16 	add	r2, r3, #352	; 0x160
  51abc0:	e2833008 	add	r3, r3, #8	; 0x8
  51abc4:	e5842004 	str	r2, [r4, #4]
  51abc8:	e5843000 	str	r3, [r4]
  51abcc:	ebfb2291 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  51abd0:	e1a00004 	mov	r0, r4
  51abd4:	ebfabf62 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51abd8:	e1a00004 	mov	r0, r4
  51abdc:	e8bd8010 	pop	{r4, pc}
  51abe0:	0096a8fc 	.word	0x0096a8fc
  51abe4:	00002d7c 	.word	0x00002d7c
