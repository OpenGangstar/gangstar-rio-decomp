/* _ZN4Item10NewAndLoadER10DataStreamb
 * Item::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13696
 * Address: 0x0048a674  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13696
 * Status: analysis listing
 */

0048a674 <_ZN4Item10NewAndLoadER10DataStreamb>:
  48a674:	e59f20c0 	ldr	r2, [pc, #192]	; 48a73c <_ZN4Item10NewAndLoadER10DataStreamb+0xc8>
  48a678:	e59f30c0 	ldr	r3, [pc, #192]	; 48a740 <_ZN4Item10NewAndLoadER10DataStreamb+0xcc>
  48a67c:	e08f2002 	add	r2, pc, r2
  48a680:	e92d4070 	push	{r4, r5, r6, lr}
  48a684:	e24dd080 	sub	sp, sp, #128	; 0x80
  48a688:	e1a04000 	mov	r4, r0
  48a68c:	e28d5004 	add	r5, sp, #4	; 0x4
  48a690:	e7923003 	ldr	r3, [r2, r3]
  48a694:	e1a06001 	mov	r6, r1
  48a698:	e1a00005 	mov	r0, r5
  48a69c:	e1a01004 	mov	r1, r4
  48a6a0:	e283300c 	add	r3, r3, #12	; 0xc
  48a6a4:	e3a02000 	mov	r2, #0	; 0x0
  48a6a8:	e58d306c 	str	r3, [sp, #108]
  48a6ac:	e58d2018 	str	r2, [sp, #24]
  48a6b0:	e58d3008 	str	r3, [sp, #8]
  48a6b4:	e58d2010 	str	r2, [sp, #16]
  48a6b8:	e58d2014 	str	r2, [sp, #20]
  48a6bc:	e58d302c 	str	r3, [sp, #44]
  48a6c0:	e58d3034 	str	r3, [sp, #52]
  48a6c4:	e58d3038 	str	r3, [sp, #56]
  48a6c8:	ebfe551b 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  48a6cc:	e1a00004 	mov	r0, r4
  48a6d0:	eb02ab44 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48a6d4:	e2851068 	add	r1, r5, #104	; 0x68
  48a6d8:	e58d0068 	str	r0, [sp, #104]
  48a6dc:	e1a00004 	mov	r0, r4
  48a6e0:	eb02abdb 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  48a6e4:	e1a00004 	mov	r0, r4
  48a6e8:	eb02ab3e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48a6ec:	e58d0070 	str	r0, [sp, #112]
  48a6f0:	e1a00004 	mov	r0, r4
  48a6f4:	eb02ab3b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48a6f8:	e58d0074 	str	r0, [sp, #116]
  48a6fc:	e1a00004 	mov	r0, r4
  48a700:	eb02ab38 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48a704:	e1a01006 	mov	r1, r6
  48a708:	e58d0078 	str	r0, [sp, #120]
  48a70c:	e1a00005 	mov	r0, r5
  48a710:	eb00000b 	bl	48a744 <_ZN4Item10NewAndLoadERKN7Structs4ItemEb>
  48a714:	e28d107c 	add	r1, sp, #124	; 0x7c
  48a718:	e1a04000 	mov	r4, r0
  48a71c:	e59d006c 	ldr	r0, [sp, #108]
  48a720:	e240000c 	sub	r0, r0, #12	; 0xc
  48a724:	ebfdea4d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  48a728:	e1a00005 	mov	r0, r5
  48a72c:	eb001a4c 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  48a730:	e1a00004 	mov	r0, r4
  48a734:	e28dd080 	add	sp, sp, #128	; 0x80
  48a738:	e8bd8070 	pop	{r4, r5, r6, pc}
  48a73c:	009fae28 	.word	0x009fae28
  48a740:	000041b8 	.word	0x000041b8
