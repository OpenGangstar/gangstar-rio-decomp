/* _ZN3GPSC1Ev
 * GPS::GPS()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10726
 * Address: 0x0042b010  Size: 0x7a4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 10726
 * Status: analysis listing
 */

0042b010 <_ZN3GPSC1Ev>:
  42b010:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  42b014:	eddf7aed 	flds	s15, [pc, #948]
  42b018:	edc07a0d 	fsts	s15, [r0, #52]
  42b01c:	edc07a02 	fsts	s15, [r0, #8]
  42b020:	edc07a03 	fsts	s15, [r0, #12]
  42b024:	edc07a04 	fsts	s15, [r0, #16]
  42b028:	edc07a05 	fsts	s15, [r0, #20]
  42b02c:	edc07a06 	fsts	s15, [r0, #24]
  42b030:	edc07a07 	fsts	s15, [r0, #28]
  42b034:	edc07a08 	fsts	s15, [r0, #32]
  42b038:	edc07a09 	fsts	s15, [r0, #36]
  42b03c:	edc07a0a 	fsts	s15, [r0, #40]
  42b040:	edc07a0b 	fsts	s15, [r0, #44]
  42b044:	edc07a0c 	fsts	s15, [r0, #48]
  42b048:	eef77a08 	fconsts	s15, #120
  42b04c:	e3a05000 	mov	r5, #0	; 0x0
  42b050:	e1a03005 	mov	r3, r5
  42b054:	e3a07001 	mov	r7, #1	; 0x1
  42b058:	e7c73015 	bfi	r3, r5, #0, #8
  42b05c:	e5805000 	str	r5, [r0]
  42b060:	e7cf3415 	bfi	r3, r5, #8, #8
  42b064:	e5c05038 	strb	r5, [r0, #56]
  42b068:	e38338ff 	orr	r3, r3, #16711680	; 0xff0000
  42b06c:	e5c05039 	strb	r5, [r0, #57]
  42b070:	e5805040 	str	r5, [r0, #64]
  42b074:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  42b078:	e5c0703a 	strb	r7, [r0, #58]
  42b07c:	e3072abc 	movw	r2, #31420	; 0x7abc
  42b080:	e5c0703b 	strb	r7, [r0, #59]
  42b084:	e3402001 	movt	r2, #1	; 0x1
  42b088:	e5805044 	str	r5, [r0, #68]
  42b08c:	e24dd044 	sub	sp, sp, #68	; 0x44
  42b090:	e580504c 	str	r5, [r0, #76]
  42b094:	e1a04000 	mov	r4, r0
  42b098:	e5805050 	str	r5, [r0, #80]
  42b09c:	e5805054 	str	r5, [r0, #84]
  42b0a0:	e5805058 	str	r5, [r0, #88]
  42b0a4:	e580505c 	str	r5, [r0, #92]
  42b0a8:	e5805060 	str	r5, [r0, #96]
  42b0ac:	e5805064 	str	r5, [r0, #100]
  42b0b0:	e5805068 	str	r5, [r0, #104]
  42b0b4:	e580506c 	str	r5, [r0, #108]
  42b0b8:	e5805070 	str	r5, [r0, #112]
  42b0bc:	e5805074 	str	r5, [r0, #116]
  42b0c0:	e5805078 	str	r5, [r0, #120]
  42b0c4:	e580507c 	str	r5, [r0, #124]
  42b0c8:	e5805080 	str	r5, [r0, #128]
  42b0cc:	edc07a0f 	fsts	s15, [r0, #60]
  42b0d0:	e5803048 	str	r3, [r0, #72]
  42b0d4:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  42b0d8:	e58030d0 	str	r3, [r0, #208]
  42b0dc:	eddf7abc 	flds	s15, [pc, #752]
  42b0e0:	e59f32f8 	ldr	r3, [pc, #760]	; 42b3e0 <_ZN3GPSC1Ev+0x3d0>
  42b0e4:	edc07a32 	fsts	s15, [r0, #200]
  42b0e8:	e5805084 	str	r5, [r0, #132]
  42b0ec:	eddf7ab9 	flds	s15, [pc, #740]
  42b0f0:	e79f3003 	ldr	r3, [pc, r3]
  42b0f4:	edc07a33 	fsts	s15, [r0, #204]
  42b0f8:	e5805088 	str	r5, [r0, #136]
  42b0fc:	eddf7ab6 	flds	s15, [pc, #728]
  42b100:	e580508c 	str	r5, [r0, #140]
  42b104:	edc07a37 	fsts	s15, [r0, #220]
  42b108:	e5805090 	str	r5, [r0, #144]
  42b10c:	e5805094 	str	r5, [r0, #148]
  42b110:	e5805098 	str	r5, [r0, #152]
  42b114:	e580509c 	str	r5, [r0, #156]
  42b118:	e58050a0 	str	r5, [r0, #160]
  42b11c:	e58050a4 	str	r5, [r0, #164]
  42b120:	e58050a8 	str	r5, [r0, #168]
  42b124:	e58050ac 	str	r5, [r0, #172]
  42b128:	e58050b0 	str	r5, [r0, #176]
  42b12c:	e58050b4 	str	r5, [r0, #180]
  42b130:	e58050b8 	str	r5, [r0, #184]
  42b134:	e58050bc 	str	r5, [r0, #188]
  42b138:	e58050c0 	str	r5, [r0, #192]
  42b13c:	e58050c4 	str	r5, [r0, #196]
  42b140:	e58050d8 	str	r5, [r0, #216]
  42b144:	e5933000 	ldr	r3, [r3]
  42b148:	e7933002 	ldr	r3, [r3, r2]
  42b14c:	e593301c 	ldr	r3, [r3, #28]
  42b150:	e1a00003 	mov	r0, r3
  42b154:	e5933000 	ldr	r3, [r3]
  42b158:	e1a0e00f 	mov	lr, pc
  42b15c:	e593f010 	ldr	pc, [r3, #16]
  42b160:	e58400d4 	str	r0, [r4, #212]
  42b164:	ebfd9917 	bl	3915c8 <_Z14GetVideoDriverv>
  42b168:	e1a02005 	mov	r2, r5
  42b16c:	e3a03004 	mov	r3, #4	; 0x4
  42b170:	e1a06000 	mov	r6, r0
  42b174:	e28d003c 	add	r0, sp, #60	; 0x3c
  42b178:	e1a01006 	mov	r1, r6
  42b17c:	e596c000 	ldr	ip, [r6]
  42b180:	e58d5000 	str	r5, [sp]
  42b184:	e98d00a0 	stmib	sp, {r5, r7}
  42b188:	e1a0e00f 	mov	lr, pc
  42b18c:	e59cf058 	ldr	pc, [ip, #88]
  42b190:	e59d803c 	ldr	r8, [sp, #60]
  42b194:	e1580005 	cmp	r8, r5
  42b198:	0a000002 	beq	42b1a8 <_ZN3GPSC1Ev+0x198>
  42b19c:	e1a01007 	mov	r1, r7
  42b1a0:	e2880004 	add	r0, r8, #4	; 0x4
  42b1a4:	ebfd6ea5 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b1a8:	e59450b8 	ldr	r5, [r4, #184]
  42b1ac:	e58480b8 	str	r8, [r4, #184]
  42b1b0:	e3550000 	cmp	r5, #0	; 0x0
  42b1b4:	0a000004 	beq	42b1cc <_ZN3GPSC1Ev+0x1bc>
  42b1b8:	e2850004 	add	r0, r5, #4	; 0x4
  42b1bc:	e3a01001 	mov	r1, #1	; 0x1
  42b1c0:	ebfd6eac 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b1c4:	e3500000 	cmp	r0, #0	; 0x0
  42b1c8:	0a00012e 	beq	42b688 <_ZN3GPSC1Ev+0x678>
  42b1cc:	e59d503c 	ldr	r5, [sp, #60]
  42b1d0:	e3550000 	cmp	r5, #0	; 0x0
  42b1d4:	0a000004 	beq	42b1ec <_ZN3GPSC1Ev+0x1dc>
  42b1d8:	e2850004 	add	r0, r5, #4	; 0x4
  42b1dc:	e3a01001 	mov	r1, #1	; 0x1
  42b1e0:	ebfd6ea4 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b1e4:	e3500000 	cmp	r0, #0	; 0x0
  42b1e8:	0a00015f 	beq	42b76c <_ZN3GPSC1Ev+0x75c>
  42b1ec:	e3a03000 	mov	r3, #0	; 0x0
  42b1f0:	e596c000 	ldr	ip, [r6]
  42b1f4:	e1a02003 	mov	r2, r3
  42b1f8:	e58d3000 	str	r3, [sp]
  42b1fc:	e58d3004 	str	r3, [sp, #4]
  42b200:	e3a05001 	mov	r5, #1	; 0x1
  42b204:	e28d0038 	add	r0, sp, #56	; 0x38
  42b208:	e58d5008 	str	r5, [sp, #8]
  42b20c:	e1a01006 	mov	r1, r6
  42b210:	e3a03004 	mov	r3, #4	; 0x4
  42b214:	e1a0e00f 	mov	lr, pc
  42b218:	e59cf058 	ldr	pc, [ip, #88]
  42b21c:	e59d7038 	ldr	r7, [sp, #56]
  42b220:	e3570000 	cmp	r7, #0	; 0x0
  42b224:	0a000002 	beq	42b234 <_ZN3GPSC1Ev+0x224>
  42b228:	e1a01005 	mov	r1, r5
  42b22c:	e2870004 	add	r0, r7, #4	; 0x4
  42b230:	ebfd6e82 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b234:	e59450bc 	ldr	r5, [r4, #188]
  42b238:	e58470bc 	str	r7, [r4, #188]
  42b23c:	e3550000 	cmp	r5, #0	; 0x0
  42b240:	0a000004 	beq	42b258 <_ZN3GPSC1Ev+0x248>
  42b244:	e2850004 	add	r0, r5, #4	; 0x4
  42b248:	e3a01001 	mov	r1, #1	; 0x1
  42b24c:	ebfd6e89 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b250:	e3500000 	cmp	r0, #0	; 0x0
  42b254:	0a000102 	beq	42b664 <_ZN3GPSC1Ev+0x654>
  42b258:	e59d5038 	ldr	r5, [sp, #56]
  42b25c:	e3550000 	cmp	r5, #0	; 0x0
  42b260:	0a000004 	beq	42b278 <_ZN3GPSC1Ev+0x268>
  42b264:	e2850004 	add	r0, r5, #4	; 0x4
  42b268:	e3a01001 	mov	r1, #1	; 0x1
  42b26c:	ebfd6e81 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b270:	e3500000 	cmp	r0, #0	; 0x0
  42b274:	0a000133 	beq	42b748 <_ZN3GPSC1Ev+0x738>
  42b278:	e3a05001 	mov	r5, #1	; 0x1
  42b27c:	e596c000 	ldr	ip, [r6]
  42b280:	e3a03000 	mov	r3, #0	; 0x0
  42b284:	e98d0028 	stmib	sp, {r3, r5}
  42b288:	e28d0034 	add	r0, sp, #52	; 0x34
  42b28c:	e58d3000 	str	r3, [sp]
  42b290:	e1a01006 	mov	r1, r6
  42b294:	e1a02005 	mov	r2, r5
  42b298:	e3a03004 	mov	r3, #4	; 0x4
  42b29c:	e1a0e00f 	mov	lr, pc
  42b2a0:	e59cf058 	ldr	pc, [ip, #88]
  42b2a4:	e59d7034 	ldr	r7, [sp, #52]
  42b2a8:	e3570000 	cmp	r7, #0	; 0x0
  42b2ac:	0a000002 	beq	42b2bc <_ZN3GPSC1Ev+0x2ac>
  42b2b0:	e1a01005 	mov	r1, r5
  42b2b4:	e2870004 	add	r0, r7, #4	; 0x4
  42b2b8:	ebfd6e60 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b2bc:	e59450c0 	ldr	r5, [r4, #192]
  42b2c0:	e58470c0 	str	r7, [r4, #192]
  42b2c4:	e3550000 	cmp	r5, #0	; 0x0
  42b2c8:	0a000004 	beq	42b2e0 <_ZN3GPSC1Ev+0x2d0>
  42b2cc:	e2850004 	add	r0, r5, #4	; 0x4
  42b2d0:	e3a01001 	mov	r1, #1	; 0x1
  42b2d4:	ebfd6e67 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b2d8:	e3500000 	cmp	r0, #0	; 0x0
  42b2dc:	0a0000d7 	beq	42b640 <_ZN3GPSC1Ev+0x630>
  42b2e0:	e59d5034 	ldr	r5, [sp, #52]
  42b2e4:	e3550000 	cmp	r5, #0	; 0x0
  42b2e8:	0a000004 	beq	42b300 <_ZN3GPSC1Ev+0x2f0>
  42b2ec:	e2850004 	add	r0, r5, #4	; 0x4
  42b2f0:	e3a01001 	mov	r1, #1	; 0x1
  42b2f4:	ebfd6e5f 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b2f8:	e3500000 	cmp	r0, #0	; 0x0
  42b2fc:	0a000123 	beq	42b790 <_ZN3GPSC1Ev+0x780>
  42b300:	e28d0030 	add	r0, sp, #48	; 0x30
  42b304:	e3a01000 	mov	r1, #0	; 0x0
  42b308:	e3a02701 	mov	r2, #262144	; 0x40000
  42b30c:	eb0c4f90 	bl	73f154 <_ZN6glitch5video14CVertexStreams8allocateEhj>
  42b310:	e59d5030 	ldr	r5, [sp, #48]
  42b314:	e3550000 	cmp	r5, #0	; 0x0
  42b318:	0a000002 	beq	42b328 <_ZN3GPSC1Ev+0x318>
  42b31c:	e1a00005 	mov	r0, r5
  42b320:	e3a01001 	mov	r1, #1	; 0x1
  42b324:	ebfd6e45 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b328:	e59470c4 	ldr	r7, [r4, #196]
  42b32c:	e58450c4 	str	r5, [r4, #196]
  42b330:	e3570000 	cmp	r7, #0	; 0x0
  42b334:	0a000004 	beq	42b34c <_ZN3GPSC1Ev+0x33c>
  42b338:	e1a00007 	mov	r0, r7
  42b33c:	e3a01001 	mov	r1, #1	; 0x1
  42b340:	ebfd6e4c 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b344:	e3500000 	cmp	r0, #0	; 0x0
  42b348:	0a0000b7 	beq	42b62c <_ZN3GPSC1Ev+0x61c>
  42b34c:	e59d5030 	ldr	r5, [sp, #48]
  42b350:	e3550000 	cmp	r5, #0	; 0x0
  42b354:	0a000004 	beq	42b36c <_ZN3GPSC1Ev+0x35c>
  42b358:	e1a00005 	mov	r0, r5
  42b35c:	e3a01001 	mov	r1, #1	; 0x1
  42b360:	ebfd6e44 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b364:	e3500000 	cmp	r0, #0	; 0x0
  42b368:	0a00009e 	beq	42b5e8 <_ZN3GPSC1Ev+0x5d8>
  42b36c:	e594a0c4 	ldr	sl, [r4, #196]
  42b370:	e35a0000 	cmp	sl, #0	; 0x0
  42b374:	0a0000a2 	beq	42b604 <_ZN3GPSC1Ev+0x5f4>
  42b378:	e59470b8 	ldr	r7, [r4, #184]
  42b37c:	e3570000 	cmp	r7, #0	; 0x0
  42b380:	028a5014 	addeq	r5, sl, #20	; 0x14
  42b384:	0a000007 	beq	42b3a8 <_ZN3GPSC1Ev+0x398>
  42b388:	e2878004 	add	r8, r7, #4	; 0x4
  42b38c:	e3a01001 	mov	r1, #1	; 0x1
  42b390:	e1a00008 	mov	r0, r8
  42b394:	e28a5014 	add	r5, sl, #20	; 0x14
  42b398:	ebfd6e28 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b39c:	e1a00008 	mov	r0, r8
  42b3a0:	e3a01001 	mov	r1, #1	; 0x1
  42b3a4:	ebfd6e25 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b3a8:	e5958000 	ldr	r8, [r5]
  42b3ac:	e5857000 	str	r7, [r5]
  42b3b0:	e3580000 	cmp	r8, #0	; 0x0
  42b3b4:	0a000012 	beq	42b404 <_ZN3GPSC1Ev+0x3f4>
  42b3b8:	e2880004 	add	r0, r8, #4	; 0x4
  42b3bc:	e3a01001 	mov	r1, #1	; 0x1
  42b3c0:	ebfd6e2c 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b3c4:	e3500000 	cmp	r0, #0	; 0x0
  42b3c8:	0a00007d 	beq	42b5c4 <_ZN3GPSC1Ev+0x5b4>
  42b3cc:	ea00000c 	b	42b404 <_ZN3GPSC1Ev+0x3f4>
  42b3d0:	00000000 	.word	0x00000000
  42b3d4:	48afc800 	.word	0x48afc800
  42b3d8:	4b3aeb90 	.word	0x4b3aeb90
  42b3dc:	4b095440 	.word	0x4b095440
  42b3e0:	00a5eb94 	.word	0x00a5eb94
  42b3e4:	009014d8 	.word	0x009014d8
  42b3e8:	0090b0c4 	.word	0x0090b0c4
  42b3ec:	008fe780 	.word	0x008fe780
  42b3f0:	0090bc3c 	.word	0x0090bc3c
  42b3f4:	008fe7b4 	.word	0x008fe7b4
  42b3f8:	008fe664 	.word	0x008fe664
  42b3fc:	0090bb20 	.word	0x0090bb20
  42b400:	008fe698 	.word	0x008fe698
  42b404:	e3a01000 	mov	r1, #0	; 0x0
  42b408:	e3a0300c 	mov	r3, #12	; 0xc
  42b40c:	e5851004 	str	r1, [r5, #4]
  42b410:	e1a0000a 	mov	r0, sl
  42b414:	e1c530be 	strh	r3, [r5, #14]
  42b418:	e3a03006 	mov	r3, #6	; 0x6
  42b41c:	e1c530ba 	strh	r3, [r5, #10]
  42b420:	e3a03003 	mov	r3, #3	; 0x3
  42b424:	e1c530bc 	strh	r3, [r5, #12]
  42b428:	eb0c5225 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  42b42c:	e3570000 	cmp	r7, #0	; 0x0
  42b430:	0a000004 	beq	42b448 <_ZN3GPSC1Ev+0x438>
  42b434:	e2870004 	add	r0, r7, #4	; 0x4
  42b438:	e3a01001 	mov	r1, #1	; 0x1
  42b43c:	ebfd6e0d 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b440:	e3500000 	cmp	r0, #0	; 0x0
  42b444:	0a0000aa 	beq	42b6f4 <_ZN3GPSC1Ev+0x6e4>
  42b448:	e594a0c4 	ldr	sl, [r4, #196]
  42b44c:	e35a0000 	cmp	sl, #0	; 0x0
  42b450:	0a0000b2 	beq	42b720 <_ZN3GPSC1Ev+0x710>
  42b454:	e59470bc 	ldr	r7, [r4, #188]
  42b458:	e3570000 	cmp	r7, #0	; 0x0
  42b45c:	028a5024 	addeq	r5, sl, #36	; 0x24
  42b460:	0a000007 	beq	42b484 <_ZN3GPSC1Ev+0x474>
  42b464:	e2878004 	add	r8, r7, #4	; 0x4
  42b468:	e3a01001 	mov	r1, #1	; 0x1
  42b46c:	e1a00008 	mov	r0, r8
  42b470:	e28a5024 	add	r5, sl, #36	; 0x24
  42b474:	ebfd6df1 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b478:	e1a00008 	mov	r0, r8
  42b47c:	e3a01001 	mov	r1, #1	; 0x1
  42b480:	ebfd6dee 	bl	386c40 <__aeabi_uwrite8+0x610>
  42b484:	e5958000 	ldr	r8, [r5]
  42b488:	e5857000 	str	r7, [r5]
  42b48c:	e3580000 	cmp	r8, #0	; 0x0
  42b490:	0a000004 	beq	42b4a8 <_ZN3GPSC1Ev+0x498>
  42b494:	e2880004 	add	r0, r8, #4	; 0x4
  42b498:	e3a01001 	mov	r1, #1	; 0x1
  42b49c:	ebfd6df5 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b4a0:	e3500000 	cmp	r0, #0	; 0x0
  42b4a4:	0a00003d 	beq	42b5a0 <_ZN3GPSC1Ev+0x590>
  42b4a8:	e3a01000 	mov	r1, #0	; 0x0
  42b4ac:	e3a03004 	mov	r3, #4	; 0x4
  42b4b0:	e5851004 	str	r1, [r5, #4]
  42b4b4:	e1a0000a 	mov	r0, sl
  42b4b8:	e1c530be 	strh	r3, [r5, #14]
  42b4bc:	e3a03001 	mov	r3, #1	; 0x1
  42b4c0:	e1c530ba 	strh	r3, [r5, #10]
  42b4c4:	e3a03004 	mov	r3, #4	; 0x4
  42b4c8:	e1c530bc 	strh	r3, [r5, #12]
  42b4cc:	eb0c51fc 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  42b4d0:	e3570000 	cmp	r7, #0	; 0x0
  42b4d4:	0a000004 	beq	42b4ec <_ZN3GPSC1Ev+0x4dc>
  42b4d8:	e2870004 	add	r0, r7, #4	; 0x4
  42b4dc:	e3a01001 	mov	r1, #1	; 0x1
  42b4e0:	ebfd6de4 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b4e4:	e3500000 	cmp	r0, #0	; 0x0
  42b4e8:	0a000078 	beq	42b6d0 <_ZN3GPSC1Ev+0x6c0>
  42b4ec:	e51f1110 	ldr	r1, [pc, #-272]	; 42b3e4 <_ZN3GPSC1Ev+0x3d4>
  42b4f0:	e28d5014 	add	r5, sp, #20	; 0x14
  42b4f4:	e3a02000 	mov	r2, #0	; 0x0
  42b4f8:	e1a00005 	mov	r0, r5
  42b4fc:	e08f1001 	add	r1, pc, r1
  42b500:	eb0e16cf 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  42b504:	e51f3124 	ldr	r3, [pc, #-292]	; 42b3e8 <_ZN3GPSC1Ev+0x3d8>
  42b508:	e1a02006 	mov	r2, r6
  42b50c:	e28d0028 	add	r0, sp, #40	; 0x28
  42b510:	e08f3003 	add	r3, pc, r3
  42b514:	e1a01005 	mov	r1, r5
  42b518:	e3a0c000 	mov	ip, #0	; 0x0
  42b51c:	e58dc02c 	str	ip, [sp, #44]
  42b520:	e28dc02c 	add	ip, sp, #44	; 0x2c
  42b524:	e58dc000 	str	ip, [sp]
  42b528:	eb0e1fac 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  42b52c:	e59d602c 	ldr	r6, [sp, #44]
  42b530:	e3560000 	cmp	r6, #0	; 0x0
  42b534:	0a000007 	beq	42b558 <_ZN3GPSC1Ev+0x548>
  42b538:	e5963000 	ldr	r3, [r6]
  42b53c:	e3a01001 	mov	r1, #1	; 0x1
  42b540:	e513800c 	ldr	r8, [r3, #-12]
  42b544:	e0867008 	add	r7, r6, r8
  42b548:	e2870004 	add	r0, r7, #4	; 0x4
  42b54c:	ebfd6dc9 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b550:	e3500000 	cmp	r0, #0	; 0x0
  42b554:	0a000054 	beq	42b6ac <_ZN3GPSC1Ev+0x69c>
  42b558:	e59d6028 	ldr	r6, [sp, #40]
  42b55c:	e3560000 	cmp	r6, #0	; 0x0
  42b560:	0a000004 	beq	42b578 <_ZN3GPSC1Ev+0x568>
  42b564:	e1a00006 	mov	r0, r6
  42b568:	e3a01001 	mov	r1, #1	; 0x1
  42b56c:	ebfd6dc1 	bl	386c78 <__aeabi_uwrite8+0x648>
  42b570:	e3500000 	cmp	r0, #0	; 0x0
  42b574:	0a000004 	beq	42b58c <_ZN3GPSC1Ev+0x57c>
  42b578:	e1a00005 	mov	r0, r5
  42b57c:	eb0e17f6 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  42b580:	e1a00004 	mov	r0, r4
  42b584:	e28dd044 	add	sp, sp, #68	; 0x44
  42b588:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  42b58c:	e1a00006 	mov	r0, r6
  42b590:	eb0c89e4 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  42b594:	e1a00006 	mov	r0, r6
  42b598:	ebfd8431 	bl	38c664 <_ZdlPv>
  42b59c:	eafffff5 	b	42b578 <_ZN3GPSC1Ev+0x568>
  42b5a0:	e1a00008 	mov	r0, r8
  42b5a4:	e5983000 	ldr	r3, [r8]
  42b5a8:	e1a0e00f 	mov	lr, pc
  42b5ac:	e593f008 	ldr	pc, [r3, #8]
  42b5b0:	e1a00008 	mov	r0, r8
  42b5b4:	e5983000 	ldr	r3, [r8]
  42b5b8:	e1a0e00f 	mov	lr, pc
  42b5bc:	e593f004 	ldr	pc, [r3, #4]
  42b5c0:	eaffffb8 	b	42b4a8 <_ZN3GPSC1Ev+0x498>
  42b5c4:	e1a00008 	mov	r0, r8
  42b5c8:	e5983000 	ldr	r3, [r8]
  42b5cc:	e1a0e00f 	mov	lr, pc
  42b5d0:	e593f008 	ldr	pc, [r3, #8]
  42b5d4:	e1a00008 	mov	r0, r8
  42b5d8:	e5983000 	ldr	r3, [r8]
  42b5dc:	e1a0e00f 	mov	lr, pc
  42b5e0:	e593f004 	ldr	pc, [r3, #4]
  42b5e4:	eaffff86 	b	42b404 <_ZN3GPSC1Ev+0x3f4>
  42b5e8:	e1a00005 	mov	r0, r5
  42b5ec:	eb0c4e89 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  42b5f0:	e1a00005 	mov	r0, r5
  42b5f4:	ebfd841a 	bl	38c664 <_ZdlPv>
  42b5f8:	e594a0c4 	ldr	sl, [r4, #196]
  42b5fc:	e35a0000 	cmp	sl, #0	; 0x0
  42b600:	1affff5c 	bne	42b378 <_ZN3GPSC1Ev+0x368>
  42b604:	e51f0220 	ldr	r0, [pc, #-544]	; 42b3ec <_ZN3GPSC1Ev+0x3dc>
  42b608:	e3a010a6 	mov	r1, #166	; 0xa6
  42b60c:	e51f2224 	ldr	r2, [pc, #-548]	; 42b3f0 <_ZN3GPSC1Ev+0x3e0>
  42b610:	e51f3224 	ldr	r3, [pc, #-548]	; 42b3f4 <_ZN3GPSC1Ev+0x3e4>
  42b614:	e08f0000 	add	r0, pc, r0
  42b618:	e08f2002 	add	r2, pc, r2
  42b61c:	e08f3003 	add	r3, pc, r3
  42b620:	ebfd1756 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  42b624:	e594a0c4 	ldr	sl, [r4, #196]
  42b628:	eaffff52 	b	42b378 <_ZN3GPSC1Ev+0x368>
  42b62c:	e1a00007 	mov	r0, r7
  42b630:	eb0c4e78 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  42b634:	e1a00007 	mov	r0, r7
  42b638:	ebfd8409 	bl	38c664 <_ZdlPv>
  42b63c:	eaffff42 	b	42b34c <_ZN3GPSC1Ev+0x33c>
  42b640:	e1a00005 	mov	r0, r5
  42b644:	e5953000 	ldr	r3, [r5]
  42b648:	e1a0e00f 	mov	lr, pc
  42b64c:	e593f008 	ldr	pc, [r3, #8]
  42b650:	e1a00005 	mov	r0, r5
  42b654:	e5953000 	ldr	r3, [r5]
  42b658:	e1a0e00f 	mov	lr, pc
  42b65c:	e593f004 	ldr	pc, [r3, #4]
  42b660:	eaffff1e 	b	42b2e0 <_ZN3GPSC1Ev+0x2d0>
  42b664:	e1a00005 	mov	r0, r5
  42b668:	e5953000 	ldr	r3, [r5]
  42b66c:	e1a0e00f 	mov	lr, pc
  42b670:	e593f008 	ldr	pc, [r3, #8]
  42b674:	e1a00005 	mov	r0, r5
  42b678:	e5953000 	ldr	r3, [r5]
  42b67c:	e1a0e00f 	mov	lr, pc
  42b680:	e593f004 	ldr	pc, [r3, #4]
  42b684:	eafffef3 	b	42b258 <_ZN3GPSC1Ev+0x248>
  42b688:	e1a00005 	mov	r0, r5
  42b68c:	e5953000 	ldr	r3, [r5]
  42b690:	e1a0e00f 	mov	lr, pc
  42b694:	e593f008 	ldr	pc, [r3, #8]
  42b698:	e1a00005 	mov	r0, r5
  42b69c:	e5953000 	ldr	r3, [r5]
  42b6a0:	e1a0e00f 	mov	lr, pc
  42b6a4:	e593f004 	ldr	pc, [r3, #4]
  42b6a8:	eafffec7 	b	42b1cc <_ZN3GPSC1Ev+0x1bc>
  42b6ac:	e1a00007 	mov	r0, r7
  42b6b0:	e7963008 	ldr	r3, [r6, r8]
  42b6b4:	e1a0e00f 	mov	lr, pc
  42b6b8:	e593f008 	ldr	pc, [r3, #8]
  42b6bc:	e7963008 	ldr	r3, [r6, r8]
  42b6c0:	e1a00007 	mov	r0, r7
  42b6c4:	e1a0e00f 	mov	lr, pc
  42b6c8:	e593f004 	ldr	pc, [r3, #4]
  42b6cc:	eaffffa1 	b	42b558 <_ZN3GPSC1Ev+0x548>
  42b6d0:	e1a00007 	mov	r0, r7
  42b6d4:	e5973000 	ldr	r3, [r7]
  42b6d8:	e1a0e00f 	mov	lr, pc
  42b6dc:	e593f008 	ldr	pc, [r3, #8]
  42b6e0:	e1a00007 	mov	r0, r7
  42b6e4:	e5973000 	ldr	r3, [r7]
  42b6e8:	e1a0e00f 	mov	lr, pc
  42b6ec:	e593f004 	ldr	pc, [r3, #4]
  42b6f0:	eaffff7d 	b	42b4ec <_ZN3GPSC1Ev+0x4dc>
  42b6f4:	e1a00007 	mov	r0, r7
  42b6f8:	e5973000 	ldr	r3, [r7]
  42b6fc:	e1a0e00f 	mov	lr, pc
  42b700:	e593f008 	ldr	pc, [r3, #8]
  42b704:	e1a00007 	mov	r0, r7
  42b708:	e5973000 	ldr	r3, [r7]
  42b70c:	e1a0e00f 	mov	lr, pc
  42b710:	e593f004 	ldr	pc, [r3, #4]
  42b714:	e594a0c4 	ldr	sl, [r4, #196]
  42b718:	e35a0000 	cmp	sl, #0	; 0x0
  42b71c:	1affff4c 	bne	42b454 <_ZN3GPSC1Ev+0x444>
  42b720:	e51f0330 	ldr	r0, [pc, #-816]	; 42b3f8 <_ZN3GPSC1Ev+0x3e8>
  42b724:	e3a010a6 	mov	r1, #166	; 0xa6
  42b728:	e51f2334 	ldr	r2, [pc, #-820]	; 42b3fc <_ZN3GPSC1Ev+0x3ec>
  42b72c:	e51f3334 	ldr	r3, [pc, #-820]	; 42b400 <_ZN3GPSC1Ev+0x3f0>
  42b730:	e08f0000 	add	r0, pc, r0
  42b734:	e08f2002 	add	r2, pc, r2
  42b738:	e08f3003 	add	r3, pc, r3
  42b73c:	ebfd170f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  42b740:	e594a0c4 	ldr	sl, [r4, #196]
  42b744:	eaffff42 	b	42b454 <_ZN3GPSC1Ev+0x444>
  42b748:	e1a00005 	mov	r0, r5
  42b74c:	e5953000 	ldr	r3, [r5]
  42b750:	e1a0e00f 	mov	lr, pc
  42b754:	e593f008 	ldr	pc, [r3, #8]
  42b758:	e1a00005 	mov	r0, r5
  42b75c:	e5953000 	ldr	r3, [r5]
  42b760:	e1a0e00f 	mov	lr, pc
  42b764:	e593f004 	ldr	pc, [r3, #4]
  42b768:	eafffec2 	b	42b278 <_ZN3GPSC1Ev+0x268>
  42b76c:	e1a00005 	mov	r0, r5
  42b770:	e5953000 	ldr	r3, [r5]
  42b774:	e1a0e00f 	mov	lr, pc
  42b778:	e593f008 	ldr	pc, [r3, #8]
  42b77c:	e1a00005 	mov	r0, r5
  42b780:	e5953000 	ldr	r3, [r5]
  42b784:	e1a0e00f 	mov	lr, pc
  42b788:	e593f004 	ldr	pc, [r3, #4]
  42b78c:	eafffe96 	b	42b1ec <_ZN3GPSC1Ev+0x1dc>
  42b790:	e1a00005 	mov	r0, r5
  42b794:	e5953000 	ldr	r3, [r5]
  42b798:	e1a0e00f 	mov	lr, pc
  42b79c:	e593f008 	ldr	pc, [r3, #8]
  42b7a0:	e1a00005 	mov	r0, r5
  42b7a4:	e5953000 	ldr	r3, [r5]
  42b7a8:	e1a0e00f 	mov	lr, pc
  42b7ac:	e593f004 	ldr	pc, [r3, #4]
  42b7b0:	eafffed2 	b	42b300 <_ZN3GPSC1Ev+0x2f0>
