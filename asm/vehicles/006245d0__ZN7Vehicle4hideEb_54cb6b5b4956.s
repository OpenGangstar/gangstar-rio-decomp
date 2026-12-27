/* _ZN7Vehicle4hideEb
 * Vehicle::hide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5157
 * Address: 0x006245d0  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5157
 * Status: analysis listing
 */

006245d0 <_ZN7Vehicle4hideEb>:
  6245d0:	e92d4010 	push	{r4, lr}
  6245d4:	e5903024 	ldr	r3, [r0, #36]
  6245d8:	e1a04000 	mov	r4, r0
  6245dc:	e3530000 	cmp	r3, #0	; 0x0
  6245e0:	0a00000d 	beq	62461c <_ZN7Vehicle4hideEb+0x4c>
  6245e4:	e1a00003 	mov	r0, r3
  6245e8:	e3a01000 	mov	r1, #0	; 0x0
  6245ec:	e5933000 	ldr	r3, [r3]
  6245f0:	e1a0e00f 	mov	lr, pc
  6245f4:	e593f054 	ldr	pc, [r3, #84]
  6245f8:	e59430e0 	ldr	r3, [r4, #224]
  6245fc:	e3530000 	cmp	r3, #0	; 0x0
  624600:	08bd8010 	popeq	{r4, pc}
  624604:	e1a00003 	mov	r0, r3
  624608:	e3a01000 	mov	r1, #0	; 0x0
  62460c:	e5933000 	ldr	r3, [r3]
  624610:	e1a0e00f 	mov	lr, pc
  624614:	e593f054 	ldr	pc, [r3, #84]
  624618:	e8bd8010 	pop	{r4, pc}
  62461c:	e59f0020 	ldr	r0, [pc, #32]	; 624644 <_ZN7Vehicle4hideEb+0x74>
  624620:	e3a010a6 	mov	r1, #166	; 0xa6
  624624:	e59f201c 	ldr	r2, [pc, #28]	; 624648 <_ZN7Vehicle4hideEb+0x78>
  624628:	e59f301c 	ldr	r3, [pc, #28]	; 62464c <_ZN7Vehicle4hideEb+0x7c>
  62462c:	e08f0000 	add	r0, pc, r0
  624630:	e08f2002 	add	r2, pc, r2
  624634:	e08f3003 	add	r3, pc, r3
  624638:	ebf53350 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62463c:	e5943024 	ldr	r3, [r4, #36]
  624640:	eaffffe7 	b	6245e4 <_ZN7Vehicle4hideEb+0x14>
  624644:	00705768 	.word	0x00705768
  624648:	007316a0 	.word	0x007316a0
  62464c:	0070579c 	.word	0x0070579c
