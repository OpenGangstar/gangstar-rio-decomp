/* _Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE
 * ConstructScene(char const*, bool, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14660
 * Address: 0x00391180  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ConstructScene
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14660
 * Status: analysis listing
 */

00391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>:
  391180:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  391184:	e1a05001 	mov	r5, r1
  391188:	e59f1150 	ldr	r1, [pc, #336]	; 3912e0 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x160>
  39118c:	e24dd040 	sub	sp, sp, #64	; 0x40
  391190:	e59fc14c 	ldr	ip, [pc, #332]	; 3912e4 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x164>
  391194:	e1a04000 	mov	r4, r0
  391198:	e08f1001 	add	r1, pc, r1
  39119c:	e1a00005 	mov	r0, r5
  3911a0:	e79fc00c 	ldr	ip, [pc, ip]
  3911a4:	e1a06002 	mov	r6, r2
  3911a8:	e58dc02c 	str	ip, [sp, #44]
  3911ac:	e1a08003 	mov	r8, r3
  3911b0:	e3a03000 	mov	r3, #0	; 0x0
  3911b4:	e58d3038 	str	r3, [sp, #56]
  3911b8:	e58d3028 	str	r3, [sp, #40]
  3911bc:	e58d3030 	str	r3, [sp, #48]
  3911c0:	e58d3034 	str	r3, [sp, #52]
  3911c4:	ebff804c 	bl	3712fc <strstr@plt>
  3911c8:	e3500000 	cmp	r0, #0	; 0x0
  3911cc:	0a00003e 	beq	3912cc <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x14c>
  3911d0:	e28d7014 	add	r7, sp, #20	; 0x14
  3911d4:	e1a01005 	mov	r1, r5
  3911d8:	e1a02008 	mov	r2, r8
  3911dc:	e1a00007 	mov	r0, r7
  3911e0:	eb107f97 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  3911e4:	e59d0014 	ldr	r0, [sp, #20]
  3911e8:	e3500000 	cmp	r0, #0	; 0x0
  3911ec:	e58d0000 	str	r0, [sp]
  3911f0:	0a000002 	beq	391200 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x80>
  3911f4:	e2800004 	add	r0, r0, #4	; 0x4
  3911f8:	e3a01001 	mov	r1, #1	; 0x1
  3911fc:	ebffd68f 	bl	386c40 <__aeabi_uwrite8+0x610>
  391200:	e59d2000 	ldr	r2, [sp]
  391204:	e1a0000d 	mov	r0, sp
  391208:	e59d1028 	ldr	r1, [sp, #40]
  39120c:	e3a03000 	mov	r3, #0	; 0x0
  391210:	e58d3010 	str	r3, [sp, #16]
  391214:	e58d2028 	str	r2, [sp, #40]
  391218:	e59d202c 	ldr	r2, [sp, #44]
  39121c:	e58d3008 	str	r3, [sp, #8]
  391220:	e58d300c 	str	r3, [sp, #12]
  391224:	e58d2004 	str	r2, [sp, #4]
  391228:	e59d2018 	ldr	r2, [sp, #24]
  39122c:	e58d1000 	str	r1, [sp]
  391230:	e58d202c 	str	r2, [sp, #44]
  391234:	eb1080c8 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  391238:	e1a00007 	mov	r0, r7
  39123c:	eb1080c6 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  391240:	e59d3028 	ldr	r3, [sp, #40]
  391244:	e3530000 	cmp	r3, #0	; 0x0
  391248:	0a00001f 	beq	3912cc <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x14c>
  39124c:	e3560000 	cmp	r6, #0	; 0x0
  391250:	e28d5028 	add	r5, sp, #40	; 0x28
  391254:	03a06002 	moveq	r6, #2	; 0x2
  391258:	13a06003 	movne	r6, #3	; 0x3
  39125c:	eb0000d9 	bl	3915c8 <_Z14GetVideoDriverv>
  391260:	e1a03006 	mov	r3, r6
  391264:	e1a01005 	mov	r1, r5
  391268:	e1a02000 	mov	r2, r0
  39126c:	e28d003c 	add	r0, sp, #60	; 0x3c
  391270:	eb10a2c7 	bl	7b9d94 <_ZNK6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEj>
  391274:	e59d303c 	ldr	r3, [sp, #60]
  391278:	e3530000 	cmp	r3, #0	; 0x0
  39127c:	e5843000 	str	r3, [r4]
  391280:	0a000006 	beq	3912a0 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x120>
  391284:	e5932000 	ldr	r2, [r3]
  391288:	e3a01001 	mov	r1, #1	; 0x1
  39128c:	e512000c 	ldr	r0, [r2, #-12]
  391290:	e2800004 	add	r0, r0, #4	; 0x4
  391294:	e0830000 	add	r0, r3, r0
  391298:	ebffd668 	bl	386c40 <__aeabi_uwrite8+0x610>
  39129c:	e59d303c 	ldr	r3, [sp, #60]
  3912a0:	e3530000 	cmp	r3, #0	; 0x0
  3912a4:	0a000003 	beq	3912b8 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x138>
  3912a8:	e5932000 	ldr	r2, [r3]
  3912ac:	e512000c 	ldr	r0, [r2, #-12]
  3912b0:	e0830000 	add	r0, r3, r0
  3912b4:	ebffe0c8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3912b8:	e1a00005 	mov	r0, r5
  3912bc:	eb1080a6 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  3912c0:	e1a00004 	mov	r0, r4
  3912c4:	e28dd040 	add	sp, sp, #64	; 0x40
  3912c8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3912cc:	e1a00004 	mov	r0, r4
  3912d0:	e3a01000 	mov	r1, #0	; 0x0
  3912d4:	eb0222b3 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  3912d8:	e28d5028 	add	r5, sp, #40	; 0x28
  3912dc:	eafffff5 	b	3912b8 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE+0x138>
  3912e0:	009bd590 	.word	0x009bd590
  3912e4:	00af8968 	.word	0x00af8968
