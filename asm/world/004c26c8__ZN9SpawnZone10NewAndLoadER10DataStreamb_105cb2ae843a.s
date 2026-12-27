/* _ZN9SpawnZone10NewAndLoadER10DataStreamb
 * SpawnZone::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15446
 * Address: 0x004c26c8  Size: 0x178
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15446
 * Status: analysis listing
 */

004c26c8 <_ZN9SpawnZone10NewAndLoadER10DataStreamb>:
  4c26c8:	e59f2168 	ldr	r2, [pc, #360]	; 4c2838 <_ZN9SpawnZone10NewAndLoadER10DataStreamb+0x170>
  4c26cc:	e59f3168 	ldr	r3, [pc, #360]	; 4c283c <_ZN9SpawnZone10NewAndLoadER10DataStreamb+0x174>
  4c26d0:	e08f2002 	add	r2, pc, r2
  4c26d4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4c26d8:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  4c26dc:	e7923003 	ldr	r3, [r2, r3]
  4c26e0:	e1a04000 	mov	r4, r0
  4c26e4:	e28d6004 	add	r6, sp, #4	; 0x4
  4c26e8:	e1a07001 	mov	r7, r1
  4c26ec:	e1a00006 	mov	r0, r6
  4c26f0:	e1a01004 	mov	r1, r4
  4c26f4:	e283300c 	add	r3, r3, #12	; 0xc
  4c26f8:	e3a05000 	mov	r5, #0	; 0x0
  4c26fc:	e58d3038 	str	r3, [sp, #56]
  4c2700:	e58d3008 	str	r3, [sp, #8]
  4c2704:	e58d302c 	str	r3, [sp, #44]
  4c2708:	e58d3034 	str	r3, [sp, #52]
  4c270c:	e58d5010 	str	r5, [sp, #16]
  4c2710:	e58d5014 	str	r5, [sp, #20]
  4c2714:	e58d5018 	str	r5, [sp, #24]
  4c2718:	e58d506c 	str	r5, [sp, #108]
  4c271c:	e58d5070 	str	r5, [sp, #112]
  4c2720:	e58d5074 	str	r5, [sp, #116]
  4c2724:	ebfd7504 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4c2728:	e1a00004 	mov	r0, r4
  4c272c:	eb01cb2d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c2730:	e58d0068 	str	r0, [sp, #104]
  4c2734:	e1a00004 	mov	r0, r4
  4c2738:	eb01cb2a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c273c:	e1a01000 	mov	r1, r0
  4c2740:	e2860068 	add	r0, r6, #104	; 0x68
  4c2744:	eb016b02 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4c2748:	e59da06c 	ldr	sl, [sp, #108]
  4c274c:	e59d3070 	ldr	r3, [sp, #112]
  4c2750:	e06a3003 	rsb	r3, sl, r3
  4c2754:	e1b03123 	lsrs	r3, r3, #2
  4c2758:	0a00000a 	beq	4c2788 <_ZN9SpawnZone10NewAndLoadER10DataStreamb+0xc0>
  4c275c:	e1a08005 	mov	r8, r5
  4c2760:	e1a00004 	mov	r0, r4
  4c2764:	e2888001 	add	r8, r8, #1	; 0x1
  4c2768:	eb01cb1e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c276c:	e78a0105 	str	r0, [sl, r5, lsl #2]
  4c2770:	e1a05008 	mov	r5, r8
  4c2774:	e59da06c 	ldr	sl, [sp, #108]
  4c2778:	e59d3070 	ldr	r3, [sp, #112]
  4c277c:	e06a3003 	rsb	r3, sl, r3
  4c2780:	e1580143 	cmp	r8, r3, asr #2
  4c2784:	3afffff5 	bcc	4c2760 <_ZN9SpawnZone10NewAndLoadER10DataStreamb+0x98>
  4c2788:	e1a00004 	mov	r0, r4
  4c278c:	eb01cb15 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c2790:	e58d0078 	str	r0, [sp, #120]
  4c2794:	e1a00004 	mov	r0, r4
  4c2798:	eb01cb12 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c279c:	e58d007c 	str	r0, [sp, #124]
  4c27a0:	e1a00004 	mov	r0, r4
  4c27a4:	eb01cb0f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27a8:	e58d0080 	str	r0, [sp, #128]
  4c27ac:	e1a00004 	mov	r0, r4
  4c27b0:	eb01cb0c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27b4:	e58d0084 	str	r0, [sp, #132]
  4c27b8:	e1a00004 	mov	r0, r4
  4c27bc:	eb01cb09 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27c0:	e58d0088 	str	r0, [sp, #136]
  4c27c4:	e1a00004 	mov	r0, r4
  4c27c8:	eb01cb06 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27cc:	e58d008c 	str	r0, [sp, #140]
  4c27d0:	e1a00004 	mov	r0, r4
  4c27d4:	eb01cb03 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27d8:	e58d0090 	str	r0, [sp, #144]
  4c27dc:	e1a00004 	mov	r0, r4
  4c27e0:	eb01cb00 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27e4:	e58d0094 	str	r0, [sp, #148]
  4c27e8:	e1a00004 	mov	r0, r4
  4c27ec:	eb01cafd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27f0:	e58d0098 	str	r0, [sp, #152]
  4c27f4:	e1a00004 	mov	r0, r4
  4c27f8:	eb01cafa 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4c27fc:	e1a01007 	mov	r1, r7
  4c2800:	e58d009c 	str	r0, [sp, #156]
  4c2804:	e1a00006 	mov	r0, r6
  4c2808:	eb00000c 	bl	4c2840 <_ZN9SpawnZone10NewAndLoadERKN7Structs9SpawnZoneEb>
  4c280c:	e1a04000 	mov	r4, r0
  4c2810:	e59d006c 	ldr	r0, [sp, #108]
  4c2814:	e3500000 	cmp	r0, #0	; 0x0
  4c2818:	0a000001 	beq	4c2824 <_ZN9SpawnZone10NewAndLoadER10DataStreamb+0x15c>
  4c281c:	e3a01000 	mov	r1, #0	; 0x0
  4c2820:	ebfb26d6 	bl	38c380 <_Z10CustomFreePvi>
  4c2824:	e1a00006 	mov	r0, r6
  4c2828:	ebff3a0d 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4c282c:	e1a00004 	mov	r0, r4
  4c2830:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  4c2834:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4c2838:	009c2dd4 	.word	0x009c2dd4
  4c283c:	000041b8 	.word	0x000041b8
