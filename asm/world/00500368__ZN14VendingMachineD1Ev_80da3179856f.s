/* _ZN14VendingMachineD1Ev
 * VendingMachine::~VendingMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31355
 * Address: 0x00500368  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31355
 * Status: analysis listing
 */

00500368 <_ZN14VendingMachineD1Ev>:
  500368:	e59f2038 	ldr	r2, [pc, #56]	; 5003a8 <_ZN14VendingMachineD1Ev+0x40>
  50036c:	e59f3038 	ldr	r3, [pc, #56]	; 5003ac <_ZN14VendingMachineD1Ev+0x44>
  500370:	e08f2002 	add	r2, pc, r2
  500374:	e92d4010 	push	{r4, lr}
  500378:	e7923003 	ldr	r3, [r2, r3]
  50037c:	e1a04000 	mov	r4, r0
  500380:	e2800074 	add	r0, r0, #116	; 0x74
  500384:	e2832e16 	add	r2, r3, #352	; 0x160
  500388:	e2833008 	add	r3, r3, #8	; 0x8
  50038c:	e5842004 	str	r2, [r4, #4]
  500390:	e5843000 	str	r3, [r4]
  500394:	ebfb8c9f 	bl	3e3618 <_ZN13CollisionMeshD1Ev>
  500398:	e1a00004 	mov	r0, r4
  50039c:	ebfb2970 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  5003a0:	e1a00004 	mov	r0, r4
  5003a4:	e8bd8010 	pop	{r4, pc}
  5003a8:	00985134 	.word	0x00985134
  5003ac:	00002d7c 	.word	0x00002d7c
