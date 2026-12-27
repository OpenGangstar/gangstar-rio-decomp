/* _ZN8SpawnMgr23CreateAllSpawnInstancesEv
 * SpawnMgr::CreateAllSpawnInstances()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10508
 * Address: 0x004bcf7c  Size: 0x568
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10508
 * Status: analysis listing
 */

004bcf7c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv>:
  4bcf7c:	e59f1548 	ldr	r1, [pc, #1352]	; 4bd4cc <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x550>
  4bcf80:	e59f2548 	ldr	r2, [pc, #1352]	; 4bd4d0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x554>
  4bcf84:	e08f1001 	add	r1, pc, r1
  4bcf88:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4bcf8c:	e7913002 	ldr	r3, [r1, r2]
  4bcf90:	e24dd034 	sub	sp, sp, #52	; 0x34
  4bcf94:	e1a04000 	mov	r4, r0
  4bcf98:	e58d1010 	str	r1, [sp, #16]
  4bcf9c:	e58d2014 	str	r2, [sp, #20]
  4bcfa0:	e5931014 	ldr	r1, [r3, #20]
  4bcfa4:	e5932010 	ldr	r2, [r3, #16]
  4bcfa8:	e0623001 	rsb	r3, r2, r1
  4bcfac:	e3530037 	cmp	r3, #55	; 0x37
  4bcfb0:	da000125 	ble	4bd44c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x4d0>
  4bcfb4:	e59f3518 	ldr	r3, [pc, #1304]	; 4bd4d4 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x558>
  4bcfb8:	e3a0c000 	mov	ip, #0	; 0x0
  4bcfbc:	e3065db7 	movw	r5, #28087	; 0x6db7
  4bcfc0:	e1a0b00c 	mov	fp, ip
  4bcfc4:	e08f3003 	add	r3, pc, r3
  4bcfc8:	e58d3028 	str	r3, [sp, #40]
  4bcfcc:	e59f3504 	ldr	r3, [pc, #1284]	; 4bd4d8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x55c>
  4bcfd0:	e34b56db 	movt	r5, #46811	; 0xb6db
  4bcfd4:	e58d5018 	str	r5, [sp, #24]
  4bcfd8:	e08f3003 	add	r3, pc, r3
  4bcfdc:	e58d3024 	str	r3, [sp, #36]
  4bcfe0:	e1a03000 	mov	r3, r0
  4bcfe4:	ea000010 	b	4bd02c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0xb0>
  4bcfe8:	e59d8010 	ldr	r8, [sp, #16]
  4bcfec:	e59d7014 	ldr	r7, [sp, #20]
  4bcff0:	e7982007 	ldr	r2, [r8, r7]
  4bcff4:	e5922010 	ldr	r2, [r2, #16]
  4bcff8:	e59d7010 	ldr	r7, [sp, #16]
  4bcffc:	e28bb001 	add	fp, fp, #1	; 0x1
  4bd000:	e59d6014 	ldr	r6, [sp, #20]
  4bd004:	e28cc038 	add	ip, ip, #56	; 0x38
  4bd008:	e59d8018 	ldr	r8, [sp, #24]
  4bd00c:	e2833038 	add	r3, r3, #56	; 0x38
  4bd010:	e7971006 	ldr	r1, [r7, r6]
  4bd014:	e5911014 	ldr	r1, [r1, #20]
  4bd018:	e0621001 	rsb	r1, r2, r1
  4bd01c:	e1a011c1 	asr	r1, r1, #3
  4bd020:	e0010198 	mul	r1, r8, r1
  4bd024:	e15b0001 	cmp	fp, r1
  4bd028:	aa000107 	bge	4bd44c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x4d0>
  4bd02c:	e082500c 	add	r5, r2, ip
  4bd030:	e3a06000 	mov	r6, #0	; 0x0
  4bd034:	e5d52032 	ldrb	r2, [r5, #50]
  4bd038:	e58320a4 	str	r2, [r3, #164]
  4bd03c:	e5952010 	ldr	r2, [r5, #16]
  4bd040:	e583b0a0 	str	fp, [r3, #160]
  4bd044:	e5c360d0 	strb	r6, [r3, #208]
  4bd048:	e58320c4 	str	r2, [r3, #196]
  4bd04c:	e5951028 	ldr	r1, [r5, #40]
  4bd050:	e5952024 	ldr	r2, [r5, #36]
  4bd054:	e0622001 	rsb	r2, r2, r1
  4bd058:	e1b02122 	lsrs	r2, r2, #2
  4bd05c:	0affffe1 	beq	4bcfe8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x6c>
  4bd060:	e59d0010 	ldr	r0, [sp, #16]
  4bd064:	e3a01001 	mov	r1, #1	; 0x1
  4bd068:	e59d9014 	ldr	r9, [sp, #20]
  4bd06c:	e5c310d0 	strb	r1, [r3, #208]
  4bd070:	e7902009 	ldr	r2, [r0, r9]
  4bd074:	e5922010 	ldr	r2, [r2, #16]
  4bd078:	e082000c 	add	r0, r2, ip
  4bd07c:	e5d01020 	ldrb	r1, [r0, #32]
  4bd080:	e3510000 	cmp	r1, #0	; 0x0
  4bd084:	0a000070 	beq	4bd24c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x2d0>
  4bd088:	e5951024 	ldr	r1, [r5, #36]
  4bd08c:	e5950028 	ldr	r0, [r5, #40]
  4bd090:	e0610000 	rsb	r0, r1, r0
  4bd094:	e1b00120 	lsrs	r0, r0, #2
  4bd098:	0affffd6 	beq	4bcff8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x7c>
  4bd09c:	e3a02000 	mov	r2, #0	; 0x0
  4bd0a0:	e58d301c 	str	r3, [sp, #28]
  4bd0a4:	e1a06002 	mov	r6, r2
  4bd0a8:	e58dc020 	str	ip, [sp, #32]
  4bd0ac:	ea00000d 	b	4bd0e8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x16c>
  4bd0b0:	e3570000 	cmp	r7, #0	; 0x0
  4bd0b4:	e08a8008 	add	r8, sl, r8
  4bd0b8:	1587b000 	strne	fp, [r7]
  4bd0bc:	e2866001 	add	r6, r6, #1	; 0x1
  4bd0c0:	15907004 	ldrne	r7, [r0, #4]
  4bd0c4:	e0848108 	add	r8, r4, r8, lsl #2
  4bd0c8:	e1a02006 	mov	r2, r6
  4bd0cc:	e2877004 	add	r7, r7, #4	; 0x4
  4bd0d0:	e5887004 	str	r7, [r8, #4]
  4bd0d4:	e5951024 	ldr	r1, [r5, #36]
  4bd0d8:	e5953028 	ldr	r3, [r5, #40]
  4bd0dc:	e0613003 	rsb	r3, r1, r3
  4bd0e0:	e1560143 	cmp	r6, r3, asr #2
  4bd0e4:	2a000051 	bcs	4bd230 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x2b4>
  4bd0e8:	e7918102 	ldr	r8, [r1, r2, lsl #2]
  4bd0ec:	e1a0a088 	lsl	sl, r8, #1
  4bd0f0:	e08a9008 	add	r9, sl, r8
  4bd0f4:	e0840109 	add	r0, r4, r9, lsl #2
  4bd0f8:	e5907004 	ldr	r7, [r0, #4]
  4bd0fc:	e5903008 	ldr	r3, [r0, #8]
  4bd100:	e1570003 	cmp	r7, r3
  4bd104:	1affffe9 	bne	4bd0b0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x134>
  4bd108:	e3a01001 	mov	r1, #1	; 0x1
  4bd10c:	e59d2024 	ldr	r2, [sp, #36]
  4bd110:	eb016ec6 	bl	518c30 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4bd114:	e7943109 	ldr	r3, [r4, r9, lsl #2]
  4bd118:	e0633007 	rsb	r3, r3, r7
  4bd11c:	e1a03143 	asr	r3, r3, #2
  4bd120:	e3500000 	cmp	r0, #0	; 0x0
  4bd124:	058d002c 	streq	r0, [sp, #44]
  4bd128:	01a09000 	moveq	r9, r0
  4bd12c:	1a0000cd 	bne	4bd468 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x4ec>
  4bd130:	e0892103 	add	r2, r9, r3, lsl #2
  4bd134:	e3520000 	cmp	r2, #0	; 0x0
  4bd138:	1789b103 	strne	fp, [r9, r3, lsl #2]
  4bd13c:	e08a3008 	add	r3, sl, r8
  4bd140:	e7942103 	ldr	r2, [r4, r3, lsl #2]
  4bd144:	e1570002 	cmp	r7, r2
  4bd148:	01a0c009 	moveq	ip, r9
  4bd14c:	0a00000d 	beq	4bd188 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x20c>
  4bd150:	e2821004 	add	r1, r2, #4	; 0x4
  4bd154:	e3a03000 	mov	r3, #0	; 0x0
  4bd158:	e0611007 	rsb	r1, r1, r7
  4bd15c:	e3c10003 	bic	r0, r1, #3	; 0x3
  4bd160:	e2800004 	add	r0, r0, #4	; 0x4
  4bd164:	e0891003 	add	r1, r9, r3
  4bd168:	e3510000 	cmp	r1, #0	; 0x0
  4bd16c:	17921003 	ldrne	r1, [r2, r3]
  4bd170:	17891003 	strne	r1, [r9, r3]
  4bd174:	e2833004 	add	r3, r3, #4	; 0x4
  4bd178:	e1530000 	cmp	r3, r0
  4bd17c:	1afffff8 	bne	4bd164 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x1e8>
  4bd180:	e0827003 	add	r7, r2, r3
  4bd184:	e089c003 	add	ip, r9, r3
  4bd188:	e08a3008 	add	r3, sl, r8
  4bd18c:	e28cc004 	add	ip, ip, #4	; 0x4
  4bd190:	e0843103 	add	r3, r4, r3, lsl #2
  4bd194:	e5931004 	ldr	r1, [r3, #4]
  4bd198:	e1510007 	cmp	r1, r7
  4bd19c:	0a00000d 	beq	4bd1d8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x25c>
  4bd1a0:	e1a02007 	mov	r2, r7
  4bd1a4:	e1a0300c 	mov	r3, ip
  4bd1a8:	e3530000 	cmp	r3, #0	; 0x0
  4bd1ac:	15920000 	ldrne	r0, [r2]
  4bd1b0:	e2822004 	add	r2, r2, #4	; 0x4
  4bd1b4:	15830000 	strne	r0, [r3]
  4bd1b8:	e1510002 	cmp	r1, r2
  4bd1bc:	e2833004 	add	r3, r3, #4	; 0x4
  4bd1c0:	1afffff8 	bne	4bd1a8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x22c>
  4bd1c4:	e2877004 	add	r7, r7, #4	; 0x4
  4bd1c8:	e0673001 	rsb	r3, r7, r1
  4bd1cc:	e3c33003 	bic	r3, r3, #3	; 0x3
  4bd1d0:	e2833004 	add	r3, r3, #4	; 0x4
  4bd1d4:	e08cc003 	add	ip, ip, r3
  4bd1d8:	e08a3008 	add	r3, sl, r8
  4bd1dc:	e7940103 	ldr	r0, [r4, r3, lsl #2]
  4bd1e0:	e3500000 	cmp	r0, #0	; 0x0
  4bd1e4:	0a000003 	beq	4bd1f8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x27c>
  4bd1e8:	e3a01000 	mov	r1, #0	; 0x0
  4bd1ec:	e58dc00c 	str	ip, [sp, #12]
  4bd1f0:	ebfb3c62 	bl	38c380 <_Z10CustomFreePvi>
  4bd1f4:	e59dc00c 	ldr	ip, [sp, #12]
  4bd1f8:	e08a8008 	add	r8, sl, r8
  4bd1fc:	e59d102c 	ldr	r1, [sp, #44]
  4bd200:	e2866001 	add	r6, r6, #1	; 0x1
  4bd204:	e0843108 	add	r3, r4, r8, lsl #2
  4bd208:	e7849108 	str	r9, [r4, r8, lsl #2]
  4bd20c:	e0892001 	add	r2, r9, r1
  4bd210:	e583c004 	str	ip, [r3, #4]
  4bd214:	e5832008 	str	r2, [r3, #8]
  4bd218:	e1a02006 	mov	r2, r6
  4bd21c:	e5951024 	ldr	r1, [r5, #36]
  4bd220:	e5953028 	ldr	r3, [r5, #40]
  4bd224:	e0613003 	rsb	r3, r1, r3
  4bd228:	e1560143 	cmp	r6, r3, asr #2
  4bd22c:	3affffad 	bcc	4bd0e8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x16c>
  4bd230:	e59d6010 	ldr	r6, [sp, #16]
  4bd234:	e59d5014 	ldr	r5, [sp, #20]
  4bd238:	e59d301c 	ldr	r3, [sp, #28]
  4bd23c:	e59dc020 	ldr	ip, [sp, #32]
  4bd240:	e7962005 	ldr	r2, [r6, r5]
  4bd244:	e5922010 	ldr	r2, [r2, #16]
  4bd248:	eaffff6a 	b	4bcff8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x7c>
  4bd24c:	e1c081d8 	ldrd	r8, [r0, #24]
  4bd250:	e1a06008 	mov	r6, r8
  4bd254:	e1a07009 	mov	r7, r9
  4bd258:	e3a08002 	mov	r8, #2	; 0x2
  4bd25c:	e3a09000 	mov	r9, #0	; 0x0
  4bd260:	e0066008 	and	r6, r6, r8
  4bd264:	e0077009 	and	r7, r7, r9
  4bd268:	e1969007 	orrs	r9, r6, r7
  4bd26c:	0affff61 	beq	4bcff8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x7c>
  4bd270:	e5950024 	ldr	r0, [r5, #36]
  4bd274:	e5956028 	ldr	r6, [r5, #40]
  4bd278:	e0606006 	rsb	r6, r0, r6
  4bd27c:	e1b06126 	lsrs	r6, r6, #2
  4bd280:	0affff5c 	beq	4bcff8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x7c>
  4bd284:	e1a06001 	mov	r6, r1
  4bd288:	e58d301c 	str	r3, [sp, #28]
  4bd28c:	e58dc020 	str	ip, [sp, #32]
  4bd290:	e1a09004 	mov	r9, r4
  4bd294:	ea00000d 	b	4bd2d0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x354>
  4bd298:	e3570000 	cmp	r7, #0	; 0x0
  4bd29c:	e08a8008 	add	r8, sl, r8
  4bd2a0:	1587b000 	strne	fp, [r7]
  4bd2a4:	e2866001 	add	r6, r6, #1	; 0x1
  4bd2a8:	1594704c 	ldrne	r7, [r4, #76]
  4bd2ac:	e0898108 	add	r8, r9, r8, lsl #2
  4bd2b0:	e1a01006 	mov	r1, r6
  4bd2b4:	e2877004 	add	r7, r7, #4	; 0x4
  4bd2b8:	e588704c 	str	r7, [r8, #76]
  4bd2bc:	e5950024 	ldr	r0, [r5, #36]
  4bd2c0:	e5953028 	ldr	r3, [r5, #40]
  4bd2c4:	e0603003 	rsb	r3, r0, r3
  4bd2c8:	e1560143 	cmp	r6, r3, asr #2
  4bd2cc:	2a000056 	bcs	4bd42c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x4b0>
  4bd2d0:	e7908101 	ldr	r8, [r0, r1, lsl #2]
  4bd2d4:	e1a0a088 	lsl	sl, r8, #1
  4bd2d8:	e08a3008 	add	r3, sl, r8
  4bd2dc:	e1a03103 	lsl	r3, r3, #2
  4bd2e0:	e0894003 	add	r4, r9, r3
  4bd2e4:	e594704c 	ldr	r7, [r4, #76]
  4bd2e8:	e5942050 	ldr	r2, [r4, #80]
  4bd2ec:	e1570002 	cmp	r7, r2
  4bd2f0:	1affffe8 	bne	4bd298 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x31c>
  4bd2f4:	e2833048 	add	r3, r3, #72	; 0x48
  4bd2f8:	e3a01001 	mov	r1, #1	; 0x1
  4bd2fc:	e0890003 	add	r0, r9, r3
  4bd300:	e59d2028 	ldr	r2, [sp, #40]
  4bd304:	eb016e49 	bl	518c30 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4bd308:	e5943048 	ldr	r3, [r4, #72]
  4bd30c:	e0633007 	rsb	r3, r3, r7
  4bd310:	e1a03143 	asr	r3, r3, #2
  4bd314:	e3500000 	cmp	r0, #0	; 0x0
  4bd318:	058d002c 	streq	r0, [sp, #44]
  4bd31c:	01a04000 	moveq	r4, r0
  4bd320:	1a000057 	bne	4bd484 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x508>
  4bd324:	e0842103 	add	r2, r4, r3, lsl #2
  4bd328:	e3520000 	cmp	r2, #0	; 0x0
  4bd32c:	1784b103 	strne	fp, [r4, r3, lsl #2]
  4bd330:	e08a3008 	add	r3, sl, r8
  4bd334:	e0893103 	add	r3, r9, r3, lsl #2
  4bd338:	e5932048 	ldr	r2, [r3, #72]
  4bd33c:	e1570002 	cmp	r7, r2
  4bd340:	01a03004 	moveq	r3, r4
  4bd344:	0a00000d 	beq	4bd380 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x404>
  4bd348:	e2821004 	add	r1, r2, #4	; 0x4
  4bd34c:	e3a03000 	mov	r3, #0	; 0x0
  4bd350:	e0611007 	rsb	r1, r1, r7
  4bd354:	e3c10003 	bic	r0, r1, #3	; 0x3
  4bd358:	e2800004 	add	r0, r0, #4	; 0x4
  4bd35c:	e0841003 	add	r1, r4, r3
  4bd360:	e3510000 	cmp	r1, #0	; 0x0
  4bd364:	17921003 	ldrne	r1, [r2, r3]
  4bd368:	17841003 	strne	r1, [r4, r3]
  4bd36c:	e2833004 	add	r3, r3, #4	; 0x4
  4bd370:	e1530000 	cmp	r3, r0
  4bd374:	1afffff8 	bne	4bd35c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x3e0>
  4bd378:	e0827003 	add	r7, r2, r3
  4bd37c:	e0843003 	add	r3, r4, r3
  4bd380:	e08a2008 	add	r2, sl, r8
  4bd384:	e283c004 	add	ip, r3, #4	; 0x4
  4bd388:	e0892102 	add	r2, r9, r2, lsl #2
  4bd38c:	e592104c 	ldr	r1, [r2, #76]
  4bd390:	e1510007 	cmp	r1, r7
  4bd394:	0a00000d 	beq	4bd3d0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x454>
  4bd398:	e1a02007 	mov	r2, r7
  4bd39c:	e1a0300c 	mov	r3, ip
  4bd3a0:	e3530000 	cmp	r3, #0	; 0x0
  4bd3a4:	15920000 	ldrne	r0, [r2]
  4bd3a8:	e2822004 	add	r2, r2, #4	; 0x4
  4bd3ac:	15830000 	strne	r0, [r3]
  4bd3b0:	e1510002 	cmp	r1, r2
  4bd3b4:	e2833004 	add	r3, r3, #4	; 0x4
  4bd3b8:	1afffff8 	bne	4bd3a0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x424>
  4bd3bc:	e2877004 	add	r7, r7, #4	; 0x4
  4bd3c0:	e0673001 	rsb	r3, r7, r1
  4bd3c4:	e3c33003 	bic	r3, r3, #3	; 0x3
  4bd3c8:	e2833004 	add	r3, r3, #4	; 0x4
  4bd3cc:	e08cc003 	add	ip, ip, r3
  4bd3d0:	e08a3008 	add	r3, sl, r8
  4bd3d4:	e0893103 	add	r3, r9, r3, lsl #2
  4bd3d8:	e5930048 	ldr	r0, [r3, #72]
  4bd3dc:	e3500000 	cmp	r0, #0	; 0x0
  4bd3e0:	0a000003 	beq	4bd3f4 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x478>
  4bd3e4:	e3a01000 	mov	r1, #0	; 0x0
  4bd3e8:	e58dc00c 	str	ip, [sp, #12]
  4bd3ec:	ebfb3be3 	bl	38c380 <_Z10CustomFreePvi>
  4bd3f0:	e59dc00c 	ldr	ip, [sp, #12]
  4bd3f4:	e08a8008 	add	r8, sl, r8
  4bd3f8:	e59d002c 	ldr	r0, [sp, #44]
  4bd3fc:	e2866001 	add	r6, r6, #1	; 0x1
  4bd400:	e0898108 	add	r8, r9, r8, lsl #2
  4bd404:	e0843000 	add	r3, r4, r0
  4bd408:	e1a01006 	mov	r1, r6
  4bd40c:	e5883050 	str	r3, [r8, #80]
  4bd410:	e588c04c 	str	ip, [r8, #76]
  4bd414:	e5884048 	str	r4, [r8, #72]
  4bd418:	e5950024 	ldr	r0, [r5, #36]
  4bd41c:	e5953028 	ldr	r3, [r5, #40]
  4bd420:	e0603003 	rsb	r3, r0, r3
  4bd424:	e1560143 	cmp	r6, r3, asr #2
  4bd428:	3affffa8 	bcc	4bd2d0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x354>
  4bd42c:	e59d5010 	ldr	r5, [sp, #16]
  4bd430:	e1a04009 	mov	r4, r9
  4bd434:	e59d1014 	ldr	r1, [sp, #20]
  4bd438:	e59d301c 	ldr	r3, [sp, #28]
  4bd43c:	e59dc020 	ldr	ip, [sp, #32]
  4bd440:	e7952001 	ldr	r2, [r5, r1]
  4bd444:	e5922010 	ldr	r2, [r2, #16]
  4bd448:	eafffeea 	b	4bcff8 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x7c>
  4bd44c:	e59f5088 	ldr	r5, [pc, #136]	; 4bd4dc <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x560>
  4bd450:	e08f5005 	add	r5, pc, r5
  4bd454:	e5953000 	ldr	r3, [r5]
  4bd458:	e3530000 	cmp	r3, #0	; 0x0
  4bd45c:	0a00000f 	beq	4bd4a0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x524>
  4bd460:	e28dd034 	add	sp, sp, #52	; 0x34
  4bd464:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4bd468:	e1a00100 	lsl	r0, r0, #2
  4bd46c:	e58d300c 	str	r3, [sp, #12]
  4bd470:	e58d002c 	str	r0, [sp, #44]
  4bd474:	ebfb3bbb 	bl	38c368 <_Z11CustomAllocj>
  4bd478:	e59d300c 	ldr	r3, [sp, #12]
  4bd47c:	e1a09000 	mov	r9, r0
  4bd480:	eaffff2a 	b	4bd130 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x1b4>
  4bd484:	e1a00100 	lsl	r0, r0, #2
  4bd488:	e58d300c 	str	r3, [sp, #12]
  4bd48c:	e58d002c 	str	r0, [sp, #44]
  4bd490:	ebfb3bb4 	bl	38c368 <_Z11CustomAllocj>
  4bd494:	e59d300c 	ldr	r3, [sp, #12]
  4bd498:	e1a04000 	mov	r4, r0
  4bd49c:	eaffffa0 	b	4bd324 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x3a8>
  4bd4a0:	e59f1038 	ldr	r1, [pc, #56]	; 4bd4e0 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x564>
  4bd4a4:	e3a02e16 	mov	r2, #352	; 0x160
  4bd4a8:	e2833001 	add	r3, r3, #1	; 0x1
  4bd4ac:	e3a00060 	mov	r0, #96	; 0x60
  4bd4b0:	e08f1001 	add	r1, pc, r1
  4bd4b4:	ebfb3b7c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4bd4b8:	e1a01004 	mov	r1, r4
  4bd4bc:	e1a06000 	mov	r6, r0
  4bd4c0:	eb00269b 	bl	4c6f34 <_ZN16SpawnZoneTweakerC1EP8SpawnMgr>
  4bd4c4:	e5856000 	str	r6, [r5]
  4bd4c8:	eaffffe4 	b	4bd460 <_ZN8SpawnMgr23CreateAllSpawnInstancesEv+0x4e4>
  4bd4cc:	009c8520 	.word	0x009c8520
  4bd4d0:	00003600 	.word	0x00003600
  4bd4d4:	0086ced8 	.word	0x0086ced8
  4bd4d8:	0086cec4 	.word	0x0086cec4
  4bd4dc:	00b70d18 	.word	0x00b70d18
  4bd4e0:	0087dc9c 	.word	0x0087dc9c
