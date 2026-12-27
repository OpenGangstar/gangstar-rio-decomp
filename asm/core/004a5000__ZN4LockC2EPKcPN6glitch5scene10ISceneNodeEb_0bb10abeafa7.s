/* _ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb
 * Lock::Lock(char const*, glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36362
 * Address: 0x004a5000  Size: 0x754
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source candidate from embedded path
 * Source file candidate: Lock.cpp
 * Section: .text
 * Alias symbol indices: 36362
 * Status: analysis listing
 */

004a5000 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb>:
  4a5000:	eef77a00 	fconsts	s15, #112
  4a5004:	e3a03000 	mov	r3, #0	; 0x0
  4a5008:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a500c:	e1a04000 	mov	r4, r0
  4a5010:	e5803004 	str	r3, [r0, #4]
  4a5014:	e1a02003 	mov	r2, r3
  4a5018:	e5803008 	str	r3, [r0, #8]
  4a501c:	e307cabc 	movw	ip, #31420	; 0x7abc
  4a5020:	e580300c 	str	r3, [r0, #12]
  4a5024:	e24dd018 	sub	sp, sp, #24	; 0x18
  4a5028:	e5843010 	str	r3, [r4, #16]
  4a502c:	e340c001 	movt	ip, #1	; 0x1
  4a5030:	e5843014 	str	r3, [r4, #20]
  4a5034:	e28d0014 	add	r0, sp, #20	; 0x14
  4a5038:	e5843018 	str	r3, [r4, #24]
  4a503c:	e59f366c 	ldr	r3, [pc, #1644]	; 4a56b0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6b0>
  4a5040:	edc47a09 	fsts	s15, [r4, #36]
  4a5044:	edc47a08 	fsts	s15, [r4, #32]
  4a5048:	e79f3003 	ldr	r3, [pc, r3]
  4a504c:	e5933000 	ldr	r3, [r3]
  4a5050:	e793800c 	ldr	r8, [r3, ip]
  4a5054:	ebfbb0a3 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  4a5058:	e59d5014 	ldr	r5, [sp, #20]
  4a505c:	e3550000 	cmp	r5, #0	; 0x0
  4a5060:	0a000005 	beq	4a507c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x7c>
  4a5064:	e5953000 	ldr	r3, [r5]
  4a5068:	e3a01001 	mov	r1, #1	; 0x1
  4a506c:	e513000c 	ldr	r0, [r3, #-12]
  4a5070:	e2800004 	add	r0, r0, #4	; 0x4
  4a5074:	e0850000 	add	r0, r5, r0
  4a5078:	ebfb86f0 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a507c:	e5943008 	ldr	r3, [r4, #8]
  4a5080:	e5845008 	str	r5, [r4, #8]
  4a5084:	e3530000 	cmp	r3, #0	; 0x0
  4a5088:	0a000003 	beq	4a509c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x9c>
  4a508c:	e5932000 	ldr	r2, [r3]
  4a5090:	e512000c 	ldr	r0, [r2, #-12]
  4a5094:	e0830000 	add	r0, r3, r0
  4a5098:	ebfb914f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a509c:	e59d3014 	ldr	r3, [sp, #20]
  4a50a0:	e3530000 	cmp	r3, #0	; 0x0
  4a50a4:	0a000003 	beq	4a50b8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0xb8>
  4a50a8:	e5932000 	ldr	r2, [r3]
  4a50ac:	e512000c 	ldr	r0, [r2, #-12]
  4a50b0:	e0830000 	add	r0, r3, r0
  4a50b4:	ebfb9148 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a50b8:	e5941008 	ldr	r1, [r4, #8]
  4a50bc:	e3510000 	cmp	r1, #0	; 0x0
  4a50c0:	0a000121 	beq	4a554c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x54c>
  4a50c4:	e59f25e8 	ldr	r2, [pc, #1512]	; 4a56b4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6b4>
  4a50c8:	e28d0010 	add	r0, sp, #16	; 0x10
  4a50cc:	e08f2002 	add	r2, pc, r2
  4a50d0:	eb07ce1e 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  4a50d4:	e59d5010 	ldr	r5, [sp, #16]
  4a50d8:	e3550000 	cmp	r5, #0	; 0x0
  4a50dc:	0a000005 	beq	4a50f8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0xf8>
  4a50e0:	e5953000 	ldr	r3, [r5]
  4a50e4:	e3a01001 	mov	r1, #1	; 0x1
  4a50e8:	e513000c 	ldr	r0, [r3, #-12]
  4a50ec:	e2800004 	add	r0, r0, #4	; 0x4
  4a50f0:	e0850000 	add	r0, r5, r0
  4a50f4:	ebfb86d1 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a50f8:	e594300c 	ldr	r3, [r4, #12]
  4a50fc:	e584500c 	str	r5, [r4, #12]
  4a5100:	e3530000 	cmp	r3, #0	; 0x0
  4a5104:	0a000003 	beq	4a5118 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x118>
  4a5108:	e5932000 	ldr	r2, [r3]
  4a510c:	e512000c 	ldr	r0, [r2, #-12]
  4a5110:	e0830000 	add	r0, r3, r0
  4a5114:	ebfb9130 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5118:	e59d3010 	ldr	r3, [sp, #16]
  4a511c:	e3530000 	cmp	r3, #0	; 0x0
  4a5120:	0a000003 	beq	4a5134 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x134>
  4a5124:	e5932000 	ldr	r2, [r3]
  4a5128:	e512000c 	ldr	r0, [r2, #-12]
  4a512c:	e0830000 	add	r0, r3, r0
  4a5130:	ebfb9129 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5134:	e5941008 	ldr	r1, [r4, #8]
  4a5138:	e3510000 	cmp	r1, #0	; 0x0
  4a513c:	0a0000da 	beq	4a54ac <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x4ac>
  4a5140:	e59f2570 	ldr	r2, [pc, #1392]	; 4a56b8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6b8>
  4a5144:	e28d000c 	add	r0, sp, #12	; 0xc
  4a5148:	e08f2002 	add	r2, pc, r2
  4a514c:	eb07cdff 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  4a5150:	e59d500c 	ldr	r5, [sp, #12]
  4a5154:	e3550000 	cmp	r5, #0	; 0x0
  4a5158:	0a000005 	beq	4a5174 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x174>
  4a515c:	e5953000 	ldr	r3, [r5]
  4a5160:	e3a01001 	mov	r1, #1	; 0x1
  4a5164:	e513000c 	ldr	r0, [r3, #-12]
  4a5168:	e2800004 	add	r0, r0, #4	; 0x4
  4a516c:	e0850000 	add	r0, r5, r0
  4a5170:	ebfb86b2 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a5174:	e5943010 	ldr	r3, [r4, #16]
  4a5178:	e5845010 	str	r5, [r4, #16]
  4a517c:	e3530000 	cmp	r3, #0	; 0x0
  4a5180:	0a000003 	beq	4a5194 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x194>
  4a5184:	e5932000 	ldr	r2, [r3]
  4a5188:	e512000c 	ldr	r0, [r2, #-12]
  4a518c:	e0830000 	add	r0, r3, r0
  4a5190:	ebfb9111 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5194:	e59d300c 	ldr	r3, [sp, #12]
  4a5198:	e3530000 	cmp	r3, #0	; 0x0
  4a519c:	0a000003 	beq	4a51b0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x1b0>
  4a51a0:	e5932000 	ldr	r2, [r3]
  4a51a4:	e512000c 	ldr	r0, [r2, #-12]
  4a51a8:	e0830000 	add	r0, r3, r0
  4a51ac:	ebfb910a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a51b0:	e5941008 	ldr	r1, [r4, #8]
  4a51b4:	e3510000 	cmp	r1, #0	; 0x0
  4a51b8:	0a0000c5 	beq	4a54d4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x4d4>
  4a51bc:	e59f24f8 	ldr	r2, [pc, #1272]	; 4a56bc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6bc>
  4a51c0:	e28d0008 	add	r0, sp, #8	; 0x8
  4a51c4:	e08f2002 	add	r2, pc, r2
  4a51c8:	eb07cde0 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  4a51cc:	e59d5008 	ldr	r5, [sp, #8]
  4a51d0:	e3550000 	cmp	r5, #0	; 0x0
  4a51d4:	0a000005 	beq	4a51f0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x1f0>
  4a51d8:	e5953000 	ldr	r3, [r5]
  4a51dc:	e3a01001 	mov	r1, #1	; 0x1
  4a51e0:	e513000c 	ldr	r0, [r3, #-12]
  4a51e4:	e2800004 	add	r0, r0, #4	; 0x4
  4a51e8:	e0850000 	add	r0, r5, r0
  4a51ec:	ebfb8693 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a51f0:	e5943014 	ldr	r3, [r4, #20]
  4a51f4:	e5845014 	str	r5, [r4, #20]
  4a51f8:	e3530000 	cmp	r3, #0	; 0x0
  4a51fc:	0a000003 	beq	4a5210 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x210>
  4a5200:	e5932000 	ldr	r2, [r3]
  4a5204:	e512000c 	ldr	r0, [r2, #-12]
  4a5208:	e0830000 	add	r0, r3, r0
  4a520c:	ebfb90f2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5210:	e59d3008 	ldr	r3, [sp, #8]
  4a5214:	e3530000 	cmp	r3, #0	; 0x0
  4a5218:	0a000003 	beq	4a522c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x22c>
  4a521c:	e5932000 	ldr	r2, [r3]
  4a5220:	e512000c 	ldr	r0, [r2, #-12]
  4a5224:	e0830000 	add	r0, r3, r0
  4a5228:	ebfb90eb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a522c:	e59f148c 	ldr	r1, [pc, #1164]	; 4a56c0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6c0>
  4a5230:	e5940008 	ldr	r0, [r4, #8]
  4a5234:	e08f1001 	add	r1, pc, r1
  4a5238:	ebfc129d 	bl	3a9cb4 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  4a523c:	e3e01001 	mvn	r1, #1	; 0x1
  4a5240:	e1a05000 	mov	r5, r0
  4a5244:	e5903000 	ldr	r3, [r0]
  4a5248:	e1a0e00f 	mov	lr, pc
  4a524c:	e593f0d4 	ldr	pc, [r3, #212]
  4a5250:	e1a01005 	mov	r1, r5
  4a5254:	e5953000 	ldr	r3, [r5]
  4a5258:	e28d0004 	add	r0, sp, #4	; 0x4
  4a525c:	e1a0e00f 	mov	lr, pc
  4a5260:	e593f0f8 	ldr	pc, [r3, #248]
  4a5264:	e59d3004 	ldr	r3, [sp, #4]
  4a5268:	e3530000 	cmp	r3, #0	; 0x0
  4a526c:	0a0000a2 	beq	4a54fc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x4fc>
  4a5270:	e1a01003 	mov	r1, r3
  4a5274:	e1a0000d 	mov	r0, sp
  4a5278:	e5933000 	ldr	r3, [r3]
  4a527c:	e3a02000 	mov	r2, #0	; 0x0
  4a5280:	e1a0e00f 	mov	lr, pc
  4a5284:	e593f018 	ldr	pc, [r3, #24]
  4a5288:	e59d6000 	ldr	r6, [sp]
  4a528c:	e3560000 	cmp	r6, #0	; 0x0
  4a5290:	0a000002 	beq	4a52a0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x2a0>
  4a5294:	e1a00006 	mov	r0, r6
  4a5298:	e3a01001 	mov	r1, #1	; 0x1
  4a529c:	ebfb8667 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a52a0:	e5945018 	ldr	r5, [r4, #24]
  4a52a4:	e5846018 	str	r6, [r4, #24]
  4a52a8:	e3550000 	cmp	r5, #0	; 0x0
  4a52ac:	0a00000b 	beq	4a52e0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x2e0>
  4a52b0:	e5953000 	ldr	r3, [r5]
  4a52b4:	e3530002 	cmp	r3, #2	; 0x2
  4a52b8:	0a000078 	beq	4a54a0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x4a0>
  4a52bc:	e1a00005 	mov	r0, r5
  4a52c0:	e3a01001 	mov	r1, #1	; 0x1
  4a52c4:	ebfb866b 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a52c8:	e3500000 	cmp	r0, #0	; 0x0
  4a52cc:	1a000003 	bne	4a52e0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x2e0>
  4a52d0:	e1a00005 	mov	r0, r5
  4a52d4:	eb0a983a 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a52d8:	e1a00005 	mov	r0, r5
  4a52dc:	ebfb9ce0 	bl	38c664 <_ZdlPv>
  4a52e0:	e59d5000 	ldr	r5, [sp]
  4a52e4:	e3550000 	cmp	r5, #0	; 0x0
  4a52e8:	0a00000b 	beq	4a531c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x31c>
  4a52ec:	e5953000 	ldr	r3, [r5]
  4a52f0:	e3530002 	cmp	r3, #2	; 0x2
  4a52f4:	0a000066 	beq	4a5494 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x494>
  4a52f8:	e1a00005 	mov	r0, r5
  4a52fc:	e3a01001 	mov	r1, #1	; 0x1
  4a5300:	ebfb865c 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a5304:	e3500000 	cmp	r0, #0	; 0x0
  4a5308:	1a000003 	bne	4a531c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x31c>
  4a530c:	e1a00005 	mov	r0, r5
  4a5310:	eb0a982b 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a5314:	e1a00005 	mov	r0, r5
  4a5318:	ebfb9cd1 	bl	38c664 <_ZdlPv>
  4a531c:	e59d0004 	ldr	r0, [sp, #4]
  4a5320:	e3500000 	cmp	r0, #0	; 0x0
  4a5324:	0a000000 	beq	4a532c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x32c>
  4a5328:	ebfb90ab 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a532c:	e5940018 	ldr	r0, [r4, #24]
  4a5330:	e3500000 	cmp	r0, #0	; 0x0
  4a5334:	0a00007a 	beq	4a5524 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x524>
  4a5338:	e5905004 	ldr	r5, [r0, #4]
  4a533c:	e3550000 	cmp	r5, #0	; 0x0
  4a5340:	0a000003 	beq	4a5354 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x354>
  4a5344:	e1a00005 	mov	r0, r5
  4a5348:	e3a01001 	mov	r1, #1	; 0x1
  4a534c:	ebfb863b 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a5350:	e5940018 	ldr	r0, [r4, #24]
  4a5354:	e3500000 	cmp	r0, #0	; 0x0
  4a5358:	0a0000bc 	beq	4a5650 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x650>
  4a535c:	eb0a99b4 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a5360:	e5946018 	ldr	r6, [r4, #24]
  4a5364:	e3560000 	cmp	r6, #0	; 0x0
  4a5368:	e1a07000 	mov	r7, r0
  4a536c:	0a0000c5 	beq	4a5688 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x688>
  4a5370:	e5963004 	ldr	r3, [r6, #4]
  4a5374:	e3530000 	cmp	r3, #0	; 0x0
  4a5378:	0a0000a1 	beq	4a5604 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x604>
  4a537c:	e5933018 	ldr	r3, [r3, #24]
  4a5380:	e0877087 	add	r7, r7, r7, lsl #1
  4a5384:	e0837107 	add	r7, r3, r7, lsl #2
  4a5388:	e5973008 	ldr	r3, [r7, #8]
  4a538c:	e5932000 	ldr	r2, [r3]
  4a5390:	e3520000 	cmp	r2, #0	; 0x0
  4a5394:	e3822102 	orr	r2, r2, #-2147483648	; 0x80000000
  4a5398:	e5832000 	str	r2, [r3]
  4a539c:	a3a02001 	movge	r2, #1	; 0x1
  4a53a0:	a5c32030 	strbge	r2, [r3, #48]
  4a53a4:	e3550000 	cmp	r5, #0	; 0x0
  4a53a8:	0a00009f 	beq	4a562c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x62c>
  4a53ac:	e5953018 	ldr	r3, [r5, #24]
  4a53b0:	e5933008 	ldr	r3, [r3, #8]
  4a53b4:	e5932000 	ldr	r2, [r3]
  4a53b8:	e202140f 	and	r1, r2, #251658240	; 0xf000000
  4a53bc:	e382240f 	orr	r2, r2, #251658240	; 0xf000000
  4a53c0:	e351040f 	cmp	r1, #251658240	; 0xf000000
  4a53c4:	e5832000 	str	r2, [r3]
  4a53c8:	13a02001 	movne	r2, #1	; 0x1
  4a53cc:	15c32030 	strbne	r2, [r3, #48]
  4a53d0:	e5953018 	ldr	r3, [r5, #24]
  4a53d4:	e5933008 	ldr	r3, [r3, #8]
  4a53d8:	e5932000 	ldr	r2, [r3]
  4a53dc:	e3c210ff 	bic	r1, r2, #255	; 0xff
  4a53e0:	e6ef2072 	uxtb	r2, r2
  4a53e4:	e3811011 	orr	r1, r1, #17	; 0x11
  4a53e8:	e3520011 	cmp	r2, #17	; 0x11
  4a53ec:	e5831000 	str	r1, [r3]
  4a53f0:	13a02001 	movne	r2, #1	; 0x1
  4a53f4:	15c32030 	strbne	r2, [r3, #48]
  4a53f8:	e5940018 	ldr	r0, [r4, #24]
  4a53fc:	e3500000 	cmp	r0, #0	; 0x0
  4a5400:	0a00005b 	beq	4a5574 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x574>
  4a5404:	eb0a998a 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a5408:	e5946018 	ldr	r6, [r4, #24]
  4a540c:	e3560000 	cmp	r6, #0	; 0x0
  4a5410:	e1a07000 	mov	r7, r0
  4a5414:	0a000064 	beq	4a55ac <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x5ac>
  4a5418:	e5963004 	ldr	r3, [r6, #4]
  4a541c:	e3530000 	cmp	r3, #0	; 0x0
  4a5420:	0a00006d 	beq	4a55dc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x5dc>
  4a5424:	e5933018 	ldr	r3, [r3, #24]
  4a5428:	e0877087 	add	r7, r7, r7, lsl #1
  4a542c:	e0837107 	add	r7, r3, r7, lsl #2
  4a5430:	e5973008 	ldr	r3, [r7, #8]
  4a5434:	e5932004 	ldr	r2, [r3, #4]
  4a5438:	e3120502 	tst	r2, #8388608	; 0x800000
  4a543c:	e3c22502 	bic	r2, r2, #8388608	; 0x800000
  4a5440:	e5832004 	str	r2, [r3, #4]
  4a5444:	13a02001 	movne	r2, #1	; 0x1
  4a5448:	15c32030 	strbne	r2, [r3, #48]
  4a544c:	e598301c 	ldr	r3, [r8, #28]
  4a5450:	e1a00003 	mov	r0, r3
  4a5454:	e5933000 	ldr	r3, [r3]
  4a5458:	e1a0e00f 	mov	lr, pc
  4a545c:	e593f00c 	ldr	pc, [r3, #12]
  4a5460:	e3a01001 	mov	r1, #1	; 0x1
  4a5464:	e5840000 	str	r0, [r4]
  4a5468:	e1a00005 	mov	r0, r5
  4a546c:	ebfb8601 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a5470:	e3500000 	cmp	r0, #0	; 0x0
  4a5474:	1a000003 	bne	4a5488 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x488>
  4a5478:	e1a00005 	mov	r0, r5
  4a547c:	eb0aa229 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  4a5480:	e1a00005 	mov	r0, r5
  4a5484:	ebfb9c76 	bl	38c664 <_ZdlPv>
  4a5488:	e1a00004 	mov	r0, r4
  4a548c:	e28dd018 	add	sp, sp, #24	; 0x18
  4a5490:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a5494:	e1a00005 	mov	r0, r5
  4a5498:	eb0a9e54 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a549c:	eaffff95 	b	4a52f8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x2f8>
  4a54a0:	e1a00005 	mov	r0, r5
  4a54a4:	eb0a9e51 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a54a8:	eaffff83 	b	4a52bc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x2bc>
  4a54ac:	e59f0210 	ldr	r0, [pc, #528]	; 4a56c4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6c4>
  4a54b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4a54b4:	e59f220c 	ldr	r2, [pc, #524]	; 4a56c8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6c8>
  4a54b8:	e59f320c 	ldr	r3, [pc, #524]	; 4a56cc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6cc>
  4a54bc:	e08f0000 	add	r0, pc, r0
  4a54c0:	e08f2002 	add	r2, pc, r2
  4a54c4:	e08f3003 	add	r3, pc, r3
  4a54c8:	ebfb2fac 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a54cc:	e5941008 	ldr	r1, [r4, #8]
  4a54d0:	eaffff1a 	b	4a5140 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x140>
  4a54d4:	e59f01f4 	ldr	r0, [pc, #500]	; 4a56d0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6d0>
  4a54d8:	e3a010a6 	mov	r1, #166	; 0xa6
  4a54dc:	e59f21f0 	ldr	r2, [pc, #496]	; 4a56d4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6d4>
  4a54e0:	e59f31f0 	ldr	r3, [pc, #496]	; 4a56d8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6d8>
  4a54e4:	e08f0000 	add	r0, pc, r0
  4a54e8:	e08f2002 	add	r2, pc, r2
  4a54ec:	e08f3003 	add	r3, pc, r3
  4a54f0:	ebfb2fa2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a54f4:	e5941008 	ldr	r1, [r4, #8]
  4a54f8:	eaffff2f 	b	4a51bc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x1bc>
  4a54fc:	e59f01d8 	ldr	r0, [pc, #472]	; 4a56dc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6dc>
  4a5500:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5504:	e59f21d4 	ldr	r2, [pc, #468]	; 4a56e0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6e0>
  4a5508:	e59f31d4 	ldr	r3, [pc, #468]	; 4a56e4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6e4>
  4a550c:	e08f0000 	add	r0, pc, r0
  4a5510:	e08f2002 	add	r2, pc, r2
  4a5514:	e08f3003 	add	r3, pc, r3
  4a5518:	ebfb2f98 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a551c:	e59d3004 	ldr	r3, [sp, #4]
  4a5520:	eaffff52 	b	4a5270 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x270>
  4a5524:	e59f01bc 	ldr	r0, [pc, #444]	; 4a56e8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6e8>
  4a5528:	e3a010a6 	mov	r1, #166	; 0xa6
  4a552c:	e59f21b8 	ldr	r2, [pc, #440]	; 4a56ec <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6ec>
  4a5530:	e59f31b8 	ldr	r3, [pc, #440]	; 4a56f0 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6f0>
  4a5534:	e08f0000 	add	r0, pc, r0
  4a5538:	e08f2002 	add	r2, pc, r2
  4a553c:	e08f3003 	add	r3, pc, r3
  4a5540:	ebfb2f8e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5544:	e5940018 	ldr	r0, [r4, #24]
  4a5548:	eaffff7a 	b	4a5338 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x338>
  4a554c:	e59f01a0 	ldr	r0, [pc, #416]	; 4a56f4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6f4>
  4a5550:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5554:	e59f219c 	ldr	r2, [pc, #412]	; 4a56f8 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6f8>
  4a5558:	e59f319c 	ldr	r3, [pc, #412]	; 4a56fc <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x6fc>
  4a555c:	e08f0000 	add	r0, pc, r0
  4a5560:	e08f2002 	add	r2, pc, r2
  4a5564:	e08f3003 	add	r3, pc, r3
  4a5568:	ebfb2f84 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a556c:	e5941008 	ldr	r1, [r4, #8]
  4a5570:	eafffed3 	b	4a50c4 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0xc4>
  4a5574:	e59f0184 	ldr	r0, [pc, #388]	; 4a5700 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x700>
  4a5578:	e3a010a6 	mov	r1, #166	; 0xa6
  4a557c:	e59f2180 	ldr	r2, [pc, #384]	; 4a5704 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x704>
  4a5580:	e59f3180 	ldr	r3, [pc, #384]	; 4a5708 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x708>
  4a5584:	e08f0000 	add	r0, pc, r0
  4a5588:	e08f2002 	add	r2, pc, r2
  4a558c:	e08f3003 	add	r3, pc, r3
  4a5590:	ebfb2f7a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5594:	e5940018 	ldr	r0, [r4, #24]
  4a5598:	eb0a9925 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a559c:	e5946018 	ldr	r6, [r4, #24]
  4a55a0:	e3560000 	cmp	r6, #0	; 0x0
  4a55a4:	e1a07000 	mov	r7, r0
  4a55a8:	1affff9a 	bne	4a5418 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x418>
  4a55ac:	e59f0158 	ldr	r0, [pc, #344]	; 4a570c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x70c>
  4a55b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4a55b4:	e59f2154 	ldr	r2, [pc, #340]	; 4a5710 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x710>
  4a55b8:	e59f3154 	ldr	r3, [pc, #340]	; 4a5714 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x714>
  4a55bc:	e08f0000 	add	r0, pc, r0
  4a55c0:	e08f2002 	add	r2, pc, r2
  4a55c4:	e08f3003 	add	r3, pc, r3
  4a55c8:	ebfb2f6c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a55cc:	e5946018 	ldr	r6, [r4, #24]
  4a55d0:	e5963004 	ldr	r3, [r6, #4]
  4a55d4:	e3530000 	cmp	r3, #0	; 0x0
  4a55d8:	1affff91 	bne	4a5424 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x424>
  4a55dc:	e59f0134 	ldr	r0, [pc, #308]	; 4a5718 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x718>
  4a55e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4a55e4:	e59f2130 	ldr	r2, [pc, #304]	; 4a571c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x71c>
  4a55e8:	e59f3130 	ldr	r3, [pc, #304]	; 4a5720 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x720>
  4a55ec:	e08f0000 	add	r0, pc, r0
  4a55f0:	e08f2002 	add	r2, pc, r2
  4a55f4:	e08f3003 	add	r3, pc, r3
  4a55f8:	ebfb2f60 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a55fc:	e5963004 	ldr	r3, [r6, #4]
  4a5600:	eaffff87 	b	4a5424 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x424>
  4a5604:	e59f0118 	ldr	r0, [pc, #280]	; 4a5724 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x724>
  4a5608:	e3a010a6 	mov	r1, #166	; 0xa6
  4a560c:	e59f2114 	ldr	r2, [pc, #276]	; 4a5728 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x728>
  4a5610:	e59f3114 	ldr	r3, [pc, #276]	; 4a572c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x72c>
  4a5614:	e08f0000 	add	r0, pc, r0
  4a5618:	e08f2002 	add	r2, pc, r2
  4a561c:	e08f3003 	add	r3, pc, r3
  4a5620:	ebfb2f56 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5624:	e5963004 	ldr	r3, [r6, #4]
  4a5628:	eaffff53 	b	4a537c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x37c>
  4a562c:	e59f00fc 	ldr	r0, [pc, #252]	; 4a5730 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x730>
  4a5630:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5634:	e59f20f8 	ldr	r2, [pc, #248]	; 4a5734 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x734>
  4a5638:	e59f30f8 	ldr	r3, [pc, #248]	; 4a5738 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x738>
  4a563c:	e08f0000 	add	r0, pc, r0
  4a5640:	e08f2002 	add	r2, pc, r2
  4a5644:	e08f3003 	add	r3, pc, r3
  4a5648:	ebfb2f4c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a564c:	eaffff56 	b	4a53ac <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x3ac>
  4a5650:	e59f00e4 	ldr	r0, [pc, #228]	; 4a573c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x73c>
  4a5654:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5658:	e59f20e0 	ldr	r2, [pc, #224]	; 4a5740 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x740>
  4a565c:	e59f30e0 	ldr	r3, [pc, #224]	; 4a5744 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x744>
  4a5660:	e08f0000 	add	r0, pc, r0
  4a5664:	e08f2002 	add	r2, pc, r2
  4a5668:	e08f3003 	add	r3, pc, r3
  4a566c:	ebfb2f43 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5670:	e5940018 	ldr	r0, [r4, #24]
  4a5674:	eb0a98ee 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a5678:	e5946018 	ldr	r6, [r4, #24]
  4a567c:	e3560000 	cmp	r6, #0	; 0x0
  4a5680:	e1a07000 	mov	r7, r0
  4a5684:	1affff39 	bne	4a5370 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x370>
  4a5688:	e59f00b8 	ldr	r0, [pc, #184]	; 4a5748 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x748>
  4a568c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5690:	e59f20b4 	ldr	r2, [pc, #180]	; 4a574c <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x74c>
  4a5694:	e59f30b4 	ldr	r3, [pc, #180]	; 4a5750 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x750>
  4a5698:	e08f0000 	add	r0, pc, r0
  4a569c:	e08f2002 	add	r2, pc, r2
  4a56a0:	e08f3003 	add	r3, pc, r3
  4a56a4:	ebfb2f35 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a56a8:	e5946018 	ldr	r6, [r4, #24]
  4a56ac:	eaffff2f 	b	4a5370 <_ZN4LockC2EPKcPN6glitch5scene10ISceneNodeEb+0x370>
  4a56b0:	009e4c3c 	.word	0x009e4c3c
  4a56b4:	00895ba4 	.word	0x00895ba4
  4a56b8:	00895b34 	.word	0x00895b34
  4a56bc:	00895ac4 	.word	0x00895ac4
  4a56c0:	00893e0c 	.word	0x00893e0c
  4a56c4:	008848d8 	.word	0x008848d8
  4a56c8:	0089f5c0 	.word	0x0089f5c0
  4a56cc:	0088490c 	.word	0x0088490c
  4a56d0:	008848b0 	.word	0x008848b0
  4a56d4:	0089f598 	.word	0x0089f598
  4a56d8:	008848e4 	.word	0x008848e4
  4a56dc:	00884888 	.word	0x00884888
  4a56e0:	0089f82c 	.word	0x0089f82c
  4a56e4:	008848bc 	.word	0x008848bc
  4a56e8:	00884860 	.word	0x00884860
  4a56ec:	0089f644 	.word	0x0089f644
  4a56f0:	00884894 	.word	0x00884894
  4a56f4:	00884838 	.word	0x00884838
  4a56f8:	0089f520 	.word	0x0089f520
  4a56fc:	0088486c 	.word	0x0088486c
  4a5700:	00884810 	.word	0x00884810
  4a5704:	0089f5f4 	.word	0x0089f5f4
  4a5708:	00884844 	.word	0x00884844
  4a570c:	008847d8 	.word	0x008847d8
  4a5710:	0089f5bc 	.word	0x0089f5bc
  4a5714:	0088480c 	.word	0x0088480c
  4a5718:	008847a8 	.word	0x008847a8
  4a571c:	0089f634 	.word	0x0089f634
  4a5720:	008847dc 	.word	0x008847dc
  4a5724:	00884780 	.word	0x00884780
  4a5728:	0089f60c 	.word	0x0089f60c
  4a572c:	008847b4 	.word	0x008847b4
  4a5730:	00884758 	.word	0x00884758
  4a5734:	0089f5e4 	.word	0x0089f5e4
  4a5738:	0088478c 	.word	0x0088478c
  4a573c:	00884734 	.word	0x00884734
  4a5740:	0089f518 	.word	0x0089f518
  4a5744:	00884768 	.word	0x00884768
  4a5748:	008846fc 	.word	0x008846fc
  4a574c:	0089f4e0 	.word	0x0089f4e0
  4a5750:	00884730 	.word	0x00884730
