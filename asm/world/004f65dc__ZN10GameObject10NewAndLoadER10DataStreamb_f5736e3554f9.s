/* _ZN10GameObject10NewAndLoadER10DataStreamb
 * GameObject::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2292
 * Address: 0x004f65dc  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 2292
 * Status: analysis listing
 */

004f65dc <_ZN10GameObject10NewAndLoadER10DataStreamb>:
  4f65dc:	e59f206c 	ldr	r2, [pc, #108]	; 4f6650 <_ZN10GameObject10NewAndLoadER10DataStreamb+0x74>
  4f65e0:	e59f306c 	ldr	r3, [pc, #108]	; 4f6654 <_ZN10GameObject10NewAndLoadER10DataStreamb+0x78>
  4f65e4:	e08f2002 	add	r2, pc, r2
  4f65e8:	e92d4030 	push	{r4, r5, lr}
  4f65ec:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4f65f0:	e28d4004 	add	r4, sp, #4	; 0x4
  4f65f4:	e7923003 	ldr	r3, [r2, r3]
  4f65f8:	e1a05001 	mov	r5, r1
  4f65fc:	e1a01000 	mov	r1, r0
  4f6600:	e1a00004 	mov	r0, r4
  4f6604:	e283300c 	add	r3, r3, #12	; 0xc
  4f6608:	e3a02000 	mov	r2, #0	; 0x0
  4f660c:	e58d3038 	str	r3, [sp, #56]
  4f6610:	e58d2018 	str	r2, [sp, #24]
  4f6614:	e58d3008 	str	r3, [sp, #8]
  4f6618:	e58d2010 	str	r2, [sp, #16]
  4f661c:	e58d2014 	str	r2, [sp, #20]
  4f6620:	e58d302c 	str	r3, [sp, #44]
  4f6624:	e58d3034 	str	r3, [sp, #52]
  4f6628:	ebfeb6e9 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4f662c:	e1a01005 	mov	r1, r5
  4f6630:	e1a00004 	mov	r0, r4
  4f6634:	eb000007 	bl	4f6658 <_ZN10GameObject10NewAndLoadERKN7Structs10GameObjectEb>
  4f6638:	e1a05000 	mov	r5, r0
  4f663c:	e1a00004 	mov	r0, r4
  4f6640:	ebfe6a87 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4f6644:	e1a00005 	mov	r0, r5
  4f6648:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4f664c:	e8bd8030 	pop	{r4, r5, pc}
  4f6650:	0098eec0 	.word	0x0098eec0
  4f6654:	000041b8 	.word	0x000041b8
