/* _ZN12ParentMarker10NewAndLoadER10DataStreamb
 * ParentMarker::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26483
 * Address: 0x004abf08  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 26483
 * Status: analysis listing
 */

004abf08 <_ZN12ParentMarker10NewAndLoadER10DataStreamb>:
  4abf08:	e59f3174 	ldr	r3, [pc, #372]	; 4ac084 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x17c>
  4abf0c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4abf10:	e59f5170 	ldr	r5, [pc, #368]	; 4ac088 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x180>
  4abf14:	e08f3003 	add	r3, pc, r3
  4abf18:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  4abf1c:	e1a04000 	mov	r4, r0
  4abf20:	e28d7004 	add	r7, sp, #4	; 0x4
  4abf24:	e7935005 	ldr	r5, [r3, r5]
  4abf28:	e1a00007 	mov	r0, r7
  4abf2c:	e1a08001 	mov	r8, r1
  4abf30:	e1a01004 	mov	r1, r4
  4abf34:	e3a06000 	mov	r6, #0	; 0x0
  4abf38:	e285a00c 	add	sl, r5, #12	; 0xc
  4abf3c:	e58da008 	str	sl, [sp, #8]
  4abf40:	e58da02c 	str	sl, [sp, #44]
  4abf44:	e58da034 	str	sl, [sp, #52]
  4abf48:	e58da038 	str	sl, [sp, #56]
  4abf4c:	e58d6010 	str	r6, [sp, #16]
  4abf50:	e58d6014 	str	r6, [sp, #20]
  4abf54:	e58d6018 	str	r6, [sp, #24]
  4abf58:	e58d6068 	str	r6, [sp, #104]
  4abf5c:	e58d606c 	str	r6, [sp, #108]
  4abf60:	e58d6070 	str	r6, [sp, #112]
  4abf64:	ebfdcef4 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4abf68:	e1a00004 	mov	r0, r4
  4abf6c:	eb02251d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4abf70:	e28d2078 	add	r2, sp, #120	; 0x78
  4abf74:	e522a004 	str	sl, [r2, #-4]!
  4abf78:	e1a01000 	mov	r1, r0
  4abf7c:	e2870064 	add	r0, r7, #100	; 0x64
  4abf80:	ebfd2607 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  4abf84:	e59da074 	ldr	sl, [sp, #116]
  4abf88:	e24aa00c 	sub	sl, sl, #12	; 0xc
  4abf8c:	e15a0005 	cmp	sl, r5
  4abf90:	1a000032 	bne	4ac060 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x158>
  4abf94:	e59d3068 	ldr	r3, [sp, #104]
  4abf98:	e59d206c 	ldr	r2, [sp, #108]
  4abf9c:	e0632002 	rsb	r2, r3, r2
  4abfa0:	e1b02122 	lsrs	r2, r2, #2
  4abfa4:	0a00000b 	beq	4abfd8 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0xd0>
  4abfa8:	e3a01000 	mov	r1, #0	; 0x0
  4abfac:	e1a06001 	mov	r6, r1
  4abfb0:	e0831101 	add	r1, r3, r1, lsl #2
  4abfb4:	e1a00004 	mov	r0, r4
  4abfb8:	eb0225a5 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4abfbc:	e59d3068 	ldr	r3, [sp, #104]
  4abfc0:	e59d206c 	ldr	r2, [sp, #108]
  4abfc4:	e2866001 	add	r6, r6, #1	; 0x1
  4abfc8:	e1a01006 	mov	r1, r6
  4abfcc:	e0632002 	rsb	r2, r3, r2
  4abfd0:	e1560142 	cmp	r6, r2, asr #2
  4abfd4:	3afffff5 	bcc	4abfb0 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0xa8>
  4abfd8:	e1a01008 	mov	r1, r8
  4abfdc:	e1a00007 	mov	r0, r7
  4abfe0:	eb000029 	bl	4ac08c <_ZN12ParentMarker10NewAndLoadERKN7Structs12ParentMarkerEb>
  4abfe4:	e59d4068 	ldr	r4, [sp, #104]
  4abfe8:	e59d806c 	ldr	r8, [sp, #108]
  4abfec:	e1540008 	cmp	r4, r8
  4abff0:	e1a0a000 	mov	sl, r0
  4abff4:	0a000006 	beq	4ac014 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x10c>
  4abff8:	e4946004 	ldr	r6, [r4], #4
  4abffc:	e246600c 	sub	r6, r6, #12	; 0xc
  4ac000:	e1550006 	cmp	r5, r6
  4ac004:	1a00000c 	bne	4ac03c <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x134>
  4ac008:	e1580004 	cmp	r8, r4
  4ac00c:	1afffff9 	bne	4abff8 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0xf0>
  4ac010:	e59d8068 	ldr	r8, [sp, #104]
  4ac014:	e3580000 	cmp	r8, #0	; 0x0
  4ac018:	0a000002 	beq	4ac028 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x120>
  4ac01c:	e1a00008 	mov	r0, r8
  4ac020:	e3a01000 	mov	r1, #0	; 0x0
  4ac024:	ebfb80d5 	bl	38c380 <_Z10CustomFreePvi>
  4ac028:	e1a00007 	mov	r0, r7
  4ac02c:	ebff940c 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4ac030:	e1a0000a 	mov	r0, sl
  4ac034:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4ac038:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4ac03c:	e3e01000 	mvn	r1, #0	; 0x0
  4ac040:	e2860008 	add	r0, r6, #8	; 0x8
  4ac044:	eb1f5fa5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ac048:	e3500000 	cmp	r0, #0	; 0x0
  4ac04c:	caffffed 	bgt	4ac008 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x100>
  4ac050:	e1a00006 	mov	r0, r6
  4ac054:	e3a01000 	mov	r1, #0	; 0x0
  4ac058:	ebfb80c8 	bl	38c380 <_Z10CustomFreePvi>
  4ac05c:	eaffffe9 	b	4ac008 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x100>
  4ac060:	e28a0008 	add	r0, sl, #8	; 0x8
  4ac064:	e3e01000 	mvn	r1, #0	; 0x0
  4ac068:	eb1f5f9c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ac06c:	e1500006 	cmp	r0, r6
  4ac070:	caffffc7 	bgt	4abf94 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x8c>
  4ac074:	e1a0000a 	mov	r0, sl
  4ac078:	e1a01006 	mov	r1, r6
  4ac07c:	ebfb80bf 	bl	38c380 <_Z10CustomFreePvi>
  4ac080:	eaffffc3 	b	4abf94 <_ZN12ParentMarker10NewAndLoadER10DataStreamb+0x8c>
  4ac084:	009d9590 	.word	0x009d9590
  4ac088:	000041b8 	.word	0x000041b8
