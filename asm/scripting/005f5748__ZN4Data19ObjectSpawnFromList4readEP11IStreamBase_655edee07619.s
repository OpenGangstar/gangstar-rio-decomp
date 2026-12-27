/* _ZN4Data19ObjectSpawnFromList4readEP11IStreamBase
 * Data::ObjectSpawnFromList::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2248
 * Address: 0x005f5748  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSpawnFromList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2248
 * Status: analysis listing
 */

005f5748 <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase>:
  5f5748:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f574c:	e1a06001 	mov	r6, r1
  5f5750:	e24dd010 	sub	sp, sp, #16	; 0x10
  5f5754:	e2801004 	add	r1, r0, #4	; 0x4
  5f5758:	e3a03000 	mov	r3, #0	; 0x0
  5f575c:	e1a05000 	mov	r5, r0
  5f5760:	e596c000 	ldr	ip, [r6]
  5f5764:	e1a00006 	mov	r0, r6
  5f5768:	e3a02004 	mov	r2, #4	; 0x4
  5f576c:	e1a0e00f 	mov	lr, pc
  5f5770:	e59cf014 	ldr	pc, [ip, #20]
  5f5774:	e3a03001 	mov	r3, #1	; 0x1
  5f5778:	e3530000 	cmp	r3, #0	; 0x0
  5f577c:	e58d3004 	str	r3, [sp, #4]
  5f5780:	1a00000f 	bne	5f57c4 <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x7c>
  5f5784:	e2853005 	add	r3, r5, #5	; 0x5
  5f5788:	e2852006 	add	r2, r5, #6	; 0x6
  5f578c:	e5d20001 	ldrb	r0, [r2, #1]
  5f5790:	e1530002 	cmp	r3, r2
  5f5794:	e5531001 	ldrb	r1, [r3, #-1]
  5f5798:	e0201001 	eor	r1, r0, r1
  5f579c:	e5431001 	strb	r1, [r3, #-1]
  5f57a0:	e5d20001 	ldrb	r0, [r2, #1]
  5f57a4:	e0211000 	eor	r1, r1, r0
  5f57a8:	e5c21001 	strb	r1, [r2, #1]
  5f57ac:	e5530001 	ldrb	r0, [r3, #-1]
  5f57b0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f57b4:	e0211000 	eor	r1, r1, r0
  5f57b8:	e5431001 	strb	r1, [r3, #-1]
  5f57bc:	e2833001 	add	r3, r3, #1	; 0x1
  5f57c0:	3afffff1 	bcc	5f578c <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x44>
  5f57c4:	e28d700c 	add	r7, sp, #12	; 0xc
  5f57c8:	e596c000 	ldr	ip, [r6]
  5f57cc:	e3a02004 	mov	r2, #4	; 0x4
  5f57d0:	e3a03000 	mov	r3, #0	; 0x0
  5f57d4:	e1a01007 	mov	r1, r7
  5f57d8:	e1a00006 	mov	r0, r6
  5f57dc:	e1a0e00f 	mov	lr, pc
  5f57e0:	e59cf014 	ldr	pc, [ip, #20]
  5f57e4:	e2854008 	add	r4, r5, #8	; 0x8
  5f57e8:	e1a00007 	mov	r0, r7
  5f57ec:	e285700c 	add	r7, r5, #12	; 0xc
  5f57f0:	eb00826a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f57f4:	e59d100c 	ldr	r1, [sp, #12]
  5f57f8:	e1a00004 	mov	r0, r4
  5f57fc:	ebfd4c49 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5800:	e1a00004 	mov	r0, r4
  5f5804:	eb0089b6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5808:	e59d200c 	ldr	r2, [sp, #12]
  5f580c:	e3a03000 	mov	r3, #0	; 0x0
  5f5810:	e1a01000 	mov	r1, r0
  5f5814:	e1a00006 	mov	r0, r6
  5f5818:	ebf66700 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f581c:	e3a02004 	mov	r2, #4	; 0x4
  5f5820:	e3a03000 	mov	r3, #0	; 0x0
  5f5824:	e596c000 	ldr	ip, [r6]
  5f5828:	e1a00006 	mov	r0, r6
  5f582c:	e1a01007 	mov	r1, r7
  5f5830:	e1a0e00f 	mov	lr, pc
  5f5834:	e59cf014 	ldr	pc, [ip, #20]
  5f5838:	e1a00007 	mov	r0, r7
  5f583c:	eb008257 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5840:	e5950010 	ldr	r0, [r5, #16]
  5f5844:	e3500000 	cmp	r0, #0	; 0x0
  5f5848:	0a000000 	beq	5f5850 <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x108>
  5f584c:	ebf65b86 	bl	38c66c <_ZdaPv>
  5f5850:	e595000c 	ldr	r0, [r5, #12]
  5f5854:	e3a03002 	mov	r3, #2	; 0x2
  5f5858:	e59f1108 	ldr	r1, [pc, #264]	; 5f5968 <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x220>
  5f585c:	e3002b03 	movw	r2, #2819	; 0xb03
  5f5860:	e1a00310 	lsl	r0, r0, r3
  5f5864:	e08f1001 	add	r1, pc, r1
  5f5868:	ebf65a8f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5f586c:	e595300c 	ldr	r3, [r5, #12]
  5f5870:	e3530000 	cmp	r3, #0	; 0x0
  5f5874:	e5850010 	str	r0, [r5, #16]
  5f5878:	0a000023 	beq	5f590c <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x1c4>
  5f587c:	e3a04000 	mov	r4, #0	; 0x0
  5f5880:	e3a08001 	mov	r8, #1	; 0x1
  5f5884:	e1a07104 	lsl	r7, r4, #2
  5f5888:	e3a03000 	mov	r3, #0	; 0x0
  5f588c:	e0801007 	add	r1, r0, r7
  5f5890:	e596c000 	ldr	ip, [r6]
  5f5894:	e1a00006 	mov	r0, r6
  5f5898:	e3a02004 	mov	r2, #4	; 0x4
  5f589c:	e1a0e00f 	mov	lr, pc
  5f58a0:	e59cf014 	ldr	pc, [ip, #20]
  5f58a4:	e3580000 	cmp	r8, #0	; 0x0
  5f58a8:	e58d8004 	str	r8, [sp, #4]
  5f58ac:	e5953010 	ldr	r3, [r5, #16]
  5f58b0:	1a000010 	bne	5f58f8 <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x1b0>
  5f58b4:	e0837007 	add	r7, r3, r7
  5f58b8:	e2873002 	add	r3, r7, #2	; 0x2
  5f58bc:	e2877001 	add	r7, r7, #1	; 0x1
  5f58c0:	e5d31001 	ldrb	r1, [r3, #1]
  5f58c4:	e1570003 	cmp	r7, r3
  5f58c8:	e5572001 	ldrb	r2, [r7, #-1]
  5f58cc:	e0212002 	eor	r2, r1, r2
  5f58d0:	e5472001 	strb	r2, [r7, #-1]
  5f58d4:	e5d31001 	ldrb	r1, [r3, #1]
  5f58d8:	e0222001 	eor	r2, r2, r1
  5f58dc:	e5c32001 	strb	r2, [r3, #1]
  5f58e0:	e5571001 	ldrb	r1, [r7, #-1]
  5f58e4:	e2433001 	sub	r3, r3, #1	; 0x1
  5f58e8:	e0222001 	eor	r2, r2, r1
  5f58ec:	e5472001 	strb	r2, [r7, #-1]
  5f58f0:	e2877001 	add	r7, r7, #1	; 0x1
  5f58f4:	3afffff1 	bcc	5f58c0 <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x178>
  5f58f8:	e595300c 	ldr	r3, [r5, #12]
  5f58fc:	e2844001 	add	r4, r4, #1	; 0x1
  5f5900:	e1530004 	cmp	r3, r4
  5f5904:	85950010 	ldrhi	r0, [r5, #16]
  5f5908:	8affffdd 	bhi	5f5884 <_ZN4Data19ObjectSpawnFromList4readEP11IStreamBase+0x13c>
  5f590c:	e28d4008 	add	r4, sp, #8	; 0x8
  5f5910:	e3a02004 	mov	r2, #4	; 0x4
  5f5914:	e3a03000 	mov	r3, #0	; 0x0
  5f5918:	e596c000 	ldr	ip, [r6]
  5f591c:	e1a00006 	mov	r0, r6
  5f5920:	e1a01004 	mov	r1, r4
  5f5924:	e1a0e00f 	mov	lr, pc
  5f5928:	e59cf014 	ldr	pc, [ip, #20]
  5f592c:	e2855014 	add	r5, r5, #20	; 0x14
  5f5930:	e1a00004 	mov	r0, r4
  5f5934:	eb008219 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f5938:	e59d1008 	ldr	r1, [sp, #8]
  5f593c:	e1a00005 	mov	r0, r5
  5f5940:	ebfd4bf8 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5944:	e1a00005 	mov	r0, r5
  5f5948:	eb008965 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f594c:	e59d2008 	ldr	r2, [sp, #8]
  5f5950:	e3a03000 	mov	r3, #0	; 0x0
  5f5954:	e1a01000 	mov	r1, r0
  5f5958:	e1a00006 	mov	r0, r6
  5f595c:	ebf666af 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5960:	e28dd010 	add	sp, sp, #16	; 0x10
  5f5964:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5f5968:	0075db3c 	.word	0x0075db3c
