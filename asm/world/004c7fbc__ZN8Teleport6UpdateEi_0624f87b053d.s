/* _ZN8Teleport6UpdateEi
 * Teleport::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2713
 * Address: 0x004c7fbc  Size: 0x4c8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2713
 * Status: analysis listing
 */

004c7fbc <_ZN8Teleport6UpdateEi>:
  4c7fbc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c7fc0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4c7fc4:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4c7fc8:	e1a07000 	mov	r7, r0
  4c7fcc:	e1a06001 	mov	r6, r1
  4c7fd0:	ebfb2312 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4c7fd4:	e59f4470 	ldr	r4, [pc, #1136]	; 4c844c <_ZN8Teleport6UpdateEi+0x490>
  4c7fd8:	e08f4004 	add	r4, pc, r4
  4c7fdc:	e5d035a8 	ldrb	r3, [r0, #1448]
  4c7fe0:	e3530000 	cmp	r3, #0	; 0x0
  4c7fe4:	0a000005 	beq	4c8000 <_ZN8Teleport6UpdateEi+0x44>
  4c7fe8:	e5973008 	ldr	r3, [r7, #8]
  4c7fec:	e3130002 	tst	r3, #2	; 0x2
  4c7ff0:	1a0000a6 	bne	4c8290 <_ZN8Teleport6UpdateEi+0x2d4>
  4c7ff4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4c7ff8:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4c7ffc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c8000:	e1a01007 	mov	r1, r7
  4c8004:	e5973000 	ldr	r3, [r7]
  4c8008:	e28d001c 	add	r0, sp, #28	; 0x1c
  4c800c:	e1a0e00f 	mov	lr, pc
  4c8010:	e593f06c 	ldr	pc, [r3, #108]
  4c8014:	eb00e562 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4c8018:	eb00efe6 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  4c801c:	e5903000 	ldr	r3, [r0]
  4c8020:	e1a0e00f 	mov	lr, pc
  4c8024:	e593f0a4 	ldr	pc, [r3, #164]
  4c8028:	e5d73097 	ldrb	r3, [r7, #151]
  4c802c:	ed9d9a07 	flds	s18, [sp, #28]
  4c8030:	eddd8a08 	flds	s17, [sp, #32]
  4c8034:	e3530000 	cmp	r3, #0	; 0x0
  4c8038:	ed9daa09 	flds	s20, [sp, #36]
  4c803c:	edd0aa02 	flds	s21, [r0, #8]
  4c8040:	edd09a00 	flds	s19, [r0]
  4c8044:	ed908a01 	flds	s16, [r0, #4]
  4c8048:	1a0000bd 	bne	4c8344 <_ZN8Teleport6UpdateEi+0x388>
  4c804c:	ee388ac8 	fsubs	s16, s17, s16
  4c8050:	e5973008 	ldr	r3, [r7, #8]
  4c8054:	e3130002 	tst	r3, #2	; 0x2
  4c8058:	ee687a08 	fmuls	s15, s16, s16
  4c805c:	ee399a69 	fsubs	s18, s18, s19
  4c8060:	ee497a09 	fmacs	s15, s18, s18
  4c8064:	ee3aaa6a 	fsubs	s20, s20, s21
  4c8068:	ee4a7a0a 	fmacs	s15, s20, s20
  4c806c:	0a00009e 	beq	4c82ec <_ZN8Teleport6UpdateEi+0x330>
  4c8070:	ed9f7af4 	flds	s14, [pc, #976]
  4c8074:	eef47ac7 	fcmpes	s15, s14
  4c8078:	eef1fa10 	fmstat
  4c807c:	da000013 	ble	4c80d0 <_ZN8Teleport6UpdateEi+0x114>
  4c8080:	e3c33002 	bic	r3, r3, #2	; 0x2
  4c8084:	e5873008 	str	r3, [r7, #8]
  4c8088:	e59f33c0 	ldr	r3, [pc, #960]	; 4c8450 <_ZN8Teleport6UpdateEi+0x494>
  4c808c:	e28d502c 	add	r5, sp, #44	; 0x2c
  4c8090:	e7940003 	ldr	r0, [r4, r3]
  4c8094:	ebfc9857 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4c8098:	e5971024 	ldr	r1, [r7, #36]
  4c809c:	e1a08000 	mov	r8, r0
  4c80a0:	e1a00005 	mov	r0, r5
  4c80a4:	e5983000 	ldr	r3, [r8]
  4c80a8:	e593a074 	ldr	sl, [r3, #116]
  4c80ac:	eb015552 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  4c80b0:	e1a00008 	mov	r0, r8
  4c80b4:	e1a01005 	mov	r1, r5
  4c80b8:	e12fff3a 	blx	sl
  4c80bc:	e1a00005 	mov	r0, r5
  4c80c0:	ebfcb2fe 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  4c80c4:	e5973008 	ldr	r3, [r7, #8]
  4c80c8:	e3130002 	tst	r3, #2	; 0x2
  4c80cc:	0affffc8 	beq	4c7ff4 <_ZN8Teleport6UpdateEi+0x38>
  4c80d0:	e59f837c 	ldr	r8, [pc, #892]	; 4c8454 <_ZN8Teleport6UpdateEi+0x498>
  4c80d4:	e1a01006 	mov	r1, r6
  4c80d8:	e1a00007 	mov	r0, r7
  4c80dc:	e28d6010 	add	r6, sp, #16	; 0x10
  4c80e0:	ebfefa6b 	bl	486a94 <_ZN10Checkpoint6UpdateEi>
  4c80e4:	e28d5004 	add	r5, sp, #4	; 0x4
  4c80e8:	e794a008 	ldr	sl, [r4, r8]
  4c80ec:	e1a00006 	mov	r0, r6
  4c80f0:	e59a3000 	ldr	r3, [sl]
  4c80f4:	e1a01003 	mov	r1, r3
  4c80f8:	e5933000 	ldr	r3, [r3]
  4c80fc:	e1a0e00f 	mov	lr, pc
  4c8100:	e593f06c 	ldr	pc, [r3, #108]
  4c8104:	e5973000 	ldr	r3, [r7]
  4c8108:	e1a00005 	mov	r0, r5
  4c810c:	e1a01007 	mov	r1, r7
  4c8110:	e1a0e00f 	mov	lr, pc
  4c8114:	e593f06c 	ldr	pc, [r3, #108]
  4c8118:	e1a00006 	mov	r0, r6
  4c811c:	e1a01005 	mov	r1, r5
  4c8120:	ebfcb32a 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4c8124:	e5973008 	ldr	r3, [r7, #8]
  4c8128:	e3130002 	tst	r3, #2	; 0x2
  4c812c:	ee070a90 	fmsr	s15, r0
  4c8130:	0a0000a2 	beq	4c83c0 <_ZN8Teleport6UpdateEi+0x404>
  4c8134:	e5973088 	ldr	r3, [r7, #136]
  4c8138:	e0030393 	mul	r3, r3, r3
  4c813c:	ee073a10 	fmsr	s14, r3
  4c8140:	eeb87ac7 	fsitos	s14, s14
  4c8144:	eef47ac7 	fcmpes	s15, s14
  4c8148:	eef1fa10 	fmstat
  4c814c:	5a0000a4 	bpl	4c83e4 <_ZN8Teleport6UpdateEi+0x428>
  4c8150:	e59730a4 	ldr	r3, [r7, #164]
  4c8154:	e3a02000 	mov	r2, #0	; 0x0
  4c8158:	e5c320a1 	strb	r2, [r3, #161]
  4c815c:	e5d730a1 	ldrb	r3, [r7, #161]
  4c8160:	e1530002 	cmp	r3, r2
  4c8164:	0a000095 	beq	4c83c0 <_ZN8Teleport6UpdateEi+0x404>
  4c8168:	e59a3000 	ldr	r3, [sl]
  4c816c:	e5932884 	ldr	r2, [r3, #2180]
  4c8170:	e3520000 	cmp	r2, #0	; 0x0
  4c8174:	0a0000be 	beq	4c8474 <_ZN8Teleport6UpdateEi+0x4b8>
  4c8178:	e30028b8 	movw	r2, #2232	; 0x8b8
  4c817c:	e3a0ac01 	mov	sl, #256	; 0x100
  4c8180:	e0832002 	add	r2, r3, r2
  4c8184:	e3a0b000 	mov	fp, #0	; 0x0
  4c8188:	e1c220d0 	ldrd	r2, [r2]
  4c818c:	e002000a 	and	r0, r2, sl
  4c8190:	e003100b 	and	r1, r3, fp
  4c8194:	e3500c01 	cmp	r0, #256	; 0x100
  4c8198:	0a000086 	beq	4c83b8 <_ZN8Teleport6UpdateEi+0x3fc>
  4c819c:	e3a0a102 	mov	sl, #-2147483648	; 0x80000000
  4c81a0:	e3a0b000 	mov	fp, #0	; 0x0
  4c81a4:	e002000a 	and	r0, r2, sl
  4c81a8:	e003100b 	and	r1, r3, fp
  4c81ac:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  4c81b0:	0a0000ac 	beq	4c8468 <_ZN8Teleport6UpdateEi+0x4ac>
  4c81b4:	e3a0a000 	mov	sl, #0	; 0x0
  4c81b8:	e3a0b001 	mov	fp, #1	; 0x1
  4c81bc:	e002000a 	and	r0, r2, sl
  4c81c0:	e003100b 	and	r1, r3, fp
  4c81c4:	e3500000 	cmp	r0, #0	; 0x0
  4c81c8:	1a000001 	bne	4c81d4 <_ZN8Teleport6UpdateEi+0x218>
  4c81cc:	e3510001 	cmp	r1, #1	; 0x1
  4c81d0:	0a00007a 	beq	4c83c0 <_ZN8Teleport6UpdateEi+0x404>
  4c81d4:	e3a0a000 	mov	sl, #0	; 0x0
  4c81d8:	e3a0b004 	mov	fp, #4	; 0x4
  4c81dc:	e002000a 	and	r0, r2, sl
  4c81e0:	e003100b 	and	r1, r3, fp
  4c81e4:	e3500000 	cmp	r0, #0	; 0x0
  4c81e8:	1a000001 	bne	4c81f4 <_ZN8Teleport6UpdateEi+0x238>
  4c81ec:	e3510004 	cmp	r1, #4	; 0x4
  4c81f0:	0a000072 	beq	4c83c0 <_ZN8Teleport6UpdateEi+0x404>
  4c81f4:	e59f225c 	ldr	r2, [pc, #604]	; 4c8458 <_ZN8Teleport6UpdateEi+0x49c>
  4c81f8:	e3073abc 	movw	r3, #31420	; 0x7abc
  4c81fc:	e59f5258 	ldr	r5, [pc, #600]	; 4c845c <_ZN8Teleport6UpdateEi+0x4a0>
  4c8200:	e3403001 	movt	r3, #1	; 0x1
  4c8204:	e3a00001 	mov	r0, #1	; 0x1
  4c8208:	e3a06000 	mov	r6, #0	; 0x0
  4c820c:	e7942002 	ldr	r2, [r4, r2]
  4c8210:	e7941005 	ldr	r1, [r4, r5]
  4c8214:	e5922000 	ldr	r2, [r2]
  4c8218:	e5c10000 	strb	r0, [r1]
  4c821c:	e7923003 	ldr	r3, [r2, r3]
  4c8220:	e593301c 	ldr	r3, [r3, #28]
  4c8224:	e1a00003 	mov	r0, r3
  4c8228:	e5933000 	ldr	r3, [r3]
  4c822c:	e1a0e00f 	mov	lr, pc
  4c8230:	e593f010 	ldr	pc, [r3, #16]
  4c8234:	e59f3224 	ldr	r3, [pc, #548]	; 4c8460 <_ZN8Teleport6UpdateEi+0x4a4>
  4c8238:	e7948008 	ldr	r8, [r4, r8]
  4c823c:	e7943003 	ldr	r3, [r4, r3]
  4c8240:	e5830000 	str	r0, [r3]
  4c8244:	e5c760a1 	strb	r6, [r7, #161]
  4c8248:	e5983000 	ldr	r3, [r8]
  4c824c:	e1a00003 	mov	r0, r3
  4c8250:	e5933000 	ldr	r3, [r3]
  4c8254:	e1a0e00f 	mov	lr, pc
  4c8258:	e593f0c4 	ldr	pc, [r3, #196]
  4c825c:	e5983000 	ldr	r3, [r8]
  4c8260:	e59720a4 	ldr	r2, [r7, #164]
  4c8264:	e5832bec 	str	r2, [r3, #3052]
  4c8268:	ebfb226c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4c826c:	e597109c 	ldr	r1, [r7, #156]
  4c8270:	e1a02006 	mov	r2, r6
  4c8274:	eb023921 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  4c8278:	e1a07000 	mov	r7, r0
  4c827c:	ebfeed02 	bl	48368c <_ZN6Script3runEv>
  4c8280:	e1a00007 	mov	r0, r7
  4c8284:	e1a01006 	mov	r1, r6
  4c8288:	ebfeebe9 	bl	483234 <_ZN6Script6updateEi>
  4c828c:	ea00004c 	b	4c83c4 <_ZN8Teleport6UpdateEi+0x408>
  4c8290:	e3c33002 	bic	r3, r3, #2	; 0x2
  4c8294:	e5873008 	str	r3, [r7, #8]
  4c8298:	e59f31b0 	ldr	r3, [pc, #432]	; 4c8450 <_ZN8Teleport6UpdateEi+0x494>
  4c829c:	e28d5034 	add	r5, sp, #52	; 0x34
  4c82a0:	e7940003 	ldr	r0, [r4, r3]
  4c82a4:	ebfc97d3 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4c82a8:	e5971024 	ldr	r1, [r7, #36]
  4c82ac:	e1a04000 	mov	r4, r0
  4c82b0:	e1a00005 	mov	r0, r5
  4c82b4:	e5943000 	ldr	r3, [r4]
  4c82b8:	e5936074 	ldr	r6, [r3, #116]
  4c82bc:	eb0154ce 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  4c82c0:	e1a00004 	mov	r0, r4
  4c82c4:	e1a01005 	mov	r1, r5
  4c82c8:	e12fff36 	blx	r6
  4c82cc:	e59d3034 	ldr	r3, [sp, #52]
  4c82d0:	e3530000 	cmp	r3, #0	; 0x0
  4c82d4:	0affff46 	beq	4c7ff4 <_ZN8Teleport6UpdateEi+0x38>
  4c82d8:	e5932000 	ldr	r2, [r3]
  4c82dc:	e512000c 	ldr	r0, [r2, #-12]
  4c82e0:	e0830000 	add	r0, r3, r0
  4c82e4:	ebfb04bc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4c82e8:	eaffff41 	b	4c7ff4 <_ZN8Teleport6UpdateEi+0x38>
  4c82ec:	ed9f7a55 	flds	s14, [pc, #340]
  4c82f0:	eef47ac7 	fcmpes	s15, s14
  4c82f4:	eef1fa10 	fmstat
  4c82f8:	8affff3d 	bhi	4c7ff4 <_ZN8Teleport6UpdateEi+0x38>
  4c82fc:	e3833002 	orr	r3, r3, #2	; 0x2
  4c8300:	e5873008 	str	r3, [r7, #8]
  4c8304:	e59f3144 	ldr	r3, [pc, #324]	; 4c8450 <_ZN8Teleport6UpdateEi+0x494>
  4c8308:	e28d5028 	add	r5, sp, #40	; 0x28
  4c830c:	e7940003 	ldr	r0, [r4, r3]
  4c8310:	ebfc97b8 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4c8314:	e5971024 	ldr	r1, [r7, #36]
  4c8318:	e1a08000 	mov	r8, r0
  4c831c:	e1a00005 	mov	r0, r5
  4c8320:	e5983000 	ldr	r3, [r8]
  4c8324:	e593a070 	ldr	sl, [r3, #112]
  4c8328:	eb0154b3 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  4c832c:	e1a00008 	mov	r0, r8
  4c8330:	e1a01005 	mov	r1, r5
  4c8334:	e12fff3a 	blx	sl
  4c8338:	e1a00005 	mov	r0, r5
  4c833c:	ebfcb25f 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  4c8340:	eaffff5f 	b	4c80c4 <_ZN8Teleport6UpdateEi+0x108>
  4c8344:	e59f3108 	ldr	r3, [pc, #264]	; 4c8454 <_ZN8Teleport6UpdateEi+0x498>
  4c8348:	e7943003 	ldr	r3, [r4, r3]
  4c834c:	e5930000 	ldr	r0, [r3]
  4c8350:	eb02854a 	bl	569880 <_ZNK9Character9isInWaterEv>
  4c8354:	e2508000 	subs	r8, r0, #0	; 0x0
  4c8358:	1affff3b 	bne	4c804c <_ZN8Teleport6UpdateEi+0x90>
  4c835c:	e5973008 	ldr	r3, [r7, #8]
  4c8360:	e28da030 	add	sl, sp, #48	; 0x30
  4c8364:	e59f50f0 	ldr	r5, [pc, #240]	; 4c845c <_ZN8Teleport6UpdateEi+0x4a0>
  4c8368:	e3c33002 	bic	r3, r3, #2	; 0x2
  4c836c:	e5873008 	str	r3, [r7, #8]
  4c8370:	e59f30d8 	ldr	r3, [pc, #216]	; 4c8450 <_ZN8Teleport6UpdateEi+0x494>
  4c8374:	e7940003 	ldr	r0, [r4, r3]
  4c8378:	ebfc979e 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4c837c:	e5971024 	ldr	r1, [r7, #36]
  4c8380:	e1a09000 	mov	r9, r0
  4c8384:	e1a0000a 	mov	r0, sl
  4c8388:	e5993000 	ldr	r3, [r9]
  4c838c:	e593b074 	ldr	fp, [r3, #116]
  4c8390:	eb015499 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  4c8394:	e1a0100a 	mov	r1, sl
  4c8398:	e1a00009 	mov	r0, r9
  4c839c:	e12fff3b 	blx	fp
  4c83a0:	e1a0000a 	mov	r0, sl
  4c83a4:	ebfcb245 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  4c83a8:	e7943005 	ldr	r3, [r4, r5]
  4c83ac:	e5c780a1 	strb	r8, [r7, #161]
  4c83b0:	e5c38000 	strb	r8, [r3]
  4c83b4:	eaffff42 	b	4c80c4 <_ZN8Teleport6UpdateEi+0x108>
  4c83b8:	e3510000 	cmp	r1, #0	; 0x0
  4c83bc:	1affff76 	bne	4c819c <_ZN8Teleport6UpdateEi+0x1e0>
  4c83c0:	e59f5094 	ldr	r5, [pc, #148]	; 4c845c <_ZN8Teleport6UpdateEi+0x4a0>
  4c83c4:	e7943005 	ldr	r3, [r4, r5]
  4c83c8:	e5d33000 	ldrb	r3, [r3]
  4c83cc:	e3530000 	cmp	r3, #0	; 0x0
  4c83d0:	1a000007 	bne	4c83f4 <_ZN8Teleport6UpdateEi+0x438>
  4c83d4:	e7943005 	ldr	r3, [r4, r5]
  4c83d8:	e3a02000 	mov	r2, #0	; 0x0
  4c83dc:	e5c32000 	strb	r2, [r3]
  4c83e0:	eaffff03 	b	4c7ff4 <_ZN8Teleport6UpdateEi+0x38>
  4c83e4:	e3a03001 	mov	r3, #1	; 0x1
  4c83e8:	e59f506c 	ldr	r5, [pc, #108]	; 4c845c <_ZN8Teleport6UpdateEi+0x4a0>
  4c83ec:	e5c730a1 	strb	r3, [r7, #161]
  4c83f0:	eafffff3 	b	4c83c4 <_ZN8Teleport6UpdateEi+0x408>
  4c83f4:	e59f205c 	ldr	r2, [pc, #92]	; 4c8458 <_ZN8Teleport6UpdateEi+0x49c>
  4c83f8:	e3073abc 	movw	r3, #31420	; 0x7abc
  4c83fc:	e3403001 	movt	r3, #1	; 0x1
  4c8400:	e7942002 	ldr	r2, [r4, r2]
  4c8404:	e5922000 	ldr	r2, [r2]
  4c8408:	e7923003 	ldr	r3, [r2, r3]
  4c840c:	e593301c 	ldr	r3, [r3, #28]
  4c8410:	e1a00003 	mov	r0, r3
  4c8414:	e5933000 	ldr	r3, [r3]
  4c8418:	e1a0e00f 	mov	lr, pc
  4c841c:	e593f010 	ldr	pc, [r3, #16]
  4c8420:	e59f3038 	ldr	r3, [pc, #56]	; 4c8460 <_ZN8Teleport6UpdateEi+0x4a4>
  4c8424:	e7942003 	ldr	r2, [r4, r3]
  4c8428:	e59f3034 	ldr	r3, [pc, #52]	; 4c8464 <_ZN8Teleport6UpdateEi+0x4a8>
  4c842c:	e5922000 	ldr	r2, [r2]
  4c8430:	e7943003 	ldr	r3, [r4, r3]
  4c8434:	e5933000 	ldr	r3, [r3]
  4c8438:	e0622000 	rsb	r2, r2, r0
  4c843c:	e1520003 	cmp	r2, r3
  4c8440:	2affffe3 	bcs	4c83d4 <_ZN8Teleport6UpdateEi+0x418>
  4c8444:	eafffeea 	b	4c7ff4 <_ZN8Teleport6UpdateEi+0x38>
  4c8448:	4bbebc20 	.word	0x4bbebc20
  4c844c:	009bd4cc 	.word	0x009bd4cc
  4c8450:	000025b4 	.word	0x000025b4
  4c8454:	00003748 	.word	0x00003748
  4c8458:	000047e0 	.word	0x000047e0
  4c845c:	00002e94 	.word	0x00002e94
  4c8460:	00003280 	.word	0x00003280
  4c8464:	00002474 	.word	0x00002474
  4c8468:	e3510000 	cmp	r1, #0	; 0x0
  4c846c:	1affff50 	bne	4c81b4 <_ZN8Teleport6UpdateEi+0x1f8>
  4c8470:	eaffffd2 	b	4c83c0 <_ZN8Teleport6UpdateEi+0x404>
  4c8474:	e30028b8 	movw	r2, #2232	; 0x8b8
  4c8478:	e0832002 	add	r2, r3, r2
  4c847c:	e1c220d0 	ldrd	r2, [r2]
  4c8480:	eaffff45 	b	4c819c <_ZN8Teleport6UpdateEi+0x1e0>
