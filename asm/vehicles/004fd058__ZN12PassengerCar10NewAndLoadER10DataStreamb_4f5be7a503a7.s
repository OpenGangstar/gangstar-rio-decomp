/* _ZN12PassengerCar10NewAndLoadER10DataStreamb
 * PassengerCar::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13883
 * Address: 0x004fd058  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:PassengerCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13883
 * Status: analysis listing
 */

004fd058 <_ZN12PassengerCar10NewAndLoadER10DataStreamb>:
  4fd058:	e59f206c 	ldr	r2, [pc, #108]	; 4fd0cc <_ZN12PassengerCar10NewAndLoadER10DataStreamb+0x74>
  4fd05c:	e59f306c 	ldr	r3, [pc, #108]	; 4fd0d0 <_ZN12PassengerCar10NewAndLoadER10DataStreamb+0x78>
  4fd060:	e08f2002 	add	r2, pc, r2
  4fd064:	e92d4030 	push	{r4, r5, lr}
  4fd068:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4fd06c:	e28d4004 	add	r4, sp, #4	; 0x4
  4fd070:	e7923003 	ldr	r3, [r2, r3]
  4fd074:	e1a05001 	mov	r5, r1
  4fd078:	e1a01000 	mov	r1, r0
  4fd07c:	e1a00004 	mov	r0, r4
  4fd080:	e283300c 	add	r3, r3, #12	; 0xc
  4fd084:	e3a02000 	mov	r2, #0	; 0x0
  4fd088:	e58d3038 	str	r3, [sp, #56]
  4fd08c:	e58d2018 	str	r2, [sp, #24]
  4fd090:	e58d3008 	str	r3, [sp, #8]
  4fd094:	e58d2010 	str	r2, [sp, #16]
  4fd098:	e58d2014 	str	r2, [sp, #20]
  4fd09c:	e58d302c 	str	r3, [sp, #44]
  4fd0a0:	e58d3034 	str	r3, [sp, #52]
  4fd0a4:	ebfe9c4a 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4fd0a8:	e1a01005 	mov	r1, r5
  4fd0ac:	e1a00004 	mov	r0, r4
  4fd0b0:	eb000007 	bl	4fd0d4 <_ZN12PassengerCar10NewAndLoadERKN7Structs12PassengerCarEb>
  4fd0b4:	e1a05000 	mov	r5, r0
  4fd0b8:	e1a00004 	mov	r0, r4
  4fd0bc:	ebfe4fe8 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4fd0c0:	e1a00005 	mov	r0, r5
  4fd0c4:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4fd0c8:	e8bd8030 	pop	{r4, r5, pc}
  4fd0cc:	00988444 	.word	0x00988444
  4fd0d0:	000041b8 	.word	0x000041b8
