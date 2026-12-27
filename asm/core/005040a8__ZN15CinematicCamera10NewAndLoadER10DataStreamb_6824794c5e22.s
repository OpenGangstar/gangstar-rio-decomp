/* _ZN15CinematicCamera10NewAndLoadER10DataStreamb
 * CinematicCamera::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1138
 * Address: 0x005040a8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1138
 * Status: analysis listing
 */

005040a8 <_ZN15CinematicCamera10NewAndLoadER10DataStreamb>:
  5040a8:	e59f206c 	ldr	r2, [pc, #108]	; 50411c <_ZN15CinematicCamera10NewAndLoadER10DataStreamb+0x74>
  5040ac:	e59f306c 	ldr	r3, [pc, #108]	; 504120 <_ZN15CinematicCamera10NewAndLoadER10DataStreamb+0x78>
  5040b0:	e08f2002 	add	r2, pc, r2
  5040b4:	e92d4030 	push	{r4, r5, lr}
  5040b8:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  5040bc:	e28d4004 	add	r4, sp, #4	; 0x4
  5040c0:	e7923003 	ldr	r3, [r2, r3]
  5040c4:	e1a05001 	mov	r5, r1
  5040c8:	e1a01000 	mov	r1, r0
  5040cc:	e1a00004 	mov	r0, r4
  5040d0:	e283300c 	add	r3, r3, #12	; 0xc
  5040d4:	e3a02000 	mov	r2, #0	; 0x0
  5040d8:	e58d3038 	str	r3, [sp, #56]
  5040dc:	e58d2018 	str	r2, [sp, #24]
  5040e0:	e58d3008 	str	r3, [sp, #8]
  5040e4:	e58d2010 	str	r2, [sp, #16]
  5040e8:	e58d2014 	str	r2, [sp, #20]
  5040ec:	e58d302c 	str	r3, [sp, #44]
  5040f0:	e58d3034 	str	r3, [sp, #52]
  5040f4:	ebfc6e90 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  5040f8:	e1a01005 	mov	r1, r5
  5040fc:	e1a00004 	mov	r0, r4
  504100:	eb000007 	bl	504124 <_ZN15CinematicCamera10NewAndLoadERKN7Structs6MarkerEb>
  504104:	e1a05000 	mov	r5, r0
  504108:	e1a00004 	mov	r0, r4
  50410c:	ebfe33d4 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  504110:	e1a00005 	mov	r0, r5
  504114:	e28dd06c 	add	sp, sp, #108	; 0x6c
  504118:	e8bd8030 	pop	{r4, r5, pc}
  50411c:	009813f4 	.word	0x009813f4
  504120:	000041b8 	.word	0x000041b8
