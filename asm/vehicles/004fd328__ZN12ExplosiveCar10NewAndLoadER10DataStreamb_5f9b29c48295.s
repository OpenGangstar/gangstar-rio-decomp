/* _ZN12ExplosiveCar10NewAndLoadER10DataStreamb
 * ExplosiveCar::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18374
 * Address: 0x004fd328  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18374
 * Status: analysis listing
 */

004fd328 <_ZN12ExplosiveCar10NewAndLoadER10DataStreamb>:
  4fd328:	e59f206c 	ldr	r2, [pc, #108]	; 4fd39c <_ZN12ExplosiveCar10NewAndLoadER10DataStreamb+0x74>
  4fd32c:	e59f306c 	ldr	r3, [pc, #108]	; 4fd3a0 <_ZN12ExplosiveCar10NewAndLoadER10DataStreamb+0x78>
  4fd330:	e08f2002 	add	r2, pc, r2
  4fd334:	e92d4030 	push	{r4, r5, lr}
  4fd338:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4fd33c:	e28d4004 	add	r4, sp, #4	; 0x4
  4fd340:	e7923003 	ldr	r3, [r2, r3]
  4fd344:	e1a05001 	mov	r5, r1
  4fd348:	e1a01000 	mov	r1, r0
  4fd34c:	e1a00004 	mov	r0, r4
  4fd350:	e283300c 	add	r3, r3, #12	; 0xc
  4fd354:	e3a02000 	mov	r2, #0	; 0x0
  4fd358:	e58d3038 	str	r3, [sp, #56]
  4fd35c:	e58d2018 	str	r2, [sp, #24]
  4fd360:	e58d3008 	str	r3, [sp, #8]
  4fd364:	e58d2010 	str	r2, [sp, #16]
  4fd368:	e58d2014 	str	r2, [sp, #20]
  4fd36c:	e58d302c 	str	r3, [sp, #44]
  4fd370:	e58d3034 	str	r3, [sp, #52]
  4fd374:	ebfe9b96 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4fd378:	e1a01005 	mov	r1, r5
  4fd37c:	e1a00004 	mov	r0, r4
  4fd380:	eb000007 	bl	4fd3a4 <_ZN12ExplosiveCar10NewAndLoadERKN7Structs12ExplosiveCarEb>
  4fd384:	e1a05000 	mov	r5, r0
  4fd388:	e1a00004 	mov	r0, r4
  4fd38c:	ebfe4f34 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4fd390:	e1a00005 	mov	r0, r5
  4fd394:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4fd398:	e8bd8030 	pop	{r4, r5, pc}
  4fd39c:	00988174 	.word	0x00988174
  4fd3a0:	000041b8 	.word	0x000041b8
