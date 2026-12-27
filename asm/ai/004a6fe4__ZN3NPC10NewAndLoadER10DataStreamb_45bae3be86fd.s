/* _ZN3NPC10NewAndLoadER10DataStreamb
 * NPC::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31691
 * Address: 0x004a6fe4  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31691
 * Status: analysis listing
 */

004a6fe4 <_ZN3NPC10NewAndLoadER10DataStreamb>:
  4a6fe4:	e59f30e4 	ldr	r3, [pc, #228]	; 4a70d0 <_ZN3NPC10NewAndLoadER10DataStreamb+0xec>
  4a6fe8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a6fec:	e59f50e0 	ldr	r5, [pc, #224]	; 4a70d4 <_ZN3NPC10NewAndLoadER10DataStreamb+0xf0>
  4a6ff0:	e08f3003 	add	r3, pc, r3
  4a6ff4:	e24ddc01 	sub	sp, sp, #256	; 0x100
  4a6ff8:	e28d6004 	add	r6, sp, #4	; 0x4
  4a6ffc:	e1a07001 	mov	r7, r1
  4a7000:	e7935005 	ldr	r5, [r3, r5]
  4a7004:	e1a01000 	mov	r1, r0
  4a7008:	e1a00006 	mov	r0, r6
  4a700c:	e3a04000 	mov	r4, #0	; 0x0
  4a7010:	e58d4010 	str	r4, [sp, #16]
  4a7014:	e285300c 	add	r3, r5, #12	; 0xc
  4a7018:	e58d4014 	str	r4, [sp, #20]
  4a701c:	e58d3098 	str	r3, [sp, #152]
  4a7020:	e58d3008 	str	r3, [sp, #8]
  4a7024:	e58d302c 	str	r3, [sp, #44]
  4a7028:	e58d3034 	str	r3, [sp, #52]
  4a702c:	e58d3038 	str	r3, [sp, #56]
  4a7030:	e58d4018 	str	r4, [sp, #24]
  4a7034:	e58d4078 	str	r4, [sp, #120]
  4a7038:	e58d407c 	str	r4, [sp, #124]
  4a703c:	e58d4080 	str	r4, [sp, #128]
  4a7040:	e58d4084 	str	r4, [sp, #132]
  4a7044:	e58d4088 	str	r4, [sp, #136]
  4a7048:	e58d408c 	str	r4, [sp, #140]
  4a704c:	ebffff45 	bl	4a6d68 <_ZN7Structs3NPC4ReadER10DataStream>
  4a7050:	e1a01007 	mov	r1, r7
  4a7054:	e1a00006 	mov	r0, r6
  4a7058:	eb00001e 	bl	4a70d8 <_ZN3NPC10NewAndLoadERKN7Structs3NPCEb>
  4a705c:	e59d7098 	ldr	r7, [sp, #152]
  4a7060:	e247700c 	sub	r7, r7, #12	; 0xc
  4a7064:	e1570005 	cmp	r7, r5
  4a7068:	e1a08000 	mov	r8, r0
  4a706c:	1a00000e 	bne	4a70ac <_ZN3NPC10NewAndLoadER10DataStreamb+0xc8>
  4a7070:	e59d0084 	ldr	r0, [sp, #132]
  4a7074:	e3500000 	cmp	r0, #0	; 0x0
  4a7078:	0a000001 	beq	4a7084 <_ZN3NPC10NewAndLoadER10DataStreamb+0xa0>
  4a707c:	e3a01000 	mov	r1, #0	; 0x0
  4a7080:	ebfb94be 	bl	38c380 <_Z10CustomFreePvi>
  4a7084:	e59d0078 	ldr	r0, [sp, #120]
  4a7088:	e3500000 	cmp	r0, #0	; 0x0
  4a708c:	0a000001 	beq	4a7098 <_ZN3NPC10NewAndLoadER10DataStreamb+0xb4>
  4a7090:	e3a01000 	mov	r1, #0	; 0x0
  4a7094:	ebfb94b9 	bl	38c380 <_Z10CustomFreePvi>
  4a7098:	e1a00006 	mov	r0, r6
  4a709c:	ebffa7f0 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  4a70a0:	e1a00008 	mov	r0, r8
  4a70a4:	e28ddc01 	add	sp, sp, #256	; 0x100
  4a70a8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a70ac:	e2870008 	add	r0, r7, #8	; 0x8
  4a70b0:	e3e01000 	mvn	r1, #0	; 0x0
  4a70b4:	eb1f7389 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4a70b8:	e1500004 	cmp	r0, r4
  4a70bc:	caffffeb 	bgt	4a7070 <_ZN3NPC10NewAndLoadER10DataStreamb+0x8c>
  4a70c0:	e1a00007 	mov	r0, r7
  4a70c4:	e1a01004 	mov	r1, r4
  4a70c8:	ebfb94ac 	bl	38c380 <_Z10CustomFreePvi>
  4a70cc:	eaffffe7 	b	4a7070 <_ZN3NPC10NewAndLoadER10DataStreamb+0x8c>
  4a70d0:	009de4b4 	.word	0x009de4b4
  4a70d4:	000041b8 	.word	0x000041b8
