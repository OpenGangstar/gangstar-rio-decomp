/* _ZN5JesusD1Ev
 * Jesus::~Jesus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19809
 * Address: 0x004f864c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19809
 * Status: analysis listing
 */

004f864c <_ZN5JesusD1Ev>:
  4f864c:	e59f2038 	ldr	r2, [pc, #56]	; 4f868c <_ZN5JesusD1Ev+0x40>
  4f8650:	e59f3038 	ldr	r3, [pc, #56]	; 4f8690 <_ZN5JesusD1Ev+0x44>
  4f8654:	e08f2002 	add	r2, pc, r2
  4f8658:	e92d4010 	push	{r4, lr}
  4f865c:	e7923003 	ldr	r3, [r2, r3]
  4f8660:	e1a04000 	mov	r4, r0
  4f8664:	e2800074 	add	r0, r0, #116	; 0x74
  4f8668:	e2832e16 	add	r2, r3, #352	; 0x160
  4f866c:	e2833008 	add	r3, r3, #8	; 0x8
  4f8670:	e5842004 	str	r2, [r4, #4]
  4f8674:	e5843000 	str	r3, [r4]
  4f8678:	ebfbabe6 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  4f867c:	e1a00004 	mov	r0, r4
  4f8680:	ebfb48b7 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4f8684:	e1a00004 	mov	r0, r4
  4f8688:	e8bd8010 	pop	{r4, pc}
  4f868c:	0098ce50 	.word	0x0098ce50
  4f8690:	00002d7c 	.word	0x00002d7c
