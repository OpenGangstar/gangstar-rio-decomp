/* _ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE
 * CCustomSceneManager::setLowResCity(boost::intrusive_ptr<glitch::scene::ISceneNode> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33370
 * Address: 0x0046a1e0  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager; source candidate from embedded path
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Alias symbol indices: 33370
 * Status: analysis listing
 */

0046a1e0 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE>:
  46a1e0:	e92d4070 	push	{r4, r5, r6, lr}
  46a1e4:	e5903140 	ldr	r3, [r0, #320]
  46a1e8:	e24dd010 	sub	sp, sp, #16	; 0x10
  46a1ec:	e1a04000 	mov	r4, r0
  46a1f0:	e3530000 	cmp	r3, #0	; 0x0
  46a1f4:	e1a05001 	mov	r5, r1
  46a1f8:	0a000001 	beq	46a204 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x24>
  46a1fc:	e28dd010 	add	sp, sp, #16	; 0x10
  46a200:	e8bd8070 	pop	{r4, r5, r6, pc}
  46a204:	e5900010 	ldr	r0, [r0, #16]
  46a208:	e3500000 	cmp	r0, #0	; 0x0
  46a20c:	e58d000c 	str	r0, [sp, #12]
  46a210:	0a000002 	beq	46a220 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x40>
  46a214:	e2800004 	add	r0, r0, #4	; 0x4
  46a218:	e3a01001 	mov	r1, #1	; 0x1
  46a21c:	ebfc7287 	bl	386c40 <__aeabi_uwrite8+0x610>
  46a220:	e59f117c 	ldr	r1, [pc, #380]	; 46a3a4 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1c4>
  46a224:	e3002101 	movw	r2, #257	; 0x101
  46a228:	e3a03001 	mov	r3, #1	; 0x1
  46a22c:	e3a00f63 	mov	r0, #396	; 0x18c
  46a230:	e08f1001 	add	r1, pc, r1
  46a234:	ebfc881c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46a238:	e28d100c 	add	r1, sp, #12	; 0xc
  46a23c:	e2842018 	add	r2, r4, #24	; 0x18
  46a240:	e2843020 	add	r3, r4, #32	; 0x20
  46a244:	e284cf42 	add	ip, r4, #264	; 0x108
  46a248:	e58dc000 	str	ip, [sp]
  46a24c:	e284c01c 	add	ip, r4, #28	; 0x1c
  46a250:	e58dc004 	str	ip, [sp, #4]
  46a254:	e1a06000 	mov	r6, r0
  46a258:	ebfffdfd 	bl	469a54 <_ZN23CLowResCitySceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>
  46a25c:	e3560000 	cmp	r6, #0	; 0x0
  46a260:	0a000005 	beq	46a27c <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x9c>
  46a264:	e5963000 	ldr	r3, [r6]
  46a268:	e3a01001 	mov	r1, #1	; 0x1
  46a26c:	e5130010 	ldr	r0, [r3, #-16]
  46a270:	e2800004 	add	r0, r0, #4	; 0x4
  46a274:	e0860000 	add	r0, r6, r0
  46a278:	ebfc7270 	bl	386c40 <__aeabi_uwrite8+0x610>
  46a27c:	e5943140 	ldr	r3, [r4, #320]
  46a280:	e5846140 	str	r6, [r4, #320]
  46a284:	e3530000 	cmp	r3, #0	; 0x0
  46a288:	0a000003 	beq	46a29c <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0xbc>
  46a28c:	e5932000 	ldr	r2, [r3]
  46a290:	e5120010 	ldr	r0, [r2, #-16]
  46a294:	e0830000 	add	r0, r3, r0
  46a298:	ebfc7ccf 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46a29c:	e59d000c 	ldr	r0, [sp, #12]
  46a2a0:	e3500000 	cmp	r0, #0	; 0x0
  46a2a4:	0a000000 	beq	46a2ac <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0xcc>
  46a2a8:	ebfc7ccb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46a2ac:	e5946140 	ldr	r6, [r4, #320]
  46a2b0:	e3560000 	cmp	r6, #0	; 0x0
  46a2b4:	0a00001c 	beq	46a32c <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x14c>
  46a2b8:	e5963004 	ldr	r3, [r6, #4]
  46a2bc:	e3530000 	cmp	r3, #0	; 0x0
  46a2c0:	0a00002d 	beq	46a37c <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x19c>
  46a2c4:	e1a00003 	mov	r0, r3
  46a2c8:	e1a01005 	mov	r1, r5
  46a2cc:	e5933000 	ldr	r3, [r3]
  46a2d0:	e1a0e00f 	mov	lr, pc
  46a2d4:	e593f070 	ldr	pc, [r3, #112]
  46a2d8:	eb003995 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  46a2dc:	e5953000 	ldr	r3, [r5]
  46a2e0:	e3530000 	cmp	r3, #0	; 0x0
  46a2e4:	e1a04000 	mov	r4, r0
  46a2e8:	0a000019 	beq	46a354 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x174>
  46a2ec:	e28d5008 	add	r5, sp, #8	; 0x8
  46a2f0:	e1a01003 	mov	r1, r3
  46a2f4:	e3a02000 	mov	r2, #0	; 0x0
  46a2f8:	e5933000 	ldr	r3, [r3]
  46a2fc:	e1a00005 	mov	r0, r5
  46a300:	e1a0e00f 	mov	lr, pc
  46a304:	e593f08c 	ldr	pc, [r3, #140]
  46a308:	e1a00004 	mov	r0, r4
  46a30c:	e1a01005 	mov	r1, r5
  46a310:	e3a02000 	mov	r2, #0	; 0x0
  46a314:	eb003cde 	bl	479694 <_ZN21CStreamTextureManager19UpdateStreamTextureERKN5boost13intrusive_ptrIN6glitch5video9CMaterialEEEi>
  46a318:	e59d0008 	ldr	r0, [sp, #8]
  46a31c:	e3500000 	cmp	r0, #0	; 0x0
  46a320:	0affffb5 	beq	46a1fc <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1c>
  46a324:	ebfed27e 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46a328:	eaffffb3 	b	46a1fc <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1c>
  46a32c:	e59f0074 	ldr	r0, [pc, #116]	; 46a3a8 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1c8>
  46a330:	e3a010a6 	mov	r1, #166	; 0xa6
  46a334:	e59f2070 	ldr	r2, [pc, #112]	; 46a3ac <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1cc>
  46a338:	e59f3070 	ldr	r3, [pc, #112]	; 46a3b0 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1d0>
  46a33c:	e08f0000 	add	r0, pc, r0
  46a340:	e08f2002 	add	r2, pc, r2
  46a344:	e08f3003 	add	r3, pc, r3
  46a348:	ebfc1c0c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46a34c:	e5946140 	ldr	r6, [r4, #320]
  46a350:	eaffffd8 	b	46a2b8 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0xd8>
  46a354:	e59f0058 	ldr	r0, [pc, #88]	; 46a3b4 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1d4>
  46a358:	e3a010a6 	mov	r1, #166	; 0xa6
  46a35c:	e59f2054 	ldr	r2, [pc, #84]	; 46a3b8 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1d8>
  46a360:	e59f3054 	ldr	r3, [pc, #84]	; 46a3bc <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1dc>
  46a364:	e08f0000 	add	r0, pc, r0
  46a368:	e08f2002 	add	r2, pc, r2
  46a36c:	e08f3003 	add	r3, pc, r3
  46a370:	ebfc1c02 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46a374:	e5953000 	ldr	r3, [r5]
  46a378:	eaffffdb 	b	46a2ec <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x10c>
  46a37c:	e59f003c 	ldr	r0, [pc, #60]	; 46a3c0 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1e0>
  46a380:	e3a010a6 	mov	r1, #166	; 0xa6
  46a384:	e59f2038 	ldr	r2, [pc, #56]	; 46a3c4 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1e4>
  46a388:	e59f3038 	ldr	r3, [pc, #56]	; 46a3c8 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0x1e8>
  46a38c:	e08f0000 	add	r0, pc, r0
  46a390:	e08f2002 	add	r2, pc, r2
  46a394:	e08f3003 	add	r3, pc, r3
  46a398:	ebfc1bf8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46a39c:	e5963004 	ldr	r3, [r6, #4]
  46a3a0:	eaffffc7 	b	46a2c4 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE+0xe4>
  46a3a4:	008cdb50 	.word	0x008cdb50
  46a3a8:	008bfa58 	.word	0x008bfa58
  46a3ac:	008cf7c4 	.word	0x008cf7c4
  46a3b0:	008bfa8c 	.word	0x008bfa8c
  46a3b4:	008bfa30 	.word	0x008bfa30
  46a3b8:	008cf198 	.word	0x008cf198
  46a3bc:	008bfa64 	.word	0x008bfa64
  46a3c0:	008bfa08 	.word	0x008bfa08
  46a3c4:	008cf170 	.word	0x008cf170
  46a3c8:	008bfa3c 	.word	0x008bfa3c
