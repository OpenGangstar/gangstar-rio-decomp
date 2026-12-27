/* _ZN7MenuMgr6UpdateEi
 * MenuMgr::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19322
 * Address: 0x005baf80  Size: 0x7d0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19322
 * Status: analysis listing
 */

005baf80 <_ZN7MenuMgr6UpdateEi>:
  5baf80:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5baf84:	ed2d8b02 	vstmdb	sp!, {d8}
  5baf88:	e59f45d4 	ldr	r4, [pc, #1492]	; 5bb564 <_ZN7MenuMgr6UpdateEi+0x5e4>
  5baf8c:	e59f65d4 	ldr	r6, [pc, #1492]	; 5bb568 <_ZN7MenuMgr6UpdateEi+0x5e8>
  5baf90:	e24ddf8d 	sub	sp, sp, #564	; 0x234
  5baf94:	e08f4004 	add	r4, pc, r4
  5baf98:	e59f75cc 	ldr	r7, [pc, #1484]	; 5bb56c <_ZN7MenuMgr6UpdateEi+0x5ec>
  5baf9c:	e1a05000 	mov	r5, r0
  5bafa0:	e08f7007 	add	r7, pc, r7
  5bafa4:	e7943006 	ldr	r3, [r4, r6]
  5bafa8:	e5978000 	ldr	r8, [r7]
  5bafac:	e5933000 	ldr	r3, [r3]
  5bafb0:	e2188001 	ands	r8, r8, #1	; 0x1
  5bafb4:	e58d322c 	str	r3, [sp, #556]
  5bafb8:	0a000066 	beq	5bb158 <_ZN7MenuMgr6UpdateEi+0x1d8>
  5bafbc:	e59f35ac 	ldr	r3, [pc, #1452]	; 5bb570 <_ZN7MenuMgr6UpdateEi+0x5f0>
  5bafc0:	e28d9008 	add	r9, sp, #8	; 0x8
  5bafc4:	e1a01009 	mov	r1, r9
  5bafc8:	e3a02040 	mov	r2, #64	; 0x40
  5bafcc:	e7943003 	ldr	r3, [r4, r3]
  5bafd0:	e5937000 	ldr	r7, [r3]
  5bafd4:	e1a00007 	mov	r0, r7
  5bafd8:	ebfdd79a 	bl	530e48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>
  5bafdc:	e1a0b000 	mov	fp, r0
  5bafe0:	ebf75689 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bafe4:	e5903030 	ldr	r3, [r0, #48]
  5bafe8:	e3530000 	cmp	r3, #0	; 0x0
  5bafec:	0a00017b 	beq	5bb5e0 <_ZN7MenuMgr6UpdateEi+0x660>
  5baff0:	ebf75685 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5baff4:	e5903030 	ldr	r3, [r0, #48]
  5baff8:	e3530000 	cmp	r3, #0	; 0x0
  5baffc:	0a00006b 	beq	5bb1b0 <_ZN7MenuMgr6UpdateEi+0x230>
  5bb000:	ebf75681 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb004:	e5903030 	ldr	r3, [r0, #48]
  5bb008:	e593a004 	ldr	sl, [r3, #4]
  5bb00c:	e35a0000 	cmp	sl, #0	; 0x0
  5bb010:	0a000066 	beq	5bb1b0 <_ZN7MenuMgr6UpdateEi+0x230>
  5bb014:	e28d8f67 	add	r8, sp, #412	; 0x19c
  5bb018:	e3a01000 	mov	r1, #0	; 0x0
  5bb01c:	e1a00008 	mov	r0, r8
  5bb020:	e28d3d07 	add	r3, sp, #448	; 0x1c0
  5bb024:	e58d3004 	str	r3, [sp, #4]
  5bb028:	eb0f7a46 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bb02c:	e59f2540 	ldr	r2, [pc, #1344]	; 5bb574 <_ZN7MenuMgr6UpdateEi+0x5f4>
  5bb030:	e1a03008 	mov	r3, r8
  5bb034:	e1a0100a 	mov	r1, sl
  5bb038:	e59d0004 	ldr	r0, [sp, #4]
  5bb03c:	e08f2002 	add	r2, pc, r2
  5bb040:	eb118e92 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5bb044:	e1a00008 	mov	r0, r8
  5bb048:	eb0f7a66 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bb04c:	e59d0004 	ldr	r0, [sp, #4]
  5bb050:	eb0f8044 	bl	99b168 <_ZNK7gameswf15CharacterHandle9isVisibleEv>
  5bb054:	e1a08000 	mov	r8, r0
  5bb058:	e59d0004 	ldr	r0, [sp, #4]
  5bb05c:	eb0f7a61 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bb060:	e3580000 	cmp	r8, #0	; 0x0
  5bb064:	0a000051 	beq	5bb1b0 <_ZN7MenuMgr6UpdateEi+0x230>
  5bb068:	e3a03001 	mov	r3, #1	; 0x1
  5bb06c:	e1a01003 	mov	r1, r3
  5bb070:	e59f2500 	ldr	r2, [pc, #1280]	; 5bb578 <_ZN7MenuMgr6UpdateEi+0x5f8>
  5bb074:	e7948002 	ldr	r8, [r4, r2]
  5bb078:	e5d8a000 	ldrb	sl, [r8]
  5bb07c:	e35a0000 	cmp	sl, #0	; 0x0
  5bb080:	1a000005 	bne	5bb09c <_ZN7MenuMgr6UpdateEi+0x11c>
  5bb084:	e3530000 	cmp	r3, #0	; 0x0
  5bb088:	0a000003 	beq	5bb09c <_ZN7MenuMgr6UpdateEi+0x11c>
  5bb08c:	e3510000 	cmp	r1, #0	; 0x0
  5bb090:	0a000001 	beq	5bb09c <_ZN7MenuMgr6UpdateEi+0x11c>
  5bb094:	e35b0000 	cmp	fp, #0	; 0x0
  5bb098:	1a000155 	bne	5bb5f4 <_ZN7MenuMgr6UpdateEi+0x674>
  5bb09c:	e5d530b6 	ldrb	r3, [r5, #182]
  5bb0a0:	e3530000 	cmp	r3, #0	; 0x0
  5bb0a4:	1a000020 	bne	5bb12c <_ZN7MenuMgr6UpdateEi+0x1ac>
  5bb0a8:	e59500b0 	ldr	r0, [r5, #176]
  5bb0ac:	e3500000 	cmp	r0, #0	; 0x0
  5bb0b0:	0a00001d 	beq	5bb12c <_ZN7MenuMgr6UpdateEi+0x1ac>
  5bb0b4:	eb11878f 	bl	a1cef8 <_ZN7gameswf8RenderFX14unloadTexturesEv>
  5bb0b8:	e59530b0 	ldr	r3, [r5, #176]
  5bb0bc:	e1a00003 	mov	r0, r3
  5bb0c0:	e5933000 	ldr	r3, [r3]
  5bb0c4:	e1a0e00f 	mov	lr, pc
  5bb0c8:	e593f00c 	ldr	pc, [r3, #12]
  5bb0cc:	e59530b0 	ldr	r3, [r5, #176]
  5bb0d0:	e3530000 	cmp	r3, #0	; 0x0
  5bb0d4:	0a000003 	beq	5bb0e8 <_ZN7MenuMgr6UpdateEi+0x168>
  5bb0d8:	e1a00003 	mov	r0, r3
  5bb0dc:	e5933000 	ldr	r3, [r3]
  5bb0e0:	e1a0e00f 	mov	lr, pc
  5bb0e4:	e593f004 	ldr	pc, [r3, #4]
  5bb0e8:	e5953018 	ldr	r3, [r5, #24]
  5bb0ec:	e3a08000 	mov	r8, #0	; 0x0
  5bb0f0:	e58580b0 	str	r8, [r5, #176]
  5bb0f4:	e1530008 	cmp	r3, r8
  5bb0f8:	0a00000b 	beq	5bb12c <_ZN7MenuMgr6UpdateEi+0x1ac>
  5bb0fc:	e28d7f82 	add	r7, sp, #520	; 0x208
  5bb100:	e5931004 	ldr	r1, [r3, #4]
  5bb104:	e1a00007 	mov	r0, r7
  5bb108:	eb118cbe 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bb10c:	e59f1468 	ldr	r1, [pc, #1128]	; 5bb57c <_ZN7MenuMgr6UpdateEi+0x5fc>
  5bb110:	e1a02008 	mov	r2, r8
  5bb114:	e1a00007 	mov	r0, r7
  5bb118:	e08f1001 	add	r1, pc, r1
  5bb11c:	e1a03008 	mov	r3, r8
  5bb120:	eb0f7e81 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bb124:	e1a00007 	mov	r0, r7
  5bb128:	eb0f7a2e 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bb12c:	e5d530e8 	ldrb	r3, [r5, #232]
  5bb130:	e3530000 	cmp	r3, #0	; 0x0
  5bb134:	1a00003e 	bne	5bb234 <_ZN7MenuMgr6UpdateEi+0x2b4>
  5bb138:	e7943006 	ldr	r3, [r4, r6]
  5bb13c:	e59d222c 	ldr	r2, [sp, #556]
  5bb140:	e5933000 	ldr	r3, [r3]
  5bb144:	e1520003 	cmp	r2, r3
  5bb148:	1a00017f 	bne	5bb74c <_ZN7MenuMgr6UpdateEi+0x7cc>
  5bb14c:	e28ddf8d 	add	sp, sp, #564	; 0x234
  5bb150:	ecbd8b02 	vldmia	sp!, {d8}
  5bb154:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5bb158:	e1a00007 	mov	r0, r7
  5bb15c:	ebf6d755 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5bb160:	e3500000 	cmp	r0, #0	; 0x0
  5bb164:	0affff94 	beq	5bafbc <_ZN7MenuMgr6UpdateEi+0x3c>
  5bb168:	e59f3410 	ldr	r3, [pc, #1040]	; 5bb580 <_ZN7MenuMgr6UpdateEi+0x600>
  5bb16c:	eddf7afb 	flds	s15, [pc, #1004]
  5bb170:	e1a00007 	mov	r0, r7
  5bb174:	e08f3003 	add	r3, pc, r3
  5bb178:	edc37a0a 	fsts	s15, [r3, #40]
  5bb17c:	edc37a00 	fsts	s15, [r3]
  5bb180:	edc37a01 	fsts	s15, [r3, #4]
  5bb184:	e5c3802c 	strb	r8, [r3, #44]
  5bb188:	edc37a03 	fsts	s15, [r3, #12]
  5bb18c:	e5c38008 	strb	r8, [r3, #8]
  5bb190:	edc37a04 	fsts	s15, [r3, #16]
  5bb194:	e5c38014 	strb	r8, [r3, #20]
  5bb198:	edc37a06 	fsts	s15, [r3, #24]
  5bb19c:	edc37a07 	fsts	s15, [r3, #28]
  5bb1a0:	e5c38020 	strb	r8, [r3, #32]
  5bb1a4:	edc37a09 	fsts	s15, [r3, #36]
  5bb1a8:	ebf6d7f0 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5bb1ac:	eaffff82 	b	5bafbc <_ZN7MenuMgr6UpdateEi+0x3c>
  5bb1b0:	ebf75615 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb1b4:	e590302c 	ldr	r3, [r0, #44]
  5bb1b8:	e3530000 	cmp	r3, #0	; 0x0
  5bb1bc:	0a000019 	beq	5bb228 <_ZN7MenuMgr6UpdateEi+0x2a8>
  5bb1c0:	ebf75611 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb1c4:	e590302c 	ldr	r3, [r0, #44]
  5bb1c8:	e593a004 	ldr	sl, [r3, #4]
  5bb1cc:	e35a0000 	cmp	sl, #0	; 0x0
  5bb1d0:	0a000014 	beq	5bb228 <_ZN7MenuMgr6UpdateEi+0x2a8>
  5bb1d4:	e28d8f55 	add	r8, sp, #340	; 0x154
  5bb1d8:	e3a01000 	mov	r1, #0	; 0x0
  5bb1dc:	e1a00008 	mov	r0, r8
  5bb1e0:	e28d3f5e 	add	r3, sp, #376	; 0x178
  5bb1e4:	e58d3004 	str	r3, [sp, #4]
  5bb1e8:	eb0f79d6 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bb1ec:	e59f2390 	ldr	r2, [pc, #912]	; 5bb584 <_ZN7MenuMgr6UpdateEi+0x604>
  5bb1f0:	e1a03008 	mov	r3, r8
  5bb1f4:	e1a0100a 	mov	r1, sl
  5bb1f8:	e59d0004 	ldr	r0, [sp, #4]
  5bb1fc:	e08f2002 	add	r2, pc, r2
  5bb200:	eb118e22 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5bb204:	e1a00008 	mov	r0, r8
  5bb208:	eb0f79f6 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bb20c:	e59d0004 	ldr	r0, [sp, #4]
  5bb210:	eb0f7fd4 	bl	99b168 <_ZNK7gameswf15CharacterHandle9isVisibleEv>
  5bb214:	e1a08000 	mov	r8, r0
  5bb218:	e59d0004 	ldr	r0, [sp, #4]
  5bb21c:	eb0f79f1 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bb220:	e3580000 	cmp	r8, #0	; 0x0
  5bb224:	1affff8f 	bne	5bb068 <_ZN7MenuMgr6UpdateEi+0xe8>
  5bb228:	e3a03001 	mov	r3, #1	; 0x1
  5bb22c:	e3a01000 	mov	r1, #0	; 0x0
  5bb230:	eaffff8e 	b	5bb070 <_ZN7MenuMgr6UpdateEi+0xf0>
  5bb234:	e59f334c 	ldr	r3, [pc, #844]	; 5bb588 <_ZN7MenuMgr6UpdateEi+0x608>
  5bb238:	e3a02001 	mov	r2, #1	; 0x1
  5bb23c:	e7943003 	ldr	r3, [r4, r3]
  5bb240:	e5c32000 	strb	r2, [r3]
  5bb244:	ebf75724 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb248:	eb002ae2 	bl	5c5dd8 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv>
  5bb24c:	e3500000 	cmp	r0, #0	; 0x0
  5bb250:	1a0000dd 	bne	5bb5cc <_ZN7MenuMgr6UpdateEi+0x64c>
  5bb254:	ebf75720 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb258:	e5903014 	ldr	r3, [r0, #20]
  5bb25c:	e5902010 	ldr	r2, [r0, #16]
  5bb260:	e0620003 	rsb	r0, r2, r3
  5bb264:	e1b00140 	asrs	r0, r0, #2
  5bb268:	15130004 	ldrne	r0, [r3, #-4]
  5bb26c:	eb002b61 	bl	5c5ff8 <_ZN3glf11DynamicCastI16GSCustomShopMenu9StateBaseEEPT_PT0_>
  5bb270:	e3500000 	cmp	r0, #0	; 0x0
  5bb274:	0a000003 	beq	5bb288 <_ZN7MenuMgr6UpdateEi+0x308>
  5bb278:	ebf755e3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb27c:	e59030e4 	ldr	r3, [r0, #228]
  5bb280:	e3530000 	cmp	r3, #0	; 0x0
  5bb284:	1a0000b2 	bne	5bb554 <_ZN7MenuMgr6UpdateEi+0x5d4>
  5bb288:	ebf75713 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb28c:	eb002af3 	bl	5c5e60 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv>
  5bb290:	e3500000 	cmp	r0, #0	; 0x0
  5bb294:	1a000122 	bne	5bb724 <_ZN7MenuMgr6UpdateEi+0x7a4>
  5bb298:	ebf7570f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb29c:	eb002b11 	bl	5c5ee8 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv>
  5bb2a0:	e3500000 	cmp	r0, #0	; 0x0
  5bb2a4:	1a000123 	bne	5bb738 <_ZN7MenuMgr6UpdateEi+0x7b8>
  5bb2a8:	ebf7570b 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb2ac:	eb002b2f 	bl	5c5f70 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv>
  5bb2b0:	e3500000 	cmp	r0, #0	; 0x0
  5bb2b4:	1a0000a2 	bne	5bb544 <_ZN7MenuMgr6UpdateEi+0x5c4>
  5bb2b8:	ebf755d3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb2bc:	e59030e4 	ldr	r3, [r0, #228]
  5bb2c0:	e3530004 	cmp	r3, #4	; 0x4
  5bb2c4:	908ff103 	addls	pc, pc, r3, lsl #2
  5bb2c8:	ea000028 	b	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb2cc:	ea000003 	b	5bb2e0 <_ZN7MenuMgr6UpdateEi+0x360>
  5bb2d0:	ea00007b 	b	5bb4c4 <_ZN7MenuMgr6UpdateEi+0x544>
  5bb2d4:	ea00005a 	b	5bb444 <_ZN7MenuMgr6UpdateEi+0x4c4>
  5bb2d8:	ea000047 	b	5bb3fc <_ZN7MenuMgr6UpdateEi+0x47c>
  5bb2dc:	ea000034 	b	5bb3b4 <_ZN7MenuMgr6UpdateEi+0x434>
  5bb2e0:	ebf756fd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb2e4:	e5903014 	ldr	r3, [r0, #20]
  5bb2e8:	e5902010 	ldr	r2, [r0, #16]
  5bb2ec:	e0620003 	rsb	r0, r2, r3
  5bb2f0:	e1b00140 	asrs	r0, r0, #2
  5bb2f4:	15130004 	ldrne	r0, [r3, #-4]
  5bb2f8:	eb002b3e 	bl	5c5ff8 <_ZN3glf11DynamicCastI16GSCustomShopMenu9StateBaseEEPT_PT0_>
  5bb2fc:	e3500000 	cmp	r0, #0	; 0x0
  5bb300:	1a00001a 	bne	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb304:	ebf756f4 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb308:	e59f127c 	ldr	r1, [pc, #636]	; 5bb58c <_ZN7MenuMgr6UpdateEi+0x60c>
  5bb30c:	e3a03001 	mov	r3, #1	; 0x1
  5bb310:	e3a0205f 	mov	r2, #95	; 0x5f
  5bb314:	e08f1001 	add	r1, pc, r1
  5bb318:	e28d7f4e 	add	r7, sp, #312	; 0x138
  5bb31c:	e1a08000 	mov	r8, r0
  5bb320:	e3a00058 	mov	r0, #88	; 0x58
  5bb324:	ebf743e0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bb328:	e1a0a000 	mov	sl, r0
  5bb32c:	ebf80ee6 	bl	3beecc <_ZN16GSCustomShopMenuC1Ev>
  5bb330:	e1a00008 	mov	r0, r8
  5bb334:	e1a0100a 	mov	r1, sl
  5bb338:	ebf7abb1 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5bb33c:	e59f124c 	ldr	r1, [pc, #588]	; 5bb590 <_ZN7MenuMgr6UpdateEi+0x610>
  5bb340:	e28d2e15 	add	r2, sp, #336	; 0x150
  5bb344:	e1a00007 	mov	r0, r7
  5bb348:	e08f1001 	add	r1, pc, r1
  5bb34c:	ebf8e73d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bb350:	e1a0000a 	mov	r0, sl
  5bb354:	e3a01001 	mov	r1, #1	; 0x1
  5bb358:	e1a02007 	mov	r2, r7
  5bb35c:	ebf80f14 	bl	3befb4 <_ZN16GSCustomShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5bb360:	e59d0138 	ldr	r0, [sp, #312]
  5bb364:	e28d1f51 	add	r1, sp, #324	; 0x144
  5bb368:	e240000c 	sub	r0, r0, #12	; 0xc
  5bb36c:	ebf9273b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5bb370:	e3a07000 	mov	r7, #0	; 0x0
  5bb374:	e5c570e8 	strb	r7, [r5, #232]
  5bb378:	ebf755a3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb37c:	e28d5f79 	add	r5, sp, #484	; 0x1e4
  5bb380:	eb002982 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5bb384:	e1a01000 	mov	r1, r0
  5bb388:	e1a00005 	mov	r0, r5
  5bb38c:	eb118c1d 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bb390:	e59f11fc 	ldr	r1, [pc, #508]	; 5bb594 <_ZN7MenuMgr6UpdateEi+0x614>
  5bb394:	e1a02007 	mov	r2, r7
  5bb398:	e1a00005 	mov	r0, r5
  5bb39c:	e08f1001 	add	r1, pc, r1
  5bb3a0:	e1a03007 	mov	r3, r7
  5bb3a4:	eb0f7de0 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bb3a8:	e1a00005 	mov	r0, r5
  5bb3ac:	eb0f798d 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bb3b0:	eaffff60 	b	5bb138 <_ZN7MenuMgr6UpdateEi+0x1b8>
  5bb3b4:	ebf756c8 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb3b8:	eb002aec 	bl	5c5f70 <_ZN12StateMachine7isStateI14GSCashShopMenuEEbv>
  5bb3bc:	e3500000 	cmp	r0, #0	; 0x0
  5bb3c0:	1affffea 	bne	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb3c4:	ebf756c4 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb3c8:	e59f11c8 	ldr	r1, [pc, #456]	; 5bb598 <_ZN7MenuMgr6UpdateEi+0x618>
  5bb3cc:	e3a0205f 	mov	r2, #95	; 0x5f
  5bb3d0:	e3a03001 	mov	r3, #1	; 0x1
  5bb3d4:	e08f1001 	add	r1, pc, r1
  5bb3d8:	e1a07000 	mov	r7, r0
  5bb3dc:	e3a00020 	mov	r0, #32	; 0x20
  5bb3e0:	ebf743b1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bb3e4:	e1a08000 	mov	r8, r0
  5bb3e8:	ebf80669 	bl	3bcd94 <_ZN14GSCashShopMenuC1Ev>
  5bb3ec:	e1a00007 	mov	r0, r7
  5bb3f0:	e1a01008 	mov	r1, r8
  5bb3f4:	ebf7ab82 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5bb3f8:	eaffffdc 	b	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb3fc:	ebf756b6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb400:	eb002ab8 	bl	5c5ee8 <_ZN12StateMachine7isStateI17GSRespectShopMenuEEbv>
  5bb404:	e3500000 	cmp	r0, #0	; 0x0
  5bb408:	1affffd8 	bne	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb40c:	ebf756b2 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb410:	e59f1184 	ldr	r1, [pc, #388]	; 5bb59c <_ZN7MenuMgr6UpdateEi+0x61c>
  5bb414:	e3a0205f 	mov	r2, #95	; 0x5f
  5bb418:	e3a03001 	mov	r3, #1	; 0x1
  5bb41c:	e08f1001 	add	r1, pc, r1
  5bb420:	e1a07000 	mov	r7, r0
  5bb424:	e3a00008 	mov	r0, #8	; 0x8
  5bb428:	ebf7439f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bb42c:	e1a08000 	mov	r8, r0
  5bb430:	ebf8214b 	bl	3c3964 <_ZN17GSRespectShopMenuC1Ev>
  5bb434:	e1a00007 	mov	r0, r7
  5bb438:	e1a01008 	mov	r1, r8
  5bb43c:	ebf7ab70 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5bb440:	eaffffca 	b	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb444:	ebf756a4 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb448:	eb002a84 	bl	5c5e60 <_ZN12StateMachine7isStateI15GSCarRentalMenuEEbv>
  5bb44c:	e3500000 	cmp	r0, #0	; 0x0
  5bb450:	1affffc6 	bne	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb454:	ebf756a0 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb458:	e59f1140 	ldr	r1, [pc, #320]	; 5bb5a0 <_ZN7MenuMgr6UpdateEi+0x620>
  5bb45c:	e3a03001 	mov	r3, #1	; 0x1
  5bb460:	e3a0205f 	mov	r2, #95	; 0x5f
  5bb464:	e08f1001 	add	r1, pc, r1
  5bb468:	e28d7e13 	add	r7, sp, #304	; 0x130
  5bb46c:	e1a08000 	mov	r8, r0
  5bb470:	e3a00028 	mov	r0, #40	; 0x28
  5bb474:	ebf7438c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bb478:	e1a0a000 	mov	sl, r0
  5bb47c:	ebf7fabe 	bl	3b9f7c <_ZN15GSCarRentalMenuC1Ev>
  5bb480:	e1a00008 	mov	r0, r8
  5bb484:	e1a0100a 	mov	r1, sl
  5bb488:	ebf7ab5d 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5bb48c:	e59f1110 	ldr	r1, [pc, #272]	; 5bb5a4 <_ZN7MenuMgr6UpdateEi+0x624>
  5bb490:	e28d2f52 	add	r2, sp, #328	; 0x148
  5bb494:	e1a00007 	mov	r0, r7
  5bb498:	e08f1001 	add	r1, pc, r1
  5bb49c:	ebf8e6e9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bb4a0:	e1a0000a 	mov	r0, sl
  5bb4a4:	e1a02007 	mov	r2, r7
  5bb4a8:	e3a01001 	mov	r1, #1	; 0x1
  5bb4ac:	ebf7fb04 	bl	3ba0c4 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5bb4b0:	e59d0130 	ldr	r0, [sp, #304]
  5bb4b4:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  5bb4b8:	e240000c 	sub	r0, r0, #12	; 0xc
  5bb4bc:	ebf926e7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5bb4c0:	eaffffaa 	b	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb4c4:	ebf75684 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb4c8:	eb002a42 	bl	5c5dd8 <_ZN12StateMachine7isStateI16GSWeaponShopMenuEEbv>
  5bb4cc:	e3500000 	cmp	r0, #0	; 0x0
  5bb4d0:	1affffa6 	bne	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb4d4:	ebf75680 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb4d8:	e59f10c8 	ldr	r1, [pc, #200]	; 5bb5a8 <_ZN7MenuMgr6UpdateEi+0x628>
  5bb4dc:	e3a03001 	mov	r3, #1	; 0x1
  5bb4e0:	e3a0205f 	mov	r2, #95	; 0x5f
  5bb4e4:	e08f1001 	add	r1, pc, r1
  5bb4e8:	e28d7f4d 	add	r7, sp, #308	; 0x134
  5bb4ec:	e1a08000 	mov	r8, r0
  5bb4f0:	e3a00038 	mov	r0, #56	; 0x38
  5bb4f4:	ebf7436c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bb4f8:	e1a0a000 	mov	sl, r0
  5bb4fc:	ebf83075 	bl	3c76d8 <_ZN16GSWeaponShopMenuC1Ev>
  5bb500:	e1a00008 	mov	r0, r8
  5bb504:	e1a0100a 	mov	r1, sl
  5bb508:	ebf7ab3d 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5bb50c:	e59f1098 	ldr	r1, [pc, #152]	; 5bb5ac <_ZN7MenuMgr6UpdateEi+0x62c>
  5bb510:	e28d2f53 	add	r2, sp, #332	; 0x14c
  5bb514:	e1a00007 	mov	r0, r7
  5bb518:	e08f1001 	add	r1, pc, r1
  5bb51c:	ebf8e6c9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bb520:	e1a0000a 	mov	r0, sl
  5bb524:	e1a02007 	mov	r2, r7
  5bb528:	e3a01001 	mov	r1, #1	; 0x1
  5bb52c:	ebf83100 	bl	3c7934 <_ZN16GSWeaponShopMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5bb530:	e59d0134 	ldr	r0, [sp, #308]
  5bb534:	e28d1d05 	add	r1, sp, #320	; 0x140
  5bb538:	e240000c 	sub	r0, r0, #12	; 0xc
  5bb53c:	ebf926c7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5bb540:	eaffff8a 	b	5bb370 <_ZN7MenuMgr6UpdateEi+0x3f0>
  5bb544:	ebf75530 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb548:	e59030e4 	ldr	r3, [r0, #228]
  5bb54c:	e3530004 	cmp	r3, #4	; 0x4
  5bb550:	0affff58 	beq	5bb2b8 <_ZN7MenuMgr6UpdateEi+0x338>
  5bb554:	ebf75660 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bb558:	ebf7aba8 	bl	3a6400 <_ZN12StateMachine8popStateEv>
  5bb55c:	eaffff55 	b	5bb2b8 <_ZN7MenuMgr6UpdateEi+0x338>
  5bb560:	00000000 	.word	0x00000000
  5bb564:	008ca510 	.word	0x008ca510
  5bb568:	00004038 	.word	0x00004038
  5bb56c:	00a7577c 	.word	0x00a7577c
  5bb570:	00000654 	.word	0x00000654
  5bb574:	0079684c 	.word	0x0079684c
  5bb578:	00003ba0 	.word	0x00003ba0
  5bb57c:	0079677c 	.word	0x0079677c
  5bb580:	00a75604 	.word	0x00a75604
  5bb584:	0079668c 	.word	0x0079668c
  5bb588:	00003d30 	.word	0x00003d30
  5bb58c:	0076f13c 	.word	0x0076f13c
  5bb590:	00794d38 	.word	0x00794d38
  5bb594:	00796508 	.word	0x00796508
  5bb598:	0076f07c 	.word	0x0076f07c
  5bb59c:	0076f034 	.word	0x0076f034
  5bb5a0:	0076efec 	.word	0x0076efec
  5bb5a4:	00794bf8 	.word	0x00794bf8
  5bb5a8:	0076ef6c 	.word	0x0076ef6c
  5bb5ac:	00794b58 	.word	0x00794b58
  5bb5b0:	00a750ec 	.word	0x00a750ec
  5bb5b4:	000008b8 	.word	0x000008b8
  5bb5b8:	000005b0 	.word	0x000005b0
  5bb5bc:	00002684 	.word	0x00002684
  5bb5c0:	00790720 	.word	0x00790720
  5bb5c4:	44700000 	.word	0x44700000
  5bb5c8:	44200000 	.word	0x44200000
  5bb5cc:	ebf7550e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb5d0:	e59030e4 	ldr	r3, [r0, #228]
  5bb5d4:	e3530001 	cmp	r3, #1	; 0x1
  5bb5d8:	1affffdd 	bne	5bb554 <_ZN7MenuMgr6UpdateEi+0x5d4>
  5bb5dc:	eaffff1c 	b	5bb254 <_ZN7MenuMgr6UpdateEi+0x2d4>
  5bb5e0:	ebf75509 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb5e4:	e590302c 	ldr	r3, [r0, #44]
  5bb5e8:	e3530000 	cmp	r3, #0	; 0x0
  5bb5ec:	1afffe7f 	bne	5baff0 <_ZN7MenuMgr6UpdateEi+0x70>
  5bb5f0:	eafffe9d 	b	5bb06c <_ZN7MenuMgr6UpdateEi+0xec>
  5bb5f4:	ebf7580d 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5bb5f8:	ee080a10 	fmsr	s16, r0
  5bb5fc:	ebf75803 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  5bb600:	eeb88ac8 	fsitos	s16, s16
  5bb604:	ed5f7a12 	flds	s15, [pc, #-72]
  5bb608:	e51f3060 	ldr	r3, [pc, #-96]	; 5bb5b0 <_ZN7MenuMgr6UpdateEi+0x630>
  5bb60c:	e51f1060 	ldr	r1, [pc, #-96]	; 5bb5b4 <_ZN7MenuMgr6UpdateEi+0x634>
  5bb610:	e08f3003 	add	r3, pc, r3
  5bb614:	edd35a01 	flds	s11, [r3, #4]
  5bb618:	ed936a02 	flds	s12, [r3, #8]
  5bb61c:	edd36a03 	flds	s13, [r3, #12]
  5bb620:	ed935a00 	flds	s10, [r3]
  5bb624:	e794b001 	ldr	fp, [r4, r1]
  5bb628:	e51f2078 	ldr	r2, [pc, #-120]	; 5bb5b8 <_ZN7MenuMgr6UpdateEi+0x638>
  5bb62c:	ee887a27 	fdivs	s14, s16, s15
  5bb630:	e51f107c 	ldr	r1, [pc, #-124]	; 5bb5bc <_ZN7MenuMgr6UpdateEi+0x63c>
  5bb634:	e59bc000 	ldr	ip, [fp]
  5bb638:	e7942002 	ldr	r2, [r4, r2]
  5bb63c:	e7941001 	ldr	r1, [r4, r1]
  5bb640:	e791110c 	ldr	r1, [r1, ip, lsl #2]
  5bb644:	e0821201 	add	r1, r2, r1, lsl #4
  5bb648:	ee070a90 	fmsr	s15, r0
  5bb64c:	e1a00007 	mov	r0, r7
  5bb650:	eef84ae7 	fsitos	s9, s15
  5bb654:	ed5f7a25 	flds	s15, [pc, #-148]
  5bb658:	eec47aa7 	fdivs	s15, s9, s15
  5bb65c:	ee275a05 	fmuls	s10, s14, s10
  5bb660:	ee675aa5 	fmuls	s11, s15, s11
  5bb664:	ed825a00 	fsts	s10, [r2]
  5bb668:	ee276a06 	fmuls	s12, s14, s12
  5bb66c:	edc25a01 	fsts	s11, [r2, #4]
  5bb670:	ee676aa6 	fmuls	s13, s15, s13
  5bb674:	ed826a02 	fsts	s12, [r2, #8]
  5bb678:	edc26a03 	fsts	s13, [r2, #12]
  5bb67c:	edd36a07 	flds	s13, [r3, #28]
  5bb680:	edd35a04 	flds	s11, [r3, #16]
  5bb684:	ed936a06 	flds	s12, [r3, #24]
  5bb688:	ee275aa6 	fmuls	s10, s15, s13
  5bb68c:	edd36a05 	flds	s13, [r3, #20]
  5bb690:	ee276a06 	fmuls	s12, s14, s12
  5bb694:	ed825a07 	fsts	s10, [r2, #28]
  5bb698:	ee277a25 	fmuls	s14, s14, s11
  5bb69c:	ed826a06 	fsts	s12, [r2, #24]
  5bb6a0:	ee677aa6 	fmuls	s15, s15, s13
  5bb6a4:	ed827a04 	fsts	s14, [r2, #16]
  5bb6a8:	edc27a05 	fsts	s15, [r2, #20]
  5bb6ac:	e5973000 	ldr	r3, [r7]
  5bb6b0:	e1a0e00f 	mov	lr, pc
  5bb6b4:	e593f030 	ldr	pc, [r3, #48]
  5bb6b8:	e3500000 	cmp	r0, #0	; 0x0
  5bb6bc:	058b0000 	streq	r0, [fp]
  5bb6c0:	0afffe75 	beq	5bb09c <_ZN7MenuMgr6UpdateEi+0x11c>
  5bb6c4:	e59b3000 	ldr	r3, [fp]
  5bb6c8:	e1a00007 	mov	r0, r7
  5bb6cc:	e5c8a000 	strb	sl, [r8]
  5bb6d0:	e2833001 	add	r3, r3, #1	; 0x1
  5bb6d4:	e58b3000 	str	r3, [fp]
  5bb6d8:	ebfdcfae 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  5bb6dc:	e1a00007 	mov	r0, r7
  5bb6e0:	e1a01009 	mov	r1, r9
  5bb6e4:	e3a02040 	mov	r2, #64	; 0x40
  5bb6e8:	ebfdd5d6 	bl	530e48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>
  5bb6ec:	e5d83000 	ldrb	r3, [r8]
  5bb6f0:	e3530000 	cmp	r3, #0	; 0x0
  5bb6f4:	0afffe68 	beq	5bb09c <_ZN7MenuMgr6UpdateEi+0x11c>
  5bb6f8:	ebf7558c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5bb6fc:	e51f2144 	ldr	r2, [pc, #-324]	; 5bb5c0 <_ZN7MenuMgr6UpdateEi+0x640>
  5bb700:	e28d7f42 	add	r7, sp, #264	; 0x108
  5bb704:	e1a0300a 	mov	r3, sl
  5bb708:	e08f2002 	add	r2, pc, r2
  5bb70c:	e1a01000 	mov	r1, r0
  5bb710:	e1a00007 	mov	r0, r7
  5bb714:	eb00312f 	bl	5c7bd8 <_ZN15MyHostInterfaceD0Ev+0x1e8>
  5bb718:	e1a00007 	mov	r0, r7
  5bb71c:	eb0d7435 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5bb720:	eafffe5d 	b	5bb09c <_ZN7MenuMgr6UpdateEi+0x11c>
  5bb724:	ebf754b8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb728:	e59030e4 	ldr	r3, [r0, #228]
  5bb72c:	e3530002 	cmp	r3, #2	; 0x2
  5bb730:	1affff87 	bne	5bb554 <_ZN7MenuMgr6UpdateEi+0x5d4>
  5bb734:	eafffed7 	b	5bb298 <_ZN7MenuMgr6UpdateEi+0x318>
  5bb738:	ebf754b3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bb73c:	e59030e4 	ldr	r3, [r0, #228]
  5bb740:	e3530003 	cmp	r3, #3	; 0x3
  5bb744:	1affff82 	bne	5bb554 <_ZN7MenuMgr6UpdateEi+0x5d4>
  5bb748:	eafffed6 	b	5bb2a8 <_ZN7MenuMgr6UpdateEi+0x328>
  5bb74c:	ebf6d4b6 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
