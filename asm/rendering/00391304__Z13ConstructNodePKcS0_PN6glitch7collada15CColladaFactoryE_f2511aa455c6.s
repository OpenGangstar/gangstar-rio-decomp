/* _Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE
 * ConstructNode(char const*, char const*, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9096
 * Address: 0x00391304  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ConstructNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9096
 * Status: analysis listing
 */

00391304 <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE>:
  391304:	e92d4070 	push	{r4, r5, r6, lr}
  391308:	e24dd040 	sub	sp, sp, #64	; 0x40
  39130c:	e28d5014 	add	r5, sp, #20	; 0x14
  391310:	e1a06002 	mov	r6, r2
  391314:	e1a02003 	mov	r2, r3
  391318:	e59f3108 	ldr	r3, [pc, #264]	; 391428 <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE+0x124>
  39131c:	e1a04000 	mov	r4, r0
  391320:	e1a00005 	mov	r0, r5
  391324:	e79f3003 	ldr	r3, [pc, r3]
  391328:	e58d302c 	str	r3, [sp, #44]
  39132c:	e3a03000 	mov	r3, #0	; 0x0
  391330:	e58d3038 	str	r3, [sp, #56]
  391334:	e58d3028 	str	r3, [sp, #40]
  391338:	e58d3030 	str	r3, [sp, #48]
  39133c:	e58d3034 	str	r3, [sp, #52]
  391340:	eb107f3f 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  391344:	e59d0014 	ldr	r0, [sp, #20]
  391348:	e3500000 	cmp	r0, #0	; 0x0
  39134c:	e58d0000 	str	r0, [sp]
  391350:	0a000002 	beq	391360 <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE+0x5c>
  391354:	e2800004 	add	r0, r0, #4	; 0x4
  391358:	e3a01001 	mov	r1, #1	; 0x1
  39135c:	ebffd637 	bl	386c40 <__aeabi_uwrite8+0x610>
  391360:	e59d2000 	ldr	r2, [sp]
  391364:	e1a0000d 	mov	r0, sp
  391368:	e59d1028 	ldr	r1, [sp, #40]
  39136c:	e3a03000 	mov	r3, #0	; 0x0
  391370:	e58d3010 	str	r3, [sp, #16]
  391374:	e58d2028 	str	r2, [sp, #40]
  391378:	e59d202c 	ldr	r2, [sp, #44]
  39137c:	e88d000e 	stm	sp, {r1, r2, r3}
  391380:	e59d2018 	ldr	r2, [sp, #24]
  391384:	e58d300c 	str	r3, [sp, #12]
  391388:	e58d202c 	str	r2, [sp, #44]
  39138c:	eb108072 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  391390:	e1a00005 	mov	r0, r5
  391394:	eb108070 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  391398:	e59d1028 	ldr	r1, [sp, #40]
  39139c:	e3510000 	cmp	r1, #0	; 0x0
  3913a0:	0a00001c 	beq	391418 <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE+0x114>
  3913a4:	eb000087 	bl	3915c8 <_Z14GetVideoDriverv>
  3913a8:	e28d5028 	add	r5, sp, #40	; 0x28
  3913ac:	e1a03006 	mov	r3, r6
  3913b0:	e1a01005 	mov	r1, r5
  3913b4:	e1a02000 	mov	r2, r0
  3913b8:	e28d003c 	add	r0, sp, #60	; 0x3c
  3913bc:	eb1098ae 	bl	7b767c <_ZNK6glitch7collada16CColladaDatabase13constructNodeEPNS_5video12IVideoDriverEPKc>
  3913c0:	e59d303c 	ldr	r3, [sp, #60]
  3913c4:	e3530000 	cmp	r3, #0	; 0x0
  3913c8:	e5843000 	str	r3, [r4]
  3913cc:	0a000006 	beq	3913ec <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE+0xe8>
  3913d0:	e5932000 	ldr	r2, [r3]
  3913d4:	e3a01001 	mov	r1, #1	; 0x1
  3913d8:	e512000c 	ldr	r0, [r2, #-12]
  3913dc:	e2800004 	add	r0, r0, #4	; 0x4
  3913e0:	e0830000 	add	r0, r3, r0
  3913e4:	ebffd615 	bl	386c40 <__aeabi_uwrite8+0x610>
  3913e8:	e59d303c 	ldr	r3, [sp, #60]
  3913ec:	e3530000 	cmp	r3, #0	; 0x0
  3913f0:	0a000003 	beq	391404 <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE+0x100>
  3913f4:	e5932000 	ldr	r2, [r3]
  3913f8:	e512000c 	ldr	r0, [r2, #-12]
  3913fc:	e0830000 	add	r0, r3, r0
  391400:	ebffe075 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  391404:	e1a00005 	mov	r0, r5
  391408:	eb108053 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  39140c:	e1a00004 	mov	r0, r4
  391410:	e28dd040 	add	sp, sp, #64	; 0x40
  391414:	e8bd8070 	pop	{r4, r5, r6, pc}
  391418:	e1a00004 	mov	r0, r4
  39141c:	e28d5028 	add	r5, sp, #40	; 0x28
  391420:	eb022260 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  391424:	eafffff6 	b	391404 <_Z13ConstructNodePKcS0_PN6glitch7collada15CColladaFactoryE+0x100>
  391428:	00af87e4 	.word	0x00af87e4
