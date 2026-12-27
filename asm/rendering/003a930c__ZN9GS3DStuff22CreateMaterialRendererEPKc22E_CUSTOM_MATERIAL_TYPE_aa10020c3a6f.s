/* _ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE
 * GS3DStuff::CreateMaterialRenderer(char const*, E_CUSTOM_MATERIAL_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17924
 * Address: 0x003a930c  Size: 0x310
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 17924
 * Status: analysis listing
 */

003a930c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>:
  3a930c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a9310:	e24ddf41 	sub	sp, sp, #260	; 0x104
  3a9314:	e1a06000 	mov	r6, r0
  3a9318:	e59f42dc 	ldr	r4, [pc, #732]	; 3a95fc <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2f0>
  3a931c:	e58d100c 	str	r1, [sp, #12]
  3a9320:	ebffa0a8 	bl	3915c8 <_Z14GetVideoDriverv>
  3a9324:	e1a01006 	mov	r1, r6
  3a9328:	e08f4004 	add	r4, pc, r4
  3a932c:	e59050c4 	ldr	r5, [r0, #196]
  3a9330:	e1a00005 	mov	r0, r5
  3a9334:	eb0f5277 	bl	77dd18 <_ZNK6glitch4core6detail15SIDedCollectionIN5boost13intrusive_ptrINS_5video17CMaterialRendererEEEtLb0ENS5_6detail23materialrenderermanager11SPropertiesENS1_15sidedcollection12SValueTraitsEE5getIdEPKc>
  3a9338:	e30f3fff 	movw	r3, #65535	; 0xffff
  3a933c:	e1500003 	cmp	r0, r3
  3a9340:	0a000001 	beq	3a934c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x40>
  3a9344:	e28ddf41 	add	sp, sp, #260	; 0x104
  3a9348:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a934c:	e1a00005 	mov	r0, r5
  3a9350:	e1a01006 	mov	r1, r6
  3a9354:	e3a02001 	mov	r2, #1	; 0x1
  3a9358:	eb0e9c1d 	bl	7503d4 <_ZN6glitch5video24CMaterialRendererManager21beginMaterialRendererEPKcb>
  3a935c:	e3500000 	cmp	r0, #0	; 0x0
  3a9360:	0a000089 	beq	3a958c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x280>
  3a9364:	e28d101c 	add	r1, sp, #28	; 0x1c
  3a9368:	e58d1010 	str	r1, [sp, #16]
  3a936c:	e2818034 	add	r8, r1, #52	; 0x34
  3a9370:	e281200c 	add	r2, r1, #12	; 0xc
  3a9374:	e1a00008 	mov	r0, r8
  3a9378:	e58d2014 	str	r2, [sp, #20]
  3a937c:	eb227c14 	bl	c483d4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10298>
  3a9380:	e59f1278 	ldr	r1, [pc, #632]	; 3a9600 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2f4>
  3a9384:	e59d0010 	ldr	r0, [sp, #16]
  3a9388:	e3007843 	movw	r7, #2115	; 0x843
  3a938c:	e59fa270 	ldr	sl, [pc, #624]	; 3a9604 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2f8>
  3a9390:	e3487421 	movt	r7, #33825	; 0x8421
  3a9394:	e7941001 	ldr	r1, [r4, r1]
  3a9398:	e280b008 	add	fp, r0, #8	; 0x8
  3a939c:	e3a06000 	mov	r6, #0	; 0x0
  3a93a0:	e28d90eb 	add	r9, sp, #235	; 0xeb
  3a93a4:	e2811004 	add	r1, r1, #4	; 0x4
  3a93a8:	eb228142 	bl	c498b8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1177c>
  3a93ac:	e59f3254 	ldr	r3, [pc, #596]	; 3a9608 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2fc>
  3a93b0:	e59d0014 	ldr	r0, [sp, #20]
  3a93b4:	e7943003 	ldr	r3, [r4, r3]
  3a93b8:	e2832020 	add	r2, r3, #32	; 0x20
  3a93bc:	e58d2024 	str	r2, [sp, #36]
  3a93c0:	e283200c 	add	r2, r3, #12	; 0xc
  3a93c4:	e2833034 	add	r3, r3, #52	; 0x34
  3a93c8:	e58d201c 	str	r2, [sp, #28]
  3a93cc:	e58d3050 	str	r3, [sp, #80]
  3a93d0:	eb230fcb 	bl	c6d304 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x351c8>
  3a93d4:	e59f2230 	ldr	r2, [pc, #560]	; 3a960c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x300>
  3a93d8:	e1a00008 	mov	r0, r8
  3a93dc:	e59f322c 	ldr	r3, [pc, #556]	; 3a9610 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x304>
  3a93e0:	e3a0c018 	mov	ip, #24	; 0x18
  3a93e4:	e59d1014 	ldr	r1, [sp, #20]
  3a93e8:	e1a08005 	mov	r8, r5
  3a93ec:	e7942002 	ldr	r2, [r4, r2]
  3a93f0:	e7943003 	ldr	r3, [r4, r3]
  3a93f4:	e2822008 	add	r2, r2, #8	; 0x8
  3a93f8:	e58dc048 	str	ip, [sp, #72]
  3a93fc:	e283300c 	add	r3, r3, #12	; 0xc
  3a9400:	e58d2028 	str	r2, [sp, #40]
  3a9404:	e58d3014 	str	r3, [sp, #20]
  3a9408:	e58d304c 	str	r3, [sp, #76]
  3a940c:	eb227d15 	bl	c48868 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1072c>
  3a9410:	ebff2034 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  3a9414:	e794e00a 	ldr	lr, [r4, sl]
  3a9418:	e2866001 	add	r6, r6, #1	; 0x1
  3a941c:	e1a01009 	mov	r1, r9
  3a9420:	e3a02001 	mov	r2, #1	; 0x1
  3a9424:	e1a0c0a0 	lsr	ip, r0, #1
  3a9428:	e1a03000 	mov	r3, r0
  3a942c:	e1a0000b 	mov	r0, fp
  3a9430:	e08c5c97 	umull	r5, ip, r7, ip
  3a9434:	e1a0c22c 	lsr	ip, ip, #4
  3a9438:	e1a0530c 	lsl	r5, ip, #6
  3a943c:	e045c08c 	sub	ip, r5, ip, lsl #1
  3a9440:	e06cc003 	rsb	ip, ip, r3
  3a9444:	e7de300c 	ldrb	r3, [lr, ip]
  3a9448:	e5cd30eb 	strb	r3, [sp, #235]
  3a944c:	eb22f461 	bl	c665d8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2e49c>
  3a9450:	e356000e 	cmp	r6, #14	; 0xe
  3a9454:	1affffed 	bne	3a9410 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x104>
  3a9458:	e59d303c 	ldr	r3, [sp, #60]
  3a945c:	e1a05008 	mov	r5, r8
  3a9460:	e59d1014 	ldr	r1, [sp, #20]
  3a9464:	e3530000 	cmp	r3, #0	; 0x0
  3a9468:	e58d10e4 	str	r1, [sp, #228]
  3a946c:	0a00005d 	beq	3a95e8 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2dc>
  3a9470:	e59d2034 	ldr	r2, [sp, #52]
  3a9474:	e1530002 	cmp	r3, r2
  3a9478:	9a000047 	bls	3a959c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x290>
  3a947c:	e28d60dc 	add	r6, sp, #220	; 0xdc
  3a9480:	e1a02003 	mov	r2, r3
  3a9484:	e59d1038 	ldr	r1, [sp, #56]
  3a9488:	e28d30f0 	add	r3, sp, #240	; 0xf0
  3a948c:	e1a00006 	mov	r0, r6
  3a9490:	eb018283 	bl	409ea4 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1IPcEET_SA_RKS6_>
  3a9494:	e1a01006 	mov	r1, r6
  3a9498:	e28d00e4 	add	r0, sp, #228	; 0xe4
  3a949c:	eb012c6a 	bl	3f464c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEaSERKS7_>
  3a94a0:	e59d00dc 	ldr	r0, [sp, #220]
  3a94a4:	e28d10f8 	add	r1, sp, #248	; 0xf8
  3a94a8:	e240000c 	sub	r0, r0, #12	; 0xc
  3a94ac:	eb016eb7 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  3a94b0:	e59d0010 	ldr	r0, [sp, #16]
  3a94b4:	eb012c19 	bl	3f4520 <_ZNSt18basic_stringstreamIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  3a94b8:	e59d10e4 	ldr	r1, [sp, #228]
  3a94bc:	e3a02001 	mov	r2, #1	; 0x1
  3a94c0:	e1a00005 	mov	r0, r5
  3a94c4:	eb0e9c88 	bl	7506ec <_ZN6glitch5video24CMaterialRendererManager14beginTechniqueEPKcb>
  3a94c8:	e59d00e4 	ldr	r0, [sp, #228]
  3a94cc:	e28d10ec 	add	r1, sp, #236	; 0xec
  3a94d0:	e240000c 	sub	r0, r0, #12	; 0xc
  3a94d4:	eb016ead 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  3a94d8:	e59d100c 	ldr	r1, [sp, #12]
  3a94dc:	e2413014 	sub	r3, r1, #20	; 0x14
  3a94e0:	e351001a 	cmp	r1, #26	; 0x1a
  3a94e4:	13530001 	cmpne	r3, #1	; 0x1
  3a94e8:	9a000004 	bls	3a9500 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1f4>
  3a94ec:	e3510019 	cmp	r1, #25	; 0x19
  3a94f0:	13510016 	cmpne	r1, #22	; 0x16
  3a94f4:	13a02000 	movne	r2, #0	; 0x0
  3a94f8:	03a02001 	moveq	r2, #1	; 0x1
  3a94fc:	1a000033 	bne	3a95d0 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2c4>
  3a9500:	e59f310c 	ldr	r3, [pc, #268]	; 3a9614 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x308>
  3a9504:	e7940003 	ldr	r0, [r4, r3]
  3a9508:	ebff7e72 	bl	388ed8 <__emutls_get_address>
  3a950c:	e5903004 	ldr	r3, [r0, #4]
  3a9510:	e3530000 	cmp	r3, #0	; 0x0
  3a9514:	0a000015 	beq	3a9570 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x264>
  3a9518:	e59f00f8 	ldr	r0, [pc, #248]	; 3a9618 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x30c>
  3a951c:	e3a01001 	mov	r1, #1	; 0x1
  3a9520:	e1a04001 	mov	r4, r1
  3a9524:	e08f0000 	add	r0, pc, r0
  3a9528:	eb0ae70c 	bl	663160 <_ZN6glitch4core6detail22SSharedStringHeapEntry5SData3getEPKcb>
  3a952c:	e28d1c01 	add	r1, sp, #256	; 0x100
  3a9530:	e58d4004 	str	r4, [sp, #4]
  3a9534:	e3e0c000 	mvn	ip, #0	; 0x0
  3a9538:	e3a02002 	mov	r2, #2	; 0x2
  3a953c:	e58dc000 	str	ip, [sp]
  3a9540:	e3a0300d 	mov	r3, #13	; 0xd
  3a9544:	e5210028 	str	r0, [r1, #-40]!
  3a9548:	e1a00005 	mov	r0, r5
  3a954c:	eb0e9f62 	bl	7512dc <_ZN6glitch5video24CMaterialRendererManager20addParameterInternalERKNS_4core13SSharedStringENS0_23E_SHADER_PARAMETER_TYPEENS0_29E_SHADER_PARAMETER_VALUE_TYPEEjb>
  3a9550:	e59d00d8 	ldr	r0, [sp, #216]
  3a9554:	e3500000 	cmp	r0, #0	; 0x0
  3a9558:	0a000004 	beq	3a9570 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x264>
  3a955c:	e5903000 	ldr	r3, [r0]
  3a9560:	e1530004 	cmp	r3, r4
  3a9564:	da00001d 	ble	3a95e0 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x2d4>
  3a9568:	e1a01004 	mov	r1, r4
  3a956c:	ebff75c1 	bl	386c78 <__aeabi_uwrite8+0x648>
  3a9570:	e1a00005 	mov	r0, r5
  3a9574:	e3a01001 	mov	r1, #1	; 0x1
  3a9578:	e3a02000 	mov	r2, #0	; 0x0
  3a957c:	eb0e9e25 	bl	750e18 <_ZN6glitch5video24CMaterialRendererManager12endTechniqueEbt>
  3a9580:	e1a00005 	mov	r0, r5
  3a9584:	eb0ea448 	bl	7526ac <_ZN6glitch5video24CMaterialRendererManager19endMaterialRendererEv>
  3a9588:	eaffff6d 	b	3a9344 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x38>
  3a958c:	e1a00005 	mov	r0, r5
  3a9590:	e1a01006 	mov	r1, r6
  3a9594:	eb0f51df 	bl	77dd18 <_ZNK6glitch4core6detail15SIDedCollectionIN5boost13intrusive_ptrINS_5video17CMaterialRendererEEEtLb0ENS5_6detail23materialrenderermanager11SPropertiesENS1_15sidedcollection12SValueTraitsEE5getIdEPKc>
  3a9598:	eaffff69 	b	3a9344 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x38>
  3a959c:	e28d60e0 	add	r6, sp, #224	; 0xe0
  3a95a0:	e59d1038 	ldr	r1, [sp, #56]
  3a95a4:	e28d30f4 	add	r3, sp, #244	; 0xf4
  3a95a8:	e1a00006 	mov	r0, r6
  3a95ac:	eb01823c 	bl	409ea4 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1IPcEET_SA_RKS6_>
  3a95b0:	e1a01006 	mov	r1, r6
  3a95b4:	e28d00e4 	add	r0, sp, #228	; 0xe4
  3a95b8:	eb012c23 	bl	3f464c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEaSERKS7_>
  3a95bc:	e59d00e0 	ldr	r0, [sp, #224]
  3a95c0:	e28d10fc 	add	r1, sp, #252	; 0xfc
  3a95c4:	e240000c 	sub	r0, r0, #12	; 0xc
  3a95c8:	eb016e70 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  3a95cc:	eaffffb7 	b	3a94b0 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1a4>
  3a95d0:	e1a00005 	mov	r0, r5
  3a95d4:	e3a01001 	mov	r1, #1	; 0x1
  3a95d8:	eb0e9e0e 	bl	750e18 <_ZN6glitch5video24CMaterialRendererManager12endTechniqueEbt>
  3a95dc:	eaffffe7 	b	3a9580 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x274>
  3a95e0:	eb0ae858 	bl	663748 <_ZN6glitch4core6detail22SSharedStringHeapEntry5SData7releaseEPS3_>
  3a95e4:	eaffffe1 	b	3a9570 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x264>
  3a95e8:	e59d2010 	ldr	r2, [sp, #16]
  3a95ec:	e28d00e4 	add	r0, sp, #228	; 0xe4
  3a95f0:	e2821030 	add	r1, r2, #48	; 0x30
  3a95f4:	eb012c14 	bl	3f464c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEaSERKS7_>
  3a95f8:	eaffffac 	b	3a94b0 <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE+0x1a4>
  3a95fc:	00adc17c 	.word	0x00adc17c
  3a9600:	00001a20 	.word	0x00001a20
  3a9604:	00003188 	.word	0x00003188
  3a9608:	000008a4 	.word	0x000008a4
  3a960c:	000046d0 	.word	0x000046d0
  3a9610:	00002a74 	.word	0x00002a74
  3a9614:	00004818 	.word	0x00004818
  3a9618:	009826f0 	.word	0x009826f0
