/* _ZN14Transformation10NewAndLoadER10DataStreamb
 * Transformation::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5802
 * Address: 0x004c84c4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5802
 * Status: analysis listing
 */

004c84c4 <_ZN14Transformation10NewAndLoadER10DataStreamb>:
  4c84c4:	e59f206c 	ldr	r2, [pc, #108]	; 4c8538 <_ZN14Transformation10NewAndLoadER10DataStreamb+0x74>
  4c84c8:	e59f306c 	ldr	r3, [pc, #108]	; 4c853c <_ZN14Transformation10NewAndLoadER10DataStreamb+0x78>
  4c84cc:	e08f2002 	add	r2, pc, r2
  4c84d0:	e92d4030 	push	{r4, r5, lr}
  4c84d4:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  4c84d8:	e28d4004 	add	r4, sp, #4	; 0x4
  4c84dc:	e7923003 	ldr	r3, [r2, r3]
  4c84e0:	e1a05001 	mov	r5, r1
  4c84e4:	e1a01000 	mov	r1, r0
  4c84e8:	e1a00004 	mov	r0, r4
  4c84ec:	e283300c 	add	r3, r3, #12	; 0xc
  4c84f0:	e3a02000 	mov	r2, #0	; 0x0
  4c84f4:	e58d3038 	str	r3, [sp, #56]
  4c84f8:	e58d2018 	str	r2, [sp, #24]
  4c84fc:	e58d3008 	str	r3, [sp, #8]
  4c8500:	e58d2010 	str	r2, [sp, #16]
  4c8504:	e58d2014 	str	r2, [sp, #20]
  4c8508:	e58d302c 	str	r3, [sp, #44]
  4c850c:	e58d3034 	str	r3, [sp, #52]
  4c8510:	ebfd5d89 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4c8514:	e1a01005 	mov	r1, r5
  4c8518:	e1a00004 	mov	r0, r4
  4c851c:	eb000007 	bl	4c8540 <_ZN14Transformation10NewAndLoadERKN7Structs6MarkerEb>
  4c8520:	e1a05000 	mov	r5, r0
  4c8524:	e1a00004 	mov	r0, r4
  4c8528:	ebff22cd 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4c852c:	e1a00005 	mov	r0, r5
  4c8530:	e28dd06c 	add	sp, sp, #108	; 0x6c
  4c8534:	e8bd8030 	pop	{r4, r5, pc}
  4c8538:	009bcfd8 	.word	0x009bcfd8
  4c853c:	000041b8 	.word	0x000041b8
