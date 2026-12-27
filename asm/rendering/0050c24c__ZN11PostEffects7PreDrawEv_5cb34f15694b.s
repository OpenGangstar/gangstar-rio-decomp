/* _ZN11PostEffects7PreDrawEv
 * PostEffects::PreDraw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16593
 * Address: 0x0050c24c  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostEffects; source candidate from embedded path
 * Source file candidate: PostEffects.cpp
 * Section: .text
 * Alias symbol indices: 16593
 * Status: analysis listing
 */

0050c24c <_ZN11PostEffects7PreDrawEv>:
  50c24c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  50c250:	e59f4180 	ldr	r4, [pc, #384]	; 50c3d8 <_ZN11PostEffects7PreDrawEv+0x18c>
  50c254:	e59f6180 	ldr	r6, [pc, #384]	; 50c3dc <_ZN11PostEffects7PreDrawEv+0x190>
  50c258:	e1a07000 	mov	r7, r0
  50c25c:	e08f4004 	add	r4, pc, r4
  50c260:	e794a006 	ldr	sl, [r4, r6]
  50c264:	e59a3000 	ldr	r3, [sl]
  50c268:	e3530000 	cmp	r3, #0	; 0x0
  50c26c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  50c270:	e5d3310e 	ldrb	r3, [r3, #270]
  50c274:	e3530000 	cmp	r3, #0	; 0x0
  50c278:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  50c27c:	e5902004 	ldr	r2, [r0, #4]
  50c280:	e59f8158 	ldr	r8, [pc, #344]	; 50c3e0 <_ZN11PostEffects7PreDrawEv+0x194>
  50c284:	e5925010 	ldr	r5, [r2, #16]
  50c288:	e7943008 	ldr	r3, [r4, r8]
  50c28c:	e59f2150 	ldr	r2, [pc, #336]	; 50c3e4 <_ZN11PostEffects7PreDrawEv+0x198>
  50c290:	e1a00005 	mov	r0, r5
  50c294:	e7941002 	ldr	r1, [r4, r2]
  50c298:	e5d32000 	ldrb	r2, [r3]
  50c29c:	e2722001 	rsbs	r2, r2, #1	; 0x1
  50c2a0:	33a02000 	movcc	r2, #0	; 0x0
  50c2a4:	e5c32000 	strb	r2, [r3]
  50c2a8:	e5953000 	ldr	r3, [r5]
  50c2ac:	e0811102 	add	r1, r1, r2, lsl #2
  50c2b0:	e1a0e00f 	mov	lr, pc
  50c2b4:	e593f070 	ldr	pc, [r3, #112]
  50c2b8:	ebfa14c2 	bl	3915c8 <_Z14GetVideoDriverv>
  50c2bc:	e59f1124 	ldr	r1, [pc, #292]	; 50c3e8 <_ZN11PostEffects7PreDrawEv+0x19c>
  50c2c0:	e08f1001 	add	r1, pc, r1
  50c2c4:	e59000d0 	ldr	r0, [r0, #208]
  50c2c8:	eb04abb1 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  50c2cc:	e30f3fff 	movw	r3, #65535	; 0xffff
  50c2d0:	e1500003 	cmp	r0, r3
  50c2d4:	e1a09000 	mov	r9, r0
  50c2d8:	0a000006 	beq	50c2f8 <_ZN11PostEffects7PreDrawEv+0xac>
  50c2dc:	ebfa14b9 	bl	3915c8 <_Z14GetVideoDriverv>
  50c2e0:	e59a3000 	ldr	r3, [sl]
  50c2e4:	e1a01009 	mov	r1, r9
  50c2e8:	e3a02000 	mov	r2, #0	; 0x0
  50c2ec:	e2833064 	add	r3, r3, #100	; 0x64
  50c2f0:	e59000d0 	ldr	r0, [r0, #208]
  50c2f4:	eb04bd1b 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  50c2f8:	ed977a02 	flds	s14, [r7, #8]
  50c2fc:	eeb87ac7 	fsitos	s14, s14
  50c300:	e7943006 	ldr	r3, [r4, r6]
  50c304:	e59f60e0 	ldr	r6, [pc, #224]	; 50c3ec <_ZN11PostEffects7PreDrawEv+0x1a0>
  50c308:	e5933000 	ldr	r3, [r3]
  50c30c:	edd37a19 	flds	s15, [r3, #100]
  50c310:	e7943006 	ldr	r3, [r4, r6]
  50c314:	ee677a27 	fmuls	s15, s14, s15
  50c318:	eefd7ae7 	ftosizs	s15, s15
  50c31c:	edc37a03 	fsts	s15, [r3, #12]
  50c320:	e59570b4 	ldr	r7, [r5, #180]
  50c324:	e5173004 	ldr	r3, [r7, #-4]
  50c328:	e3530000 	cmp	r3, #0	; 0x0
  50c32c:	0a00001f 	beq	50c3b0 <_ZN11PostEffects7PreDrawEv+0x164>
  50c330:	e1a00003 	mov	r0, r3
  50c334:	e7941006 	ldr	r1, [r4, r6]
  50c338:	e5933000 	ldr	r3, [r3]
  50c33c:	e1a0e00f 	mov	lr, pc
  50c340:	e593f00c 	ldr	pc, [r3, #12]
  50c344:	e5953000 	ldr	r3, [r5]
  50c348:	e1a00005 	mov	r0, r5
  50c34c:	e3e01000 	mvn	r1, #0	; 0x0
  50c350:	e1a0e00f 	mov	lr, pc
  50c354:	e593f08c 	ldr	pc, [r3, #140]
  50c358:	e59f1090 	ldr	r1, [pc, #144]	; 50c3f0 <_ZN11PostEffects7PreDrawEv+0x1a4>
  50c35c:	e59500d0 	ldr	r0, [r5, #208]
  50c360:	e08f1001 	add	r1, pc, r1
  50c364:	eb04ab8a 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  50c368:	e30f3fff 	movw	r3, #65535	; 0xffff
  50c36c:	e1500003 	cmp	r0, r3
  50c370:	e1a05000 	mov	r5, r0
  50c374:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  50c378:	ebfa1492 	bl	3915c8 <_Z14GetVideoDriverv>
  50c37c:	e7943008 	ldr	r3, [r4, r8]
  50c380:	e59fc06c 	ldr	ip, [pc, #108]	; 50c3f4 <_ZN11PostEffects7PreDrawEv+0x1a8>
  50c384:	e3a02000 	mov	r2, #0	; 0x0
  50c388:	e1a01005 	mov	r1, r5
  50c38c:	e5d33000 	ldrb	r3, [r3]
  50c390:	e794c00c 	ldr	ip, [r4, ip]
  50c394:	e1530002 	cmp	r3, r2
  50c398:	03a03004 	moveq	r3, #4	; 0x4
  50c39c:	11a03002 	movne	r3, r2
  50c3a0:	e08c3003 	add	r3, ip, r3
  50c3a4:	e59000d0 	ldr	r0, [r0, #208]
  50c3a8:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  50c3ac:	ea04bd59 	b	63b918 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  50c3b0:	e59f0040 	ldr	r0, [pc, #64]	; 50c3f8 <_ZN11PostEffects7PreDrawEv+0x1ac>
  50c3b4:	e3a010a6 	mov	r1, #166	; 0xa6
  50c3b8:	e59f203c 	ldr	r2, [pc, #60]	; 50c3fc <_ZN11PostEffects7PreDrawEv+0x1b0>
  50c3bc:	e59f303c 	ldr	r3, [pc, #60]	; 50c400 <_ZN11PostEffects7PreDrawEv+0x1b4>
  50c3c0:	e08f0000 	add	r0, pc, r0
  50c3c4:	e08f2002 	add	r2, pc, r2
  50c3c8:	e08f3003 	add	r3, pc, r3
  50c3cc:	ebf993eb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  50c3d0:	e5173004 	ldr	r3, [r7, #-4]
  50c3d4:	eaffffd5 	b	50c330 <_ZN11PostEffects7PreDrawEv+0xe4>
  50c3d8:	00979248 	.word	0x00979248
  50c3dc:	000019f8 	.word	0x000019f8
  50c3e0:	000021e4 	.word	0x000021e4
  50c3e4:	000028e4 	.word	0x000028e4
  50c3e8:	00837e6c 	.word	0x00837e6c
  50c3ec:	000043fc 	.word	0x000043fc
  50c3f0:	00837de0 	.word	0x00837de0
  50c3f4:	00000848 	.word	0x00000848
  50c3f8:	0081d9d4 	.word	0x0081d9d4
  50c3fc:	00838760 	.word	0x00838760
  50c400:	0081da08 	.word	0x0081da08
