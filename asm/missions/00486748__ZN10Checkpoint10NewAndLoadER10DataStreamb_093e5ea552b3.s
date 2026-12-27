/* _ZN10Checkpoint10NewAndLoadER10DataStreamb
 * Checkpoint::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31275
 * Address: 0x00486748  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31275
 * Status: analysis listing
 */

00486748 <_ZN10Checkpoint10NewAndLoadER10DataStreamb>:
  486748:	e59f20c4 	ldr	r2, [pc, #196]	; 486814 <_ZN10Checkpoint10NewAndLoadER10DataStreamb+0xcc>
  48674c:	e59f30c4 	ldr	r3, [pc, #196]	; 486818 <_ZN10Checkpoint10NewAndLoadER10DataStreamb+0xd0>
  486750:	e08f2002 	add	r2, pc, r2
  486754:	e92d4070 	push	{r4, r5, r6, lr}
  486758:	e24dd080 	sub	sp, sp, #128	; 0x80
  48675c:	e1a04000 	mov	r4, r0
  486760:	e28d5004 	add	r5, sp, #4	; 0x4
  486764:	e7923003 	ldr	r3, [r2, r3]
  486768:	e1a06001 	mov	r6, r1
  48676c:	e1a00005 	mov	r0, r5
  486770:	e1a01004 	mov	r1, r4
  486774:	e283300c 	add	r3, r3, #12	; 0xc
  486778:	e3a02000 	mov	r2, #0	; 0x0
  48677c:	e58d3038 	str	r3, [sp, #56]
  486780:	e58d2018 	str	r2, [sp, #24]
  486784:	e58d3008 	str	r3, [sp, #8]
  486788:	e58d2010 	str	r2, [sp, #16]
  48678c:	e58d2014 	str	r2, [sp, #20]
  486790:	e58d302c 	str	r3, [sp, #44]
  486794:	e58d3034 	str	r3, [sp, #52]
  486798:	ebfe64e7 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  48679c:	e1a00004 	mov	r0, r4
  4867a0:	eb02bb10 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4867a4:	e58d0068 	str	r0, [sp, #104]
  4867a8:	e1a00004 	mov	r0, r4
  4867ac:	eb02bb0d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4867b0:	e58d006c 	str	r0, [sp, #108]
  4867b4:	e1a00004 	mov	r0, r4
  4867b8:	eb02bae5 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4867bc:	e5cd0070 	strb	r0, [sp, #112]
  4867c0:	e1a00004 	mov	r0, r4
  4867c4:	eb02bae2 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4867c8:	e5cd0071 	strb	r0, [sp, #113]
  4867cc:	e1a00004 	mov	r0, r4
  4867d0:	eb02bb04 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4867d4:	e58d0074 	str	r0, [sp, #116]
  4867d8:	e1a00004 	mov	r0, r4
  4867dc:	eb02bb01 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4867e0:	e58d0078 	str	r0, [sp, #120]
  4867e4:	e1a00004 	mov	r0, r4
  4867e8:	eb02bad9 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4867ec:	e1a01006 	mov	r1, r6
  4867f0:	e5cd007c 	strb	r0, [sp, #124]
  4867f4:	e1a00005 	mov	r0, r5
  4867f8:	eb000007 	bl	48681c <_ZN10Checkpoint10NewAndLoadERKN7Structs10CheckpointEb>
  4867fc:	e1a04000 	mov	r4, r0
  486800:	e1a00005 	mov	r0, r5
  486804:	eb002a16 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  486808:	e1a00004 	mov	r0, r4
  48680c:	e28dd080 	add	sp, sp, #128	; 0x80
  486810:	e8bd8070 	pop	{r4, r5, r6, pc}
  486814:	009fed54 	.word	0x009fed54
  486818:	000041b8 	.word	0x000041b8
