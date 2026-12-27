/* _ZN10Helicopter4LoadERKN7Structs10HelicopterE
 * Helicopter::Load(Structs::Helicopter const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7263
 * Address: 0x004e6138  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 7263
 * Status: analysis listing
 */

004e6138 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE>:
  4e6138:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4e613c:	e1a05000 	mov	r5, r0
  4e6140:	e1a06001 	mov	r6, r1
  4e6144:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4e6148:	eb04de10 	bl	61d990 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  4e614c:	e595a8c0 	ldr	sl, [r5, #2240]
  4e6150:	e5967168 	ldr	r7, [r6, #360]
  4e6154:	e59f4140 	ldr	r4, [pc, #320]	; 4e629c <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x164>
  4e6158:	e15a0007 	cmp	sl, r7
  4e615c:	e08f4004 	add	r4, pc, r4
  4e6160:	0a00000c 	beq	4e6198 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x60>
  4e6164:	e247700c 	sub	r7, r7, #12	; 0xc
  4e6168:	e5973008 	ldr	r3, [r7, #8]
  4e616c:	e3530000 	cmp	r3, #0	; 0x0
  4e6170:	ba00001b 	blt	4e61e4 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0xac>
  4e6174:	e59f3124 	ldr	r3, [pc, #292]	; 4e62a0 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x168>
  4e6178:	e7948003 	ldr	r8, [r4, r3]
  4e617c:	e1570008 	cmp	r7, r8
  4e6180:	1a000040 	bne	4e6288 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x150>
  4e6184:	e287700c 	add	r7, r7, #12	; 0xc
  4e6188:	e24aa00c 	sub	sl, sl, #12	; 0xc
  4e618c:	e15a0008 	cmp	sl, r8
  4e6190:	1a000033 	bne	4e6264 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x12c>
  4e6194:	e58578c0 	str	r7, [r5, #2240]
  4e6198:	e596616c 	ldr	r6, [r6, #364]
  4e619c:	e59578c4 	ldr	r7, [r5, #2244]
  4e61a0:	e1570006 	cmp	r7, r6
  4e61a4:	0a00000c 	beq	4e61dc <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0xa4>
  4e61a8:	e246600c 	sub	r6, r6, #12	; 0xc
  4e61ac:	e5963008 	ldr	r3, [r6, #8]
  4e61b0:	e3530000 	cmp	r3, #0	; 0x0
  4e61b4:	ba000013 	blt	4e6208 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0xd0>
  4e61b8:	e59f30e0 	ldr	r3, [pc, #224]	; 4e62a0 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x168>
  4e61bc:	e7944003 	ldr	r4, [r4, r3]
  4e61c0:	e1560004 	cmp	r6, r4
  4e61c4:	1a000021 	bne	4e6250 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x118>
  4e61c8:	e286600c 	add	r6, r6, #12	; 0xc
  4e61cc:	e247700c 	sub	r7, r7, #12	; 0xc
  4e61d0:	e1570004 	cmp	r7, r4
  4e61d4:	1a000014 	bne	4e622c <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0xf4>
  4e61d8:	e58568c4 	str	r6, [r5, #2244]
  4e61dc:	e28dd00c 	add	sp, sp, #12	; 0xc
  4e61e0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4e61e4:	e1a00007 	mov	r0, r7
  4e61e8:	e28d1004 	add	r1, sp, #4	; 0x4
  4e61ec:	e3a02000 	mov	r2, #0	; 0x0
  4e61f0:	ebfc90f2 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4e61f4:	e59f30a4 	ldr	r3, [pc, #164]	; 4e62a0 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x168>
  4e61f8:	e595a8c0 	ldr	sl, [r5, #2240]
  4e61fc:	e7948003 	ldr	r8, [r4, r3]
  4e6200:	e1a07000 	mov	r7, r0
  4e6204:	eaffffdf 	b	4e6188 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x50>
  4e6208:	e1a00006 	mov	r0, r6
  4e620c:	e28d1004 	add	r1, sp, #4	; 0x4
  4e6210:	e3a02000 	mov	r2, #0	; 0x0
  4e6214:	ebfc90e9 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4e6218:	e59f3080 	ldr	r3, [pc, #128]	; 4e62a0 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x168>
  4e621c:	e59578c4 	ldr	r7, [r5, #2244]
  4e6220:	e7944003 	ldr	r4, [r4, r3]
  4e6224:	e1a06000 	mov	r6, r0
  4e6228:	eaffffe7 	b	4e61cc <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x94>
  4e622c:	e2870008 	add	r0, r7, #8	; 0x8
  4e6230:	e3e01000 	mvn	r1, #0	; 0x0
  4e6234:	eb1e7729 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4e6238:	e3500000 	cmp	r0, #0	; 0x0
  4e623c:	caffffe5 	bgt	4e61d8 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0xa0>
  4e6240:	e1a00007 	mov	r0, r7
  4e6244:	e3a01000 	mov	r1, #0	; 0x0
  4e6248:	ebfa984c 	bl	38c380 <_Z10CustomFreePvi>
  4e624c:	eaffffe1 	b	4e61d8 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0xa0>
  4e6250:	e2860008 	add	r0, r6, #8	; 0x8
  4e6254:	e3a01001 	mov	r1, #1	; 0x1
  4e6258:	eb1e7769 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4e625c:	e59578c4 	ldr	r7, [r5, #2244]
  4e6260:	eaffffd8 	b	4e61c8 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x90>
  4e6264:	e28a0008 	add	r0, sl, #8	; 0x8
  4e6268:	e3e01000 	mvn	r1, #0	; 0x0
  4e626c:	eb1e771b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4e6270:	e3500000 	cmp	r0, #0	; 0x0
  4e6274:	caffffc6 	bgt	4e6194 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x5c>
  4e6278:	e1a0000a 	mov	r0, sl
  4e627c:	e3a01000 	mov	r1, #0	; 0x0
  4e6280:	ebfa983e 	bl	38c380 <_Z10CustomFreePvi>
  4e6284:	eaffffc2 	b	4e6194 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x5c>
  4e6288:	e2870008 	add	r0, r7, #8	; 0x8
  4e628c:	e3a01001 	mov	r1, #1	; 0x1
  4e6290:	eb1e775b 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4e6294:	e595a8c0 	ldr	sl, [r5, #2240]
  4e6298:	eaffffb9 	b	4e6184 <_ZN10Helicopter4LoadERKN7Structs10HelicopterE+0x4c>
  4e629c:	0099f348 	.word	0x0099f348
  4e62a0:	000041b8 	.word	0x000041b8
