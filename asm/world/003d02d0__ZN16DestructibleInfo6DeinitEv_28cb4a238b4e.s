/* _ZN16DestructibleInfo6DeinitEv
 * DestructibleInfo::Deinit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4137
 * Address: 0x003d02d0  Size: 0x1f0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4137
 * Status: analysis listing
 */

003d02d0 <_ZN16DestructibleInfo6DeinitEv>:
  3d02d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3d02d4:	e590201c 	ldr	r2, [r0, #28]
  3d02d8:	e24dd010 	sub	sp, sp, #16	; 0x10
  3d02dc:	e1a04000 	mov	r4, r0
  3d02e0:	e3520000 	cmp	r2, #0	; 0x0
  3d02e4:	0a000004 	beq	3d02fc <_ZN16DestructibleInfo6DeinitEv+0x2c>
  3d02e8:	e3043745 	movw	r3, #18245	; 0x4745
  3d02ec:	e5921028 	ldr	r1, [r2, #40]
  3d02f0:	e3453345 	movt	r3, #21317	; 0x5345
  3d02f4:	e1510003 	cmp	r1, r3
  3d02f8:	0a000008 	beq	3d0320 <_ZN16DestructibleInfo6DeinitEv+0x50>
  3d02fc:	e3a03000 	mov	r3, #0	; 0x0
  3d0300:	e1a00004 	mov	r0, r4
  3d0304:	e5843020 	str	r3, [r4, #32]
  3d0308:	e5843000 	str	r3, [r4]
  3d030c:	e5843004 	str	r3, [r4, #4]
  3d0310:	e584301c 	str	r3, [r4, #28]
  3d0314:	ebfffd85 	bl	3cf930 <_Z19ReleaseDestructibleP16DestructibleInfo>
  3d0318:	e28dd010 	add	sp, sp, #16	; 0x10
  3d031c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3d0320:	e3a06000 	mov	r6, #0	; 0x0
  3d0324:	e5826020 	str	r6, [r2, #32]
  3d0328:	e590301c 	ldr	r3, [r0, #28]
  3d032c:	e5937010 	ldr	r7, [r3, #16]
  3d0330:	e1570006 	cmp	r7, r6
  3d0334:	0a000024 	beq	3d03cc <_ZN16DestructibleInfo6DeinitEv+0xfc>
  3d0338:	e5b750bc 	ldr	r5, [r7, #188]!
  3d033c:	e1550007 	cmp	r5, r7
  3d0340:	0a00000d 	beq	3d037c <_ZN16DestructibleInfo6DeinitEv+0xac>
  3d0344:	e3048f44 	movw	r8, #20292	; 0x4f44
  3d0348:	e344834c 	movt	r8, #17228	; 0x434c
  3d034c:	ea000002 	b	3d035c <_ZN16DestructibleInfo6DeinitEv+0x8c>
  3d0350:	e5955000 	ldr	r5, [r5]
  3d0354:	e1570005 	cmp	r7, r5
  3d0358:	0a00001e 	beq	3d03d8 <_ZN16DestructibleInfo6DeinitEv+0x108>
  3d035c:	e5956008 	ldr	r6, [r5, #8]
  3d0360:	e1a00006 	mov	r0, r6
  3d0364:	e5963000 	ldr	r3, [r6]
  3d0368:	e1a0e00f 	mov	lr, pc
  3d036c:	e593f014 	ldr	pc, [r3, #20]
  3d0370:	e1500008 	cmp	r0, r8
  3d0374:	1afffff5 	bne	3d0350 <_ZN16DestructibleInfo6DeinitEv+0x80>
  3d0378:	e594301c 	ldr	r3, [r4, #28]
  3d037c:	e5933024 	ldr	r3, [r3, #36]
  3d0380:	e3730001 	cmn	r3, #1	; 0x1
  3d0384:	0a000010 	beq	3d03cc <_ZN16DestructibleInfo6DeinitEv+0xfc>
  3d0388:	e28d200c 	add	r2, sp, #12	; 0xc
  3d038c:	e28d0004 	add	r0, sp, #4	; 0x4
  3d0390:	e286102c 	add	r1, r6, #44	; 0x2c
  3d0394:	e58d300c 	str	r3, [sp, #12]
  3d0398:	eb00d67f 	bl	405d9c <_ZN5boost13unordered_mapIjPN6glitch5scene13CLODStreamingINS2_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEES5_S5_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyE9SLODStateENS_4hashIjEESt8equal_toIjENS1_4core10SAllocatorISt4pairIKjSD_ELNS1_6memory13E_MEMORY_HINTE0EEEE4findERSL_>
  3d039c:	e5962044 	ldr	r2, [r6, #68]
  3d03a0:	e5963040 	ldr	r3, [r6, #64]
  3d03a4:	e59d5008 	ldr	r5, [sp, #8]
  3d03a8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3d03ac:	e1550003 	cmp	r5, r3
  3d03b0:	0a000005 	beq	3d03cc <_ZN16DestructibleInfo6DeinitEv+0xfc>
  3d03b4:	e1a00005 	mov	r0, r5
  3d03b8:	eb00ff59 	bl	410124 <_ZN5boost16unordered_detail27hash_table_data_unique_keysIN6glitch4core10SAllocatorISt4pairIKjPNS2_5scene13CLODStreamingINS7_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS7_25SProactiveMemoryAllocatorEEESA_SA_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyE9SLODStateEELNS2_6memory13E_MEMORY_HINTE0EEEE9get_valueEPNSN_6bucketE>
  3d03bc:	e5903004 	ldr	r3, [r0, #4]
  3d03c0:	e5d330d2 	ldrb	r3, [r3, #210]
  3d03c4:	e3530000 	cmp	r3, #0	; 0x0
  3d03c8:	1a000008 	bne	3d03f0 <_ZN16DestructibleInfo6DeinitEv+0x120>
  3d03cc:	e1a00004 	mov	r0, r4
  3d03d0:	eb0002ae 	bl	3d0e90 <_ZN16DestructibleInfo15RestoreGeometryEv>
  3d03d4:	eaffffc8 	b	3d02fc <_ZN16DestructibleInfo6DeinitEv+0x2c>
  3d03d8:	e594301c 	ldr	r3, [r4, #28]
  3d03dc:	e3a06000 	mov	r6, #0	; 0x0
  3d03e0:	e5933024 	ldr	r3, [r3, #36]
  3d03e4:	e3730001 	cmn	r3, #1	; 0x1
  3d03e8:	1affffe6 	bne	3d0388 <_ZN16DestructibleInfo6DeinitEv+0xb8>
  3d03ec:	eafffff6 	b	3d03cc <_ZN16DestructibleInfo6DeinitEv+0xfc>
  3d03f0:	e286807c 	add	r8, r6, #124	; 0x7c
  3d03f4:	e1a00008 	mov	r0, r8
  3d03f8:	eb14aba7 	bl	8fb29c <_ZN3glf8SpinLock4LockEv>
  3d03fc:	e1a00005 	mov	r0, r5
  3d0400:	eb00ff47 	bl	410124 <_ZN5boost16unordered_detail27hash_table_data_unique_keysIN6glitch4core10SAllocatorISt4pairIKjPNS2_5scene13CLODStreamingINS7_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS7_25SProactiveMemoryAllocatorEEESA_SA_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyE9SLODStateEELNS2_6memory13E_MEMORY_HINTE0EEEE9get_valueEPNSN_6bucketE>
  3d0404:	e5903004 	ldr	r3, [r0, #4]
  3d0408:	e1a00005 	mov	r0, r5
  3d040c:	e5935000 	ldr	r5, [r3]
  3d0410:	eb00ff43 	bl	410124 <_ZN5boost16unordered_detail27hash_table_data_unique_keysIN6glitch4core10SAllocatorISt4pairIKjPNS2_5scene13CLODStreamingINS7_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS7_25SProactiveMemoryAllocatorEEESA_SA_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyE9SLODStateEELNS2_6memory13E_MEMORY_HINTE0EEEE9get_valueEPNSN_6bucketE>
  3d0414:	e3a01001 	mov	r1, #1	; 0x1
  3d0418:	e5903004 	ldr	r3, [r0, #4]
  3d041c:	e0832205 	add	r2, r3, r5, lsl #4
  3d0420:	e2822028 	add	r2, r2, #40	; 0x28
  3d0424:	e5c310d1 	strb	r1, [r3, #209]
  3d0428:	e3a01000 	mov	r1, #0	; 0x0
  3d042c:	e5c310d2 	strb	r1, [r3, #210]
  3d0430:	e5927010 	ldr	r7, [r2, #16]
  3d0434:	e592500c 	ldr	r5, [r2, #12]
  3d0438:	e1550007 	cmp	r5, r7
  3d043c:	1a000003 	bne	3d0450 <_ZN16DestructibleInfo6DeinitEv+0x180>
  3d0440:	ea00001b 	b	3d04b4 <_ZN16DestructibleInfo6DeinitEv+0x1e4>
  3d0444:	e2855034 	add	r5, r5, #52	; 0x34
  3d0448:	e1570005 	cmp	r7, r5
  3d044c:	0a000018 	beq	3d04b4 <_ZN16DestructibleInfo6DeinitEv+0x1e4>
  3d0450:	e596c05c 	ldr	ip, [r6, #92]
  3d0454:	e3a03000 	mov	r3, #0	; 0x0
  3d0458:	e5951000 	ldr	r1, [r5]
  3d045c:	e3a02001 	mov	r2, #1	; 0x1
  3d0460:	e1a0000c 	mov	r0, ip
  3d0464:	e59cc000 	ldr	ip, [ip]
  3d0468:	e1a0e00f 	mov	lr, pc
  3d046c:	e59cf068 	ldr	pc, [ip, #104]
  3d0470:	e3500000 	cmp	r0, #0	; 0x0
  3d0474:	0afffff2 	beq	3d0444 <_ZN16DestructibleInfo6DeinitEv+0x174>
  3d0478:	e596305c 	ldr	r3, [r6, #92]
  3d047c:	e3a02000 	mov	r2, #0	; 0x0
  3d0480:	e5951000 	ldr	r1, [r5]
  3d0484:	e1a00003 	mov	r0, r3
  3d0488:	e5933000 	ldr	r3, [r3]
  3d048c:	e1a0e00f 	mov	lr, pc
  3d0490:	e593f054 	ldr	pc, [r3, #84]
  3d0494:	e596305c 	ldr	r3, [r6, #92]
  3d0498:	e5951000 	ldr	r1, [r5]
  3d049c:	e3a02001 	mov	r2, #1	; 0x1
  3d04a0:	e1a00003 	mov	r0, r3
  3d04a4:	e5933000 	ldr	r3, [r3]
  3d04a8:	e1a0e00f 	mov	lr, pc
  3d04ac:	e593f06c 	ldr	pc, [r3, #108]
  3d04b0:	eaffffe3 	b	3d0444 <_ZN16DestructibleInfo6DeinitEv+0x174>
  3d04b4:	e1a00008 	mov	r0, r8
  3d04b8:	eb14ab91 	bl	8fb304 <_ZN3glf8SpinLock6UnlockEv>
  3d04bc:	eaffffc2 	b	3d03cc <_ZN16DestructibleInfo6DeinitEv+0xfc>
