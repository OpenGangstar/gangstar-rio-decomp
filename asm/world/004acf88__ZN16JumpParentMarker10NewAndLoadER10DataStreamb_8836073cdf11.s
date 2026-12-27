/* _ZN16JumpParentMarker10NewAndLoadER10DataStreamb
 * JumpParentMarker::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31357
 * Address: 0x004acf88  Size: 0x1cc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31357
 * Status: analysis listing
 */

004acf88 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb>:
  4acf88:	e59f31bc 	ldr	r3, [pc, #444]	; 4ad14c <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x1c4>
  4acf8c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4acf90:	e59f51b8 	ldr	r5, [pc, #440]	; 4ad150 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x1c8>
  4acf94:	e08f3003 	add	r3, pc, r3
  4acf98:	e24dd094 	sub	sp, sp, #148	; 0x94
  4acf9c:	e1a04000 	mov	r4, r0
  4acfa0:	e28d7004 	add	r7, sp, #4	; 0x4
  4acfa4:	e7935005 	ldr	r5, [r3, r5]
  4acfa8:	e1a00007 	mov	r0, r7
  4acfac:	e1a08001 	mov	r8, r1
  4acfb0:	e1a01004 	mov	r1, r4
  4acfb4:	e3a06000 	mov	r6, #0	; 0x0
  4acfb8:	e285a00c 	add	sl, r5, #12	; 0xc
  4acfbc:	e58da008 	str	sl, [sp, #8]
  4acfc0:	e58da02c 	str	sl, [sp, #44]
  4acfc4:	e58da034 	str	sl, [sp, #52]
  4acfc8:	e58da038 	str	sl, [sp, #56]
  4acfcc:	e58d6010 	str	r6, [sp, #16]
  4acfd0:	e58d6014 	str	r6, [sp, #20]
  4acfd4:	e58d6018 	str	r6, [sp, #24]
  4acfd8:	e58d6068 	str	r6, [sp, #104]
  4acfdc:	e58d606c 	str	r6, [sp, #108]
  4acfe0:	e58d6070 	str	r6, [sp, #112]
  4acfe4:	ebfdcad4 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4acfe8:	e1a00004 	mov	r0, r4
  4acfec:	eb0220fd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4acff0:	e28d2090 	add	r2, sp, #144	; 0x90
  4acff4:	e522a004 	str	sl, [r2, #-4]!
  4acff8:	e1a01000 	mov	r1, r0
  4acffc:	e2870064 	add	r0, r7, #100	; 0x64
  4ad000:	ebfd21e7 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  4ad004:	e59da08c 	ldr	sl, [sp, #140]
  4ad008:	e24aa00c 	sub	sl, sl, #12	; 0xc
  4ad00c:	e15a0005 	cmp	sl, r5
  4ad010:	1a000044 	bne	4ad128 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x1a0>
  4ad014:	e59d3068 	ldr	r3, [sp, #104]
  4ad018:	e59d206c 	ldr	r2, [sp, #108]
  4ad01c:	e0632002 	rsb	r2, r3, r2
  4ad020:	e1b02122 	lsrs	r2, r2, #2
  4ad024:	0a00000b 	beq	4ad058 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0xd0>
  4ad028:	e3a01000 	mov	r1, #0	; 0x0
  4ad02c:	e1a06001 	mov	r6, r1
  4ad030:	e0831101 	add	r1, r3, r1, lsl #2
  4ad034:	e1a00004 	mov	r0, r4
  4ad038:	eb022185 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4ad03c:	e59d3068 	ldr	r3, [sp, #104]
  4ad040:	e59d206c 	ldr	r2, [sp, #108]
  4ad044:	e2866001 	add	r6, r6, #1	; 0x1
  4ad048:	e1a01006 	mov	r1, r6
  4ad04c:	e0632002 	rsb	r2, r3, r2
  4ad050:	e1560142 	cmp	r6, r2, asr #2
  4ad054:	3afffff5 	bcc	4ad030 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0xa8>
  4ad058:	e1a00004 	mov	r0, r4
  4ad05c:	eb0220e1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ad060:	e58d0074 	str	r0, [sp, #116]
  4ad064:	e1a00004 	mov	r0, r4
  4ad068:	eb0220de 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ad06c:	e58d0078 	str	r0, [sp, #120]
  4ad070:	e1a00004 	mov	r0, r4
  4ad074:	eb0220db 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ad078:	e58d007c 	str	r0, [sp, #124]
  4ad07c:	e1a00004 	mov	r0, r4
  4ad080:	eb0220d8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ad084:	e58d0080 	str	r0, [sp, #128]
  4ad088:	e1a00004 	mov	r0, r4
  4ad08c:	eb0220d5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ad090:	e58d0084 	str	r0, [sp, #132]
  4ad094:	e1a00004 	mov	r0, r4
  4ad098:	eb0220d2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4ad09c:	e1a01008 	mov	r1, r8
  4ad0a0:	e58d0088 	str	r0, [sp, #136]
  4ad0a4:	e1a00007 	mov	r0, r7
  4ad0a8:	eb000029 	bl	4ad154 <_ZN16JumpParentMarker10NewAndLoadERKN7Structs16JumpParentMarkerEb>
  4ad0ac:	e59d4068 	ldr	r4, [sp, #104]
  4ad0b0:	e59d806c 	ldr	r8, [sp, #108]
  4ad0b4:	e1540008 	cmp	r4, r8
  4ad0b8:	e1a0a000 	mov	sl, r0
  4ad0bc:	0a000006 	beq	4ad0dc <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x154>
  4ad0c0:	e4946004 	ldr	r6, [r4], #4
  4ad0c4:	e246600c 	sub	r6, r6, #12	; 0xc
  4ad0c8:	e1550006 	cmp	r5, r6
  4ad0cc:	1a00000c 	bne	4ad104 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x17c>
  4ad0d0:	e1580004 	cmp	r8, r4
  4ad0d4:	1afffff9 	bne	4ad0c0 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x138>
  4ad0d8:	e59d8068 	ldr	r8, [sp, #104]
  4ad0dc:	e3580000 	cmp	r8, #0	; 0x0
  4ad0e0:	0a000002 	beq	4ad0f0 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x168>
  4ad0e4:	e1a00008 	mov	r0, r8
  4ad0e8:	e3a01000 	mov	r1, #0	; 0x0
  4ad0ec:	ebfb7ca3 	bl	38c380 <_Z10CustomFreePvi>
  4ad0f0:	e1a00007 	mov	r0, r7
  4ad0f4:	ebff8fda 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4ad0f8:	e1a0000a 	mov	r0, sl
  4ad0fc:	e28dd094 	add	sp, sp, #148	; 0x94
  4ad100:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4ad104:	e3e01000 	mvn	r1, #0	; 0x0
  4ad108:	e2860008 	add	r0, r6, #8	; 0x8
  4ad10c:	eb1f5b73 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ad110:	e3500000 	cmp	r0, #0	; 0x0
  4ad114:	caffffed 	bgt	4ad0d0 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x148>
  4ad118:	e1a00006 	mov	r0, r6
  4ad11c:	e3a01000 	mov	r1, #0	; 0x0
  4ad120:	ebfb7c96 	bl	38c380 <_Z10CustomFreePvi>
  4ad124:	eaffffe9 	b	4ad0d0 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x148>
  4ad128:	e28a0008 	add	r0, sl, #8	; 0x8
  4ad12c:	e3e01000 	mvn	r1, #0	; 0x0
  4ad130:	eb1f5b6a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ad134:	e1500006 	cmp	r0, r6
  4ad138:	caffffb5 	bgt	4ad014 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x8c>
  4ad13c:	e1a0000a 	mov	r0, sl
  4ad140:	e1a01006 	mov	r1, r6
  4ad144:	ebfb7c8d 	bl	38c380 <_Z10CustomFreePvi>
  4ad148:	eaffffb1 	b	4ad014 <_ZN16JumpParentMarker10NewAndLoadER10DataStreamb+0x8c>
  4ad14c:	009d8510 	.word	0x009d8510
  4ad150:	000041b8 	.word	0x000041b8
