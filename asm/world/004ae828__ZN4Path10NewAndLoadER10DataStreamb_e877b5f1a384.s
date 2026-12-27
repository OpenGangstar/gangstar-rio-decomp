/* _ZN4Path10NewAndLoadER10DataStreamb
 * Path::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11747
 * Address: 0x004ae828  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11747
 * Status: analysis listing
 */

004ae828 <_ZN4Path10NewAndLoadER10DataStreamb>:
  4ae828:	e59f20e4 	ldr	r2, [pc, #228]	; 4ae914 <_ZN4Path10NewAndLoadER10DataStreamb+0xec>
  4ae82c:	e59f30e4 	ldr	r3, [pc, #228]	; 4ae918 <_ZN4Path10NewAndLoadER10DataStreamb+0xf0>
  4ae830:	e08f2002 	add	r2, pc, r2
  4ae834:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4ae838:	e7923003 	ldr	r3, [r2, r3]
  4ae83c:	e24dd074 	sub	sp, sp, #116	; 0x74
  4ae840:	e1a04000 	mov	r4, r0
  4ae844:	e1a07001 	mov	r7, r1
  4ae848:	e1a0000d 	mov	r0, sp
  4ae84c:	e1a01004 	mov	r1, r4
  4ae850:	e283300c 	add	r3, r3, #12	; 0xc
  4ae854:	e3a05000 	mov	r5, #0	; 0x0
  4ae858:	e58d3034 	str	r3, [sp, #52]
  4ae85c:	e58d3004 	str	r3, [sp, #4]
  4ae860:	e1a0600d 	mov	r6, sp
  4ae864:	e58d3028 	str	r3, [sp, #40]
  4ae868:	e58d3030 	str	r3, [sp, #48]
  4ae86c:	e58d500c 	str	r5, [sp, #12]
  4ae870:	e58d5010 	str	r5, [sp, #16]
  4ae874:	e58d5014 	str	r5, [sp, #20]
  4ae878:	e58d5064 	str	r5, [sp, #100]
  4ae87c:	e58d5068 	str	r5, [sp, #104]
  4ae880:	e58d506c 	str	r5, [sp, #108]
  4ae884:	ebfdc4ac 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4ae888:	e1a00004 	mov	r0, r4
  4ae88c:	eb021ad5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ae890:	e1a01000 	mov	r1, r0
  4ae894:	e28d0064 	add	r0, sp, #100	; 0x64
  4ae898:	eb01baad 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4ae89c:	e59da064 	ldr	sl, [sp, #100]
  4ae8a0:	e59d3068 	ldr	r3, [sp, #104]
  4ae8a4:	e06a3003 	rsb	r3, sl, r3
  4ae8a8:	e1b03123 	lsrs	r3, r3, #2
  4ae8ac:	0a00000a 	beq	4ae8dc <_ZN4Path10NewAndLoadER10DataStreamb+0xb4>
  4ae8b0:	e1a08005 	mov	r8, r5
  4ae8b4:	e1a00004 	mov	r0, r4
  4ae8b8:	e2888001 	add	r8, r8, #1	; 0x1
  4ae8bc:	eb021ac9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ae8c0:	e78a0105 	str	r0, [sl, r5, lsl #2]
  4ae8c4:	e1a05008 	mov	r5, r8
  4ae8c8:	e59da064 	ldr	sl, [sp, #100]
  4ae8cc:	e59d3068 	ldr	r3, [sp, #104]
  4ae8d0:	e06a3003 	rsb	r3, sl, r3
  4ae8d4:	e1580143 	cmp	r8, r3, asr #2
  4ae8d8:	3afffff5 	bcc	4ae8b4 <_ZN4Path10NewAndLoadER10DataStreamb+0x8c>
  4ae8dc:	e1a01007 	mov	r1, r7
  4ae8e0:	e1a0000d 	mov	r0, sp
  4ae8e4:	eb00000c 	bl	4ae91c <_ZN4Path10NewAndLoadERKN7Structs4PathEb>
  4ae8e8:	e1a04000 	mov	r4, r0
  4ae8ec:	e59d0064 	ldr	r0, [sp, #100]
  4ae8f0:	e3500000 	cmp	r0, #0	; 0x0
  4ae8f4:	0a000001 	beq	4ae900 <_ZN4Path10NewAndLoadER10DataStreamb+0xd8>
  4ae8f8:	e3a01000 	mov	r1, #0	; 0x0
  4ae8fc:	ebfb769f 	bl	38c380 <_Z10CustomFreePvi>
  4ae900:	e1a0000d 	mov	r0, sp
  4ae904:	ebff89d6 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4ae908:	e1a00004 	mov	r0, r4
  4ae90c:	e28dd074 	add	sp, sp, #116	; 0x74
  4ae910:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4ae914:	009d6c74 	.word	0x009d6c74
  4ae918:	000041b8 	.word	0x000041b8
