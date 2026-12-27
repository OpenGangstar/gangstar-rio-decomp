/* _ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE
 * CGameFactory::createMaterial(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SMaterial*, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32103
 * Address: 0x0046c0c8  Size: 0x534
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameFactory; source candidate from embedded path
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Alias symbol indices: 32103
 * Status: analysis listing
 */

0046c0c8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE>:
  46c0c8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46c0cc:	e24dd054 	sub	sp, sp, #84	; 0x54
  46c0d0:	e28dc03c 	add	ip, sp, #60	; 0x3c
  46c0d4:	e59f94f8 	ldr	r9, [pc, #1272]	; 46c5d4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x50c>
  46c0d8:	e59d4078 	ldr	r4, [sp, #120]
  46c0dc:	e58d101c 	str	r1, [sp, #28]
  46c0e0:	e08f9009 	add	r9, pc, r9
  46c0e4:	e59f14ec 	ldr	r1, [pc, #1260]	; 46c5d8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x510>
  46c0e8:	e58d000c 	str	r0, [sp, #12]
  46c0ec:	e1a0000c 	mov	r0, ip
  46c0f0:	e58d2020 	str	r2, [sp, #32]
  46c0f4:	e08f1001 	add	r1, pc, r1
  46c0f8:	e28d204c 	add	r2, sp, #76	; 0x4c
  46c0fc:	e58d3024 	str	r3, [sp, #36]
  46c100:	e58dc008 	str	ip, [sp, #8]
  46c104:	ebfe208e 	bl	3f4344 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  46c108:	e5943010 	ldr	r3, [r4, #16]
  46c10c:	e3530000 	cmp	r3, #0	; 0x0
  46c110:	da000041 	ble	46c21c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x154>
  46c114:	e59f24c0 	ldr	r2, [pc, #1216]	; 46c5dc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x514>
  46c118:	e3a05000 	mov	r5, #0	; 0x0
  46c11c:	e28dc040 	add	ip, sp, #64	; 0x40
  46c120:	e59fb4b8 	ldr	fp, [pc, #1208]	; 46c5e0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x518>
  46c124:	e08f2002 	add	r2, pc, r2
  46c128:	e1a06005 	mov	r6, r5
  46c12c:	e58d2018 	str	r2, [sp, #24]
  46c130:	e28d7034 	add	r7, sp, #52	; 0x34
  46c134:	e28d2044 	add	r2, sp, #68	; 0x44
  46c138:	e58dc014 	str	ip, [sp, #20]
  46c13c:	e58d2010 	str	r2, [sp, #16]
  46c140:	ea000003 	b	46c154 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x8c>
  46c144:	e2866001 	add	r6, r6, #1	; 0x1
  46c148:	e2855018 	add	r5, r5, #24	; 0x18
  46c14c:	e1560003 	cmp	r6, r3
  46c150:	aa000031 	bge	46c21c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x154>
  46c154:	e5942014 	ldr	r2, [r4, #20]
  46c158:	e0822005 	add	r2, r2, r5
  46c15c:	e5921008 	ldr	r1, [r2, #8]
  46c160:	e351000d 	cmp	r1, #13	; 0xd
  46c164:	1afffff6 	bne	46c144 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x7c>
  46c168:	e5922014 	ldr	r2, [r2, #20]
  46c16c:	e5922000 	ldr	r2, [r2]
  46c170:	e3520000 	cmp	r2, #0	; 0x0
  46c174:	0afffff2 	beq	46c144 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x7c>
  46c178:	e5923000 	ldr	r3, [r2]
  46c17c:	e593000c 	ldr	r0, [r3, #12]
  46c180:	e3500000 	cmp	r0, #0	; 0x0
  46c184:	e58d0034 	str	r0, [sp, #52]
  46c188:	0a00001c 	beq	46c200 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x138>
  46c18c:	e2800004 	add	r0, r0, #4	; 0x4
  46c190:	e3a01001 	mov	r1, #1	; 0x1
  46c194:	ebfc6aa9 	bl	386c40 <__aeabi_uwrite8+0x610>
  46c198:	e59d3034 	ldr	r3, [sp, #52]
  46c19c:	e3530000 	cmp	r3, #0	; 0x0
  46c1a0:	0a000016 	beq	46c200 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x138>
  46c1a4:	e5930008 	ldr	r0, [r3, #8]
  46c1a8:	e59d303c 	ldr	r3, [sp, #60]
  46c1ac:	e1530000 	cmp	r3, r0
  46c1b0:	0a00000b 	beq	46c1e4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x11c>
  46c1b4:	e240000c 	sub	r0, r0, #12	; 0xc
  46c1b8:	e59d1010 	ldr	r1, [sp, #16]
  46c1bc:	e59d2014 	ldr	r2, [sp, #20]
  46c1c0:	eb009446 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  46c1c4:	e59da03c 	ldr	sl, [sp, #60]
  46c1c8:	e799300b 	ldr	r3, [r9, fp]
  46c1cc:	e24aa00c 	sub	sl, sl, #12	; 0xc
  46c1d0:	e15a0003 	cmp	sl, r3
  46c1d4:	e1a08000 	mov	r8, r0
  46c1d8:	1a0000f5 	bne	46c5b4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x4ec>
  46c1dc:	e1a00008 	mov	r0, r8
  46c1e0:	e58d803c 	str	r8, [sp, #60]
  46c1e4:	e510300c 	ldr	r3, [r0, #-12]
  46c1e8:	e3530000 	cmp	r3, #0	; 0x0
  46c1ec:	1a000003 	bne	46c200 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x138>
  46c1f0:	e59d0008 	ldr	r0, [sp, #8]
  46c1f4:	e3a02007 	mov	r2, #7	; 0x7
  46c1f8:	e59d1018 	ldr	r1, [sp, #24]
  46c1fc:	eb00988f 	bl	492440 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE6assignEPKcj>
  46c200:	e1a00007 	mov	r0, r7
  46c204:	e2866001 	add	r6, r6, #1	; 0x1
  46c208:	ebfe21e7 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  46c20c:	e5943010 	ldr	r3, [r4, #16]
  46c210:	e2855018 	add	r5, r5, #24	; 0x18
  46c214:	e1560003 	cmp	r6, r3
  46c218:	baffffcd 	blt	46c154 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x8c>
  46c21c:	e59fb3c0 	ldr	fp, [pc, #960]	; 46c5e4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x51c>
  46c220:	e799300b 	ldr	r3, [r9, fp]
  46c224:	e283a004 	add	sl, r3, #4	; 0x4
  46c228:	e5935008 	ldr	r5, [r3, #8]
  46c22c:	e3550000 	cmp	r5, #0	; 0x0
  46c230:	0a000013 	beq	46c284 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1bc>
  46c234:	e59d803c 	ldr	r8, [sp, #60]
  46c238:	e1a06004 	mov	r6, r4
  46c23c:	e518700c 	ldr	r7, [r8, #-12]
  46c240:	e5953010 	ldr	r3, [r5, #16]
  46c244:	e1a01008 	mov	r1, r8
  46c248:	e1a00003 	mov	r0, r3
  46c24c:	e513400c 	ldr	r4, [r3, #-12]
  46c250:	e1570004 	cmp	r7, r4
  46c254:	31a02007 	movcc	r2, r7
  46c258:	21a02004 	movcs	r2, r4
  46c25c:	ebfc12ac 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  46c260:	e3500000 	cmp	r0, #0	; 0x0
  46c264:	00670004 	rsbeq	r0, r7, r4
  46c268:	e3500000 	cmp	r0, #0	; 0x0
  46c26c:	a1a0a005 	movge	sl, r5
  46c270:	b595500c 	ldrlt	r5, [r5, #12]
  46c274:	a5955008 	ldrge	r5, [r5, #8]
  46c278:	e3550000 	cmp	r5, #0	; 0x0
  46c27c:	1affffef 	bne	46c240 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x178>
  46c280:	e1a04006 	mov	r4, r6
  46c284:	e799000b 	ldr	r0, [r9, fp]
  46c288:	e2805004 	add	r5, r0, #4	; 0x4
  46c28c:	e15a0005 	cmp	sl, r5
  46c290:	0a000004 	beq	46c2a8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x1e0>
  46c294:	e28a2010 	add	r2, sl, #16	; 0x10
  46c298:	e59d1008 	ldr	r1, [sp, #8]
  46c29c:	eb0097a0 	bl	492124 <_ZNKSt4lessISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEEEclERKS8_SB_>
  46c2a0:	e3500000 	cmp	r0, #0	; 0x0
  46c2a4:	11a0a005 	movne	sl, r5
  46c2a8:	e799300b 	ldr	r3, [r9, fp]
  46c2ac:	e2833004 	add	r3, r3, #4	; 0x4
  46c2b0:	e15a0003 	cmp	sl, r3
  46c2b4:	0a00000f 	beq	46c2f8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x230>
  46c2b8:	e59d0008 	ldr	r0, [sp, #8]
  46c2bc:	eb00d3ef 	bl	4a1280 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x37e0>
  46c2c0:	e59d200c 	ldr	r2, [sp, #12]
  46c2c4:	e5900000 	ldr	r0, [r0]
  46c2c8:	e3500000 	cmp	r0, #0	; 0x0
  46c2cc:	e5820000 	str	r0, [r2]
  46c2d0:	0a000001 	beq	46c2dc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x214>
  46c2d4:	e3a01001 	mov	r1, #1	; 0x1
  46c2d8:	ebfc6a58 	bl	386c40 <__aeabi_uwrite8+0x610>
  46c2dc:	e59d003c 	ldr	r0, [sp, #60]
  46c2e0:	e28d1048 	add	r1, sp, #72	; 0x48
  46c2e4:	e240000c 	sub	r0, r0, #12	; 0xc
  46c2e8:	ebfe6328 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  46c2ec:	e59d000c 	ldr	r0, [sp, #12]
  46c2f0:	e28dd054 	add	sp, sp, #84	; 0x54
  46c2f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46c2f8:	e59dc07c 	ldr	ip, [sp, #124]
  46c2fc:	e28da038 	add	sl, sp, #56	; 0x38
  46c300:	e59d3024 	ldr	r3, [sp, #36]
  46c304:	e1a0000a 	mov	r0, sl
  46c308:	e59d101c 	ldr	r1, [sp, #28]
  46c30c:	e59d2020 	ldr	r2, [sp, #32]
  46c310:	e88d1010 	stm	sp, {r4, ip}
  46c314:	eb0e8ab5 	bl	80edf0 <_ZN6glitch7collada15CColladaFactory14createMaterialERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_9SMaterialEPNS0_14CRootSceneNodeE>
  46c318:	e5943010 	ldr	r3, [r4, #16]
  46c31c:	e3530000 	cmp	r3, #0	; 0x0
  46c320:	d3a0b000 	movle	fp, #0	; 0x0
  46c324:	da00003e 	ble	46c424 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x35c>
  46c328:	e59f22b8 	ldr	r2, [pc, #696]	; 46c5e8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x520>
  46c32c:	e3a05000 	mov	r5, #0	; 0x0
  46c330:	e28dc030 	add	ip, sp, #48	; 0x30
  46c334:	e1a06005 	mov	r6, r5
  46c338:	e08f2002 	add	r2, pc, r2
  46c33c:	e58d2010 	str	r2, [sp, #16]
  46c340:	e59f22a4 	ldr	r2, [pc, #676]	; 46c5ec <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x524>
  46c344:	e1a0b005 	mov	fp, r5
  46c348:	e28d7034 	add	r7, sp, #52	; 0x34
  46c34c:	e58dc01c 	str	ip, [sp, #28]
  46c350:	e08f2002 	add	r2, pc, r2
  46c354:	e58d2014 	str	r2, [sp, #20]
  46c358:	e59f2290 	ldr	r2, [pc, #656]	; 46c5f0 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x528>
  46c35c:	e08f2002 	add	r2, pc, r2
  46c360:	e58d2018 	str	r2, [sp, #24]
  46c364:	e28d202c 	add	r2, sp, #44	; 0x2c
  46c368:	e58d2020 	str	r2, [sp, #32]
  46c36c:	ea000003 	b	46c380 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2b8>
  46c370:	e2866001 	add	r6, r6, #1	; 0x1
  46c374:	e2855018 	add	r5, r5, #24	; 0x18
  46c378:	e1560003 	cmp	r6, r3
  46c37c:	aa000028 	bge	46c424 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x35c>
  46c380:	e5942014 	ldr	r2, [r4, #20]
  46c384:	e0822005 	add	r2, r2, r5
  46c388:	e5921008 	ldr	r1, [r2, #8]
  46c38c:	e351000d 	cmp	r1, #13	; 0xd
  46c390:	1afffff6 	bne	46c370 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2a8>
  46c394:	e5922014 	ldr	r2, [r2, #20]
  46c398:	e5922000 	ldr	r2, [r2]
  46c39c:	e3520000 	cmp	r2, #0	; 0x0
  46c3a0:	0afffff2 	beq	46c370 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2a8>
  46c3a4:	e5923000 	ldr	r3, [r2]
  46c3a8:	e1a00007 	mov	r0, r7
  46c3ac:	e593100c 	ldr	r1, [r3, #12]
  46c3b0:	eb00ca2a 	bl	49ec60 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x11c0>
  46c3b4:	e59d8034 	ldr	r8, [sp, #52]
  46c3b8:	e3580000 	cmp	r8, #0	; 0x0
  46c3bc:	0a00000f 	beq	46c400 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x338>
  46c3c0:	e2888008 	add	r8, r8, #8	; 0x8
  46c3c4:	e59d1010 	ldr	r1, [sp, #16]
  46c3c8:	e1a00008 	mov	r0, r8
  46c3cc:	eb00ce2c 	bl	49fc84 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x21e4>
  46c3d0:	e3700001 	cmn	r0, #1	; 0x1
  46c3d4:	1a000066 	bne	46c574 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x4ac>
  46c3d8:	e1a00008 	mov	r0, r8
  46c3dc:	e59d1014 	ldr	r1, [sp, #20]
  46c3e0:	eb00ce27 	bl	49fc84 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x21e4>
  46c3e4:	e3700001 	cmn	r0, #1	; 0x1
  46c3e8:	1a000061 	bne	46c574 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x4ac>
  46c3ec:	e1a00008 	mov	r0, r8
  46c3f0:	e59d1018 	ldr	r1, [sp, #24]
  46c3f4:	eb00ce22 	bl	49fc84 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x21e4>
  46c3f8:	e3700001 	cmn	r0, #1	; 0x1
  46c3fc:	1a00005c 	bne	46c574 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x4ac>
  46c400:	e35b0000 	cmp	fp, #0	; 0x0
  46c404:	0a000026 	beq	46c4a4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3dc>
  46c408:	e1a00007 	mov	r0, r7
  46c40c:	e2866001 	add	r6, r6, #1	; 0x1
  46c410:	ebfe2165 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  46c414:	e5943010 	ldr	r3, [r4, #16]
  46c418:	e2855018 	add	r5, r5, #24	; 0x18
  46c41c:	e1560003 	cmp	r6, r3
  46c420:	baffffd6 	blt	46c380 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x2b8>
  46c424:	e59f31c8 	ldr	r3, [pc, #456]	; 46c5f4 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x52c>
  46c428:	e7993003 	ldr	r3, [r9, r3]
  46c42c:	e5d33000 	ldrb	r3, [r3]
  46c430:	e3530000 	cmp	r3, #0	; 0x0
  46c434:	0a000001 	beq	46c440 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x378>
  46c438:	e35b0000 	cmp	fp, #0	; 0x0
  46c43c:	0a00004e 	beq	46c57c <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x4b4>
  46c440:	e59d0008 	ldr	r0, [sp, #8]
  46c444:	eb00d38d 	bl	4a1280 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x37e0>
  46c448:	e59d4038 	ldr	r4, [sp, #56]
  46c44c:	e3540000 	cmp	r4, #0	; 0x0
  46c450:	e1a05000 	mov	r5, r0
  46c454:	0a000002 	beq	46c464 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x39c>
  46c458:	e1a00004 	mov	r0, r4
  46c45c:	e3a01001 	mov	r1, #1	; 0x1
  46c460:	ebfc69f6 	bl	386c40 <__aeabi_uwrite8+0x610>
  46c464:	e5950000 	ldr	r0, [r5]
  46c468:	e5854000 	str	r4, [r5]
  46c46c:	e3500000 	cmp	r0, #0	; 0x0
  46c470:	0a000000 	beq	46c478 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3b0>
  46c474:	ebfeca2a 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46c478:	e59d0038 	ldr	r0, [sp, #56]
  46c47c:	e59d300c 	ldr	r3, [sp, #12]
  46c480:	e3500000 	cmp	r0, #0	; 0x0
  46c484:	e5830000 	str	r0, [r3]
  46c488:	0a000001 	beq	46c494 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x3cc>
  46c48c:	ebfc7449 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  46c490:	e59d0038 	ldr	r0, [sp, #56]
  46c494:	e3500000 	cmp	r0, #0	; 0x0
  46c498:	0affff8f 	beq	46c2dc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x214>
  46c49c:	ebfeca20 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46c4a0:	eaffff8d 	b	46c2dc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x214>
  46c4a4:	e1a01007 	mov	r1, r7
  46c4a8:	e59d001c 	ldr	r0, [sp, #28]
  46c4ac:	ebfe2133 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  46c4b0:	e1a0000a 	mov	r0, sl
  46c4b4:	ebfe2170 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  46c4b8:	e2800004 	add	r0, r0, #4	; 0x4
  46c4bc:	eb007fd1 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  46c4c0:	e1a0300b 	mov	r3, fp
  46c4c4:	e3a01002 	mov	r1, #2	; 0x2
  46c4c8:	e1a0200b 	mov	r2, fp
  46c4cc:	eb0b8733 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  46c4d0:	e30f3fff 	movw	r3, #65535	; 0xffff
  46c4d4:	e1500003 	cmp	r0, r3
  46c4d8:	e1a08000 	mov	r8, r0
  46c4dc:	0a000005 	beq	46c4f8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x430>
  46c4e0:	e1a0000a 	mov	r0, sl
  46c4e4:	ebfe2164 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  46c4e8:	e1a01008 	mov	r1, r8
  46c4ec:	e1a0200b 	mov	r2, fp
  46c4f0:	e59d301c 	ldr	r3, [sp, #28]
  46c4f4:	eb0c5cd5 	bl	783850 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  46c4f8:	e59d001c 	ldr	r0, [sp, #28]
  46c4fc:	ebfe212a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  46c500:	e3e02000 	mvn	r2, #0	; 0x0
  46c504:	e1a0000a 	mov	r0, sl
  46c508:	e3a01006 	mov	r1, #6	; 0x6
  46c50c:	eb008f53 	bl	490260 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_>
  46c510:	e3e02000 	mvn	r2, #0	; 0x0
  46c514:	e3a01005 	mov	r1, #5	; 0x5
  46c518:	e1a0000a 	mov	r0, sl
  46c51c:	eb008f4f 	bl	490260 <_Z17setParamIfPresentIN6glitch5video6SColorEEvRN5boost13intrusive_ptrINS1_9CMaterialEEENS1_23E_SHADER_PARAMETER_TYPEET_>
  46c520:	eef67a00 	fconsts	s15, #96
  46c524:	e1a0000a 	mov	r0, sl
  46c528:	edcd7a0b 	fsts	s15, [sp, #44]
  46c52c:	ebfe2152 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  46c530:	e2800004 	add	r0, r0, #4	; 0x4
  46c534:	eb007fb3 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  46c538:	e3a02000 	mov	r2, #0	; 0x0
  46c53c:	e1a03002 	mov	r3, r2
  46c540:	e3a0100c 	mov	r1, #12	; 0xc
  46c544:	eb0b8715 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  46c548:	e30f3fff 	movw	r3, #65535	; 0xffff
  46c54c:	e1500003 	cmp	r0, r3
  46c550:	e1a08000 	mov	r8, r0
  46c554:	0affffab 	beq	46c408 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x340>
  46c558:	e1a0000a 	mov	r0, sl
  46c55c:	ebfe2146 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  46c560:	e1a01008 	mov	r1, r8
  46c564:	e3a02000 	mov	r2, #0	; 0x0
  46c568:	e59d3020 	ldr	r3, [sp, #32]
  46c56c:	eb0c5b98 	bl	7833d4 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  46c570:	eaffffa4 	b	46c408 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x340>
  46c574:	e3a0b001 	mov	fp, #1	; 0x1
  46c578:	eaffffa2 	b	46c408 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x340>
  46c57c:	e1a0000a 	mov	r0, sl
  46c580:	ebfe213d 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  46c584:	e2800004 	add	r0, r0, #4	; 0x4
  46c588:	eb007f9e 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  46c58c:	e59f1064 	ldr	r1, [pc, #100]	; 46c5f8 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x530>
  46c590:	e08f1001 	add	r1, pc, r1
  46c594:	eb0b86cc 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  46c598:	e35000ff 	cmp	r0, #255	; 0xff
  46c59c:	e1a04000 	mov	r4, r0
  46c5a0:	0affffa6 	beq	46c440 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x378>
  46c5a4:	e1a0000a 	mov	r0, sl
  46c5a8:	ebfe2133 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  46c5ac:	e5c04008 	strb	r4, [r0, #8]
  46c5b0:	eaffffa2 	b	46c440 <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x378>
  46c5b4:	e28a0008 	add	r0, sl, #8	; 0x8
  46c5b8:	e3e01000 	mvn	r1, #0	; 0x0
  46c5bc:	eb205e47 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  46c5c0:	e3500000 	cmp	r0, #0	; 0x0
  46c5c4:	caffff04 	bgt	46c1dc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x114>
  46c5c8:	e1a0000a 	mov	r0, sl
  46c5cc:	ebfc7fca 	bl	38c4fc <_Z10GlitchFreePv>
  46c5d0:	eaffff01 	b	46c1dc <_ZN12CGameFactory14createMaterialERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SMaterialEPNS1_14CRootSceneNodeE+0x114>
  46c5d4:	00a193c4 	.word	0x00a193c4
  46c5d8:	008cbd18 	.word	0x008cbd18
  46c5dc:	008cbce8 	.word	0x008cbce8
  46c5e0:	00002a74 	.word	0x00002a74
  46c5e4:	000025dc 	.word	0x000025dc
  46c5e8:	008cbadc 	.word	0x008cbadc
  46c5ec:	008cbad0 	.word	0x008cbad0
  46c5f0:	008e285c 	.word	0x008e285c
  46c5f4:	00000e64 	.word	0x00000e64
  46c5f8:	008cb89c 	.word	0x008cb89c
