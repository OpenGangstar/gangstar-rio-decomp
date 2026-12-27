/* _ZN14CStreamTexture18loadHighResMipmapsEb
 * CStreamTexture::loadHighResMipmaps(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32024
 * Address: 0x0047713c  Size: 0x2fc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 32024
 * Status: analysis listing
 */

0047713c <_ZN14CStreamTexture18loadHighResMipmapsEb>:
  47713c:	e1a02000 	mov	r2, r0
  477140:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  477144:	e5b230b0 	ldr	r3, [r2, #176]!
  477148:	e59f52b8 	ldr	r5, [pc, #696]	; 477408 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2cc>
  47714c:	e1a04000 	mov	r4, r0
  477150:	e1530002 	cmp	r3, r2
  477154:	e24dd020 	sub	sp, sp, #32	; 0x20
  477158:	e08f5005 	add	r5, pc, r5
  47715c:	03a00000 	moveq	r0, #0	; 0x0
  477160:	0a00005d 	beq	4772dc <_ZN14CStreamTexture18loadHighResMipmapsEb+0x1a0>
  477164:	e5933000 	ldr	r3, [r3]
  477168:	e1520003 	cmp	r2, r3
  47716c:	1afffffc 	bne	477164 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x28>
  477170:	e5940078 	ldr	r0, [r4, #120]
  477174:	e28d2014 	add	r2, sp, #20	; 0x14
  477178:	e28d1010 	add	r1, sp, #16	; 0x10
  47717c:	e28d6020 	add	r6, sp, #32	; 0x20
  477180:	e240000c 	sub	r0, r0, #12	; 0xc
  477184:	ebfe37c5 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  477188:	e58d000c 	str	r0, [sp, #12]
  47718c:	ebfc690d 	bl	3915c8 <_Z14GetVideoDriverv>
  477190:	e59f3274 	ldr	r3, [pc, #628]	; 47740c <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2d0>
  477194:	e7953003 	ldr	r3, [r5, r3]
  477198:	e283300c 	add	r3, r3, #12	; 0xc
  47719c:	e59050c8 	ldr	r5, [r0, #200]
  4771a0:	e5263018 	str	r3, [r6, #-24]!
  4771a4:	e1a00006 	mov	r0, r6
  4771a8:	e59d300c 	ldr	r3, [sp, #12]
  4771ac:	e513100c 	ldr	r1, [r3, #-12]
  4771b0:	e281100b 	add	r1, r1, #11	; 0xb
  4771b4:	ebfe63af 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  4771b8:	e59d3008 	ldr	r3, [sp, #8]
  4771bc:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  4771c0:	e3432fff 	movt	r2, #16383	; 0x3fff
  4771c4:	e243100c 	sub	r1, r3, #12	; 0xc
  4771c8:	e513000c 	ldr	r0, [r3, #-12]
  4771cc:	e0602002 	rsb	r2, r0, r2
  4771d0:	e352000a 	cmp	r2, #10	; 0xa
  4771d4:	9a000088 	bls	4773fc <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2c0>
  4771d8:	e5912004 	ldr	r2, [r1, #4]
  4771dc:	e280700b 	add	r7, r0, #11	; 0xb
  4771e0:	e1570002 	cmp	r7, r2
  4771e4:	9a00003e 	bls	4772e4 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x1a8>
  4771e8:	e59f8220 	ldr	r8, [pc, #544]	; 477410 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2d4>
  4771ec:	e08f8008 	add	r8, pc, r8
  4771f0:	e1530008 	cmp	r3, r8
  4771f4:	8a000002 	bhi	477204 <_ZN14CStreamTexture18loadHighResMipmapsEb+0xc8>
  4771f8:	e0830000 	add	r0, r3, r0
  4771fc:	e1500008 	cmp	r0, r8
  477200:	2a00003d 	bcs	4772fc <_ZN14CStreamTexture18loadHighResMipmapsEb+0x1c0>
  477204:	e1a00006 	mov	r0, r6
  477208:	e1a01007 	mov	r1, r7
  47720c:	ebfe6399 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  477210:	e59d3008 	ldr	r3, [sp, #8]
  477214:	e59f11f8 	ldr	r1, [pc, #504]	; 477414 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2d8>
  477218:	e513000c 	ldr	r0, [r3, #-12]
  47721c:	e08f1001 	add	r1, pc, r1
  477220:	e0830000 	add	r0, r3, r0
  477224:	e3a0200b 	mov	r2, #11	; 0xb
  477228:	eb007339 	bl	493f14 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7_M_copyEPcPKcj>
  47722c:	e59d3008 	ldr	r3, [sp, #8]
  477230:	e3a08000 	mov	r8, #0	; 0x0
  477234:	e1a00006 	mov	r0, r6
  477238:	e243200c 	sub	r2, r3, #12	; 0xc
  47723c:	e28d6004 	add	r6, sp, #4	; 0x4
  477240:	e082c007 	add	ip, r2, r7
  477244:	e28d100c 	add	r1, sp, #12	; 0xc
  477248:	e5828008 	str	r8, [r2, #8]
  47724c:	e503700c 	str	r7, [r3, #-12]
  477250:	e5cc800c 	strb	r8, [ip, #12]
  477254:	eb006c4c 	bl	49238c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendERKS3_>
  477258:	e1a03008 	mov	r3, r8
  47725c:	e59d2008 	ldr	r2, [sp, #8]
  477260:	e1a01005 	mov	r1, r5
  477264:	e1a00006 	mov	r0, r6
  477268:	eb0b8415 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  47726c:	e1a01006 	mov	r1, r6
  477270:	e284009c 	add	r0, r4, #156	; 0x9c
  477274:	eb005450 	bl	48c3bc <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  477278:	e1a00006 	mov	r0, r6
  47727c:	ebfdf5ca 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  477280:	e59d0008 	ldr	r0, [sp, #8]
  477284:	e28d101c 	add	r1, sp, #28	; 0x1c
  477288:	e240000c 	sub	r0, r0, #12	; 0xc
  47728c:	ebfe3773 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  477290:	e594309c 	ldr	r3, [r4, #156]
  477294:	e1530008 	cmp	r3, r8
  477298:	0a00001f 	beq	47731c <_ZN14CStreamTexture18loadHighResMipmapsEb+0x1e0>
  47729c:	e5d430cc 	ldrb	r3, [r4, #204]
  4772a0:	e1530008 	cmp	r3, r8
  4772a4:	0a000005 	beq	4772c0 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x184>
  4772a8:	e5d43095 	ldrb	r3, [r4, #149]
  4772ac:	e1530008 	cmp	r3, r8
  4772b0:	0a000002 	beq	4772c0 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x184>
  4772b4:	e5943084 	ldr	r3, [r4, #132]
  4772b8:	e3530001 	cmp	r3, #1	; 0x1
  4772bc:	0a000034 	beq	477394 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x258>
  4772c0:	e3a03001 	mov	r3, #1	; 0x1
  4772c4:	e5843084 	str	r3, [r4, #132]
  4772c8:	e59d000c 	ldr	r0, [sp, #12]
  4772cc:	e28d1018 	add	r1, sp, #24	; 0x18
  4772d0:	e240000c 	sub	r0, r0, #12	; 0xc
  4772d4:	ebfe3761 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4772d8:	e3a00001 	mov	r0, #1	; 0x1
  4772dc:	e28dd020 	add	sp, sp, #32	; 0x20
  4772e0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4772e4:	e5912008 	ldr	r2, [r1, #8]
  4772e8:	e3520000 	cmp	r2, #0	; 0x0
  4772ec:	caffffbd 	bgt	4771e8 <_ZN14CStreamTexture18loadHighResMipmapsEb+0xac>
  4772f0:	e59f1120 	ldr	r1, [pc, #288]	; 477418 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2dc>
  4772f4:	e08f1001 	add	r1, pc, r1
  4772f8:	eaffffc8 	b	477220 <_ZN14CStreamTexture18loadHighResMipmapsEb+0xe4>
  4772fc:	e1a00006 	mov	r0, r6
  477300:	e1a01007 	mov	r1, r7
  477304:	e0638008 	rsb	r8, r3, r8
  477308:	ebfe635a 	bl	410078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7reserveEj>
  47730c:	e59d3008 	ldr	r3, [sp, #8]
  477310:	e0831008 	add	r1, r3, r8
  477314:	e513000c 	ldr	r0, [r3, #-12]
  477318:	eaffffc0 	b	477220 <_ZN14CStreamTexture18loadHighResMipmapsEb+0xe4>
  47731c:	e28d5020 	add	r5, sp, #32	; 0x20
  477320:	e59f10f4 	ldr	r1, [pc, #244]	; 47741c <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2e0>
  477324:	e5843084 	str	r3, [r4, #132]
  477328:	e30023cb 	movw	r2, #971	; 0x3cb
  47732c:	e3a03001 	mov	r3, #1	; 0x1
  477330:	e5254020 	str	r4, [r5, #-32]!
  477334:	e08f1001 	add	r1, pc, r1
  477338:	e3a00038 	mov	r0, #56	; 0x38
  47733c:	ebfc53da 	bl	38c2ac <_Z11CustomAllocjPKcii>
  477340:	e1a0100d 	mov	r1, sp
  477344:	e1a04000 	mov	r4, r0
  477348:	eb00a903 	bl	4a175c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3cbc>
  47734c:	e59f30cc 	ldr	r3, [pc, #204]	; 477420 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2e4>
  477350:	e79f3003 	ldr	r3, [pc, r3]
  477354:	e1540003 	cmp	r4, r3
  477358:	0a000008 	beq	477380 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x244>
  47735c:	e3530000 	cmp	r3, #0	; 0x0
  477360:	0a000003 	beq	477374 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x238>
  477364:	e1a00003 	mov	r0, r3
  477368:	e5933000 	ldr	r3, [r3]
  47736c:	e1a0e00f 	mov	lr, pc
  477370:	e593f004 	ldr	pc, [r3, #4]
  477374:	e59f30a8 	ldr	r3, [pc, #168]	; 477424 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2e8>
  477378:	e08f3003 	add	r3, pc, r3
  47737c:	e5834000 	str	r4, [r3]
  477380:	e1a00004 	mov	r0, r4
  477384:	e5943000 	ldr	r3, [r4]
  477388:	e1a0e00f 	mov	lr, pc
  47738c:	e593f008 	ldr	pc, [r3, #8]
  477390:	eaffffcc 	b	4772c8 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x18c>
  477394:	e28d5020 	add	r5, sp, #32	; 0x20
  477398:	e59f1088 	ldr	r1, [pc, #136]	; 477428 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2ec>
  47739c:	e30023c3 	movw	r2, #963	; 0x3c3
  4773a0:	e3a00002 	mov	r0, #2	; 0x2
  4773a4:	e5254020 	str	r4, [r5, #-32]!
  4773a8:	e08f1001 	add	r1, pc, r1
  4773ac:	e5840084 	str	r0, [r4, #132]
  4773b0:	e3a00038 	mov	r0, #56	; 0x38
  4773b4:	ebfc53bc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4773b8:	e1a0100d 	mov	r1, sp
  4773bc:	e1a04000 	mov	r4, r0
  4773c0:	eb00a8e5 	bl	4a175c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3cbc>
  4773c4:	e59f3060 	ldr	r3, [pc, #96]	; 47742c <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2f0>
  4773c8:	e79f3003 	ldr	r3, [pc, r3]
  4773cc:	e1540003 	cmp	r4, r3
  4773d0:	0affffea 	beq	477380 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x244>
  4773d4:	e1530008 	cmp	r3, r8
  4773d8:	0a000003 	beq	4773ec <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2b0>
  4773dc:	e1a00003 	mov	r0, r3
  4773e0:	e5933000 	ldr	r3, [r3]
  4773e4:	e1a0e00f 	mov	lr, pc
  4773e8:	e593f004 	ldr	pc, [r3, #4]
  4773ec:	e59f303c 	ldr	r3, [pc, #60]	; 477430 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2f4>
  4773f0:	e08f3003 	add	r3, pc, r3
  4773f4:	e5834000 	str	r4, [r3]
  4773f8:	eaffffe0 	b	477380 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x244>
  4773fc:	e59f0030 	ldr	r0, [pc, #48]	; 477434 <_ZN14CStreamTexture18loadHighResMipmapsEb+0x2f8>
  477400:	e08f0000 	add	r0, pc, r0
  477404:	eb1f0849 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  477408:	00a0e34c 	.word	0x00a0e34c
  47740c:	000041b8 	.word	0x000041b8
  477410:	008c1498 	.word	0x008c1498
  477414:	008c1468 	.word	0x008c1468
  477418:	008c1390 	.word	0x008c1390
  47741c:	008c135c 	.word	0x008c135c
  477420:	00ba8674 	.word	0x00ba8674
  477424:	00ba864c 	.word	0x00ba864c
  477428:	008c12e8 	.word	0x008c12e8
  47742c:	00ba8600 	.word	0x00ba8600
  477430:	00ba85d8 	.word	0x00ba85d8
  477434:	008b59b0 	.word	0x008b59b0
