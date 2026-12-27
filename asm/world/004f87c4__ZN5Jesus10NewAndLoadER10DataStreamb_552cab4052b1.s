/* _ZN5Jesus10NewAndLoadER10DataStreamb
 * Jesus::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6068
 * Address: 0x004f87c4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6068
 * Status: analysis listing
 */

004f87c4 <_ZN5Jesus10NewAndLoadER10DataStreamb>:
  4f87c4:	e59f206c 	ldr	r2, [pc, #108]	; 4f8838 <_ZN5Jesus10NewAndLoadER10DataStreamb+0x74>
  4f87c8:	e59f306c 	ldr	r3, [pc, #108]	; 4f883c <_ZN5Jesus10NewAndLoadER10DataStreamb+0x78>
  4f87cc:	e08f2002 	add	r2, pc, r2
  4f87d0:	e92d4030 	push	{r4, r5, lr}
  4f87d4:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4f87d8:	e28d4004 	add	r4, sp, #4	; 0x4
  4f87dc:	e7923003 	ldr	r3, [r2, r3]
  4f87e0:	e1a05001 	mov	r5, r1
  4f87e4:	e1a01000 	mov	r1, r0
  4f87e8:	e1a00004 	mov	r0, r4
  4f87ec:	e283300c 	add	r3, r3, #12	; 0xc
  4f87f0:	e3a02000 	mov	r2, #0	; 0x0
  4f87f4:	e58d3038 	str	r3, [sp, #56]
  4f87f8:	e58d2018 	str	r2, [sp, #24]
  4f87fc:	e58d3008 	str	r3, [sp, #8]
  4f8800:	e58d2010 	str	r2, [sp, #16]
  4f8804:	e58d2014 	str	r2, [sp, #20]
  4f8808:	e58d302c 	str	r3, [sp, #44]
  4f880c:	e58d3034 	str	r3, [sp, #52]
  4f8810:	ebfeae6f 	bl	4a41d4 <_ZN7Structs10GameObject4ReadER10DataStream>
  4f8814:	e1a01005 	mov	r1, r5
  4f8818:	e1a00004 	mov	r0, r4
  4f881c:	eb000007 	bl	4f8840 <_ZN5Jesus10NewAndLoadERKN7Structs5JesusEb>
  4f8820:	e1a05000 	mov	r5, r0
  4f8824:	e1a00004 	mov	r0, r4
  4f8828:	ebfe620d 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4f882c:	e1a00005 	mov	r0, r5
  4f8830:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4f8834:	e8bd8030 	pop	{r4, r5, pc}
  4f8838:	0098ccd8 	.word	0x0098ccd8
  4f883c:	000041b8 	.word	0x000041b8
