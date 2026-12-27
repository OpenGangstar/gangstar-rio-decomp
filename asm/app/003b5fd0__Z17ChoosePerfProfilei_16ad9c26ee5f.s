/* _Z17ChoosePerfProfilei
 * ChoosePerfProfile(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7791
 * Address: 0x003b5fd0  Size: 0x9e4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:ChoosePerfProfile
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7791
 * Status: analysis listing
 */

003b5fd0 <_Z17ChoosePerfProfilei>:
  3b5fd0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b5fd4:	e24dd054 	sub	sp, sp, #84	; 0x54
  3b5fd8:	ebff6d94 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  3b5fdc:	e28d5038 	add	r5, sp, #56	; 0x38
  3b5fe0:	e59f4940 	ldr	r4, [pc, #2368]	; 3b6928 <_Z17ChoosePerfProfilei+0x958>
  3b5fe4:	e08f4004 	add	r4, pc, r4
  3b5fe8:	e58d000c 	str	r0, [sp, #12]
  3b5fec:	ebff6d87 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  3b5ff0:	e59f1934 	ldr	r1, [pc, #2356]	; 3b692c <_Z17ChoosePerfProfilei+0x95c>
  3b5ff4:	e28d204c 	add	r2, sp, #76	; 0x4c
  3b5ff8:	e08f1001 	add	r1, pc, r1
  3b5ffc:	e58d0014 	str	r0, [sp, #20]
  3b6000:	e1a00005 	mov	r0, r5
  3b6004:	eb00fc0f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3b6008:	e59d1014 	ldr	r1, [sp, #20]
  3b600c:	e59d000c 	ldr	r0, [sp, #12]
  3b6010:	e28d2034 	add	r2, sp, #52	; 0x34
  3b6014:	e58d2018 	str	r2, [sp, #24]
  3b6018:	e1500001 	cmp	r0, r1
  3b601c:	b1a03001 	movlt	r3, r1
  3b6020:	b58d0014 	strlt	r0, [sp, #20]
  3b6024:	b1a01000 	movlt	r1, r0
  3b6028:	e3010f01 	movw	r0, #7937	; 0x1f01
  3b602c:	b58d300c 	strlt	r3, [sp, #12]
  3b6030:	e28d3030 	add	r3, sp, #48	; 0x30
  3b6034:	e58d3010 	str	r3, [sp, #16]
  3b6038:	e59f38f0 	ldr	r3, [pc, #2288]	; 3b6930 <_Z17ChoosePerfProfilei+0x960>
  3b603c:	e59dc00c 	ldr	ip, [sp, #12]
  3b6040:	e7942003 	ldr	r2, [r4, r3]
  3b6044:	e59f38e8 	ldr	r3, [pc, #2280]	; 3b6934 <_Z17ChoosePerfProfilei+0x964>
  3b6048:	e582c000 	str	ip, [r2]
  3b604c:	e7943003 	ldr	r3, [r4, r3]
  3b6050:	e5831000 	str	r1, [r3]
  3b6054:	ebfeea59 	bl	3709c0 <_ZN3glf11GlobalsBaseD1Ev-0xb88>
  3b6058:	e28d2048 	add	r2, sp, #72	; 0x48
  3b605c:	e1a01000 	mov	r1, r0
  3b6060:	e59d0018 	ldr	r0, [sp, #24]
  3b6064:	eb00fbf7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3b6068:	ebfef014 	bl	3720c0 <_ZN3glf20AndroidGetMemoryInfoEv>
  3b606c:	ee070a90 	fmsr	s15, r0
  3b6070:	eefd7ae7 	ftosizs	s15, s15
  3b6074:	edcd7a08 	fsts	s15, [sp, #32]
  3b6078:	eb0643bf 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3b607c:	e28d2044 	add	r2, sp, #68	; 0x44
  3b6080:	e1a01000 	mov	r1, r0
  3b6084:	e59d0010 	ldr	r0, [sp, #16]
  3b6088:	eb00fbee 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3b608c:	eb0643ba 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3b6090:	e59f18a0 	ldr	r1, [pc, #2208]	; 3b6938 <_Z17ChoosePerfProfilei+0x968>
  3b6094:	e08f1001 	add	r1, pc, r1
  3b6098:	ebfeec97 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3b609c:	e3500000 	cmp	r0, #0	; 0x0
  3b60a0:	0a000002 	beq	3b60b0 <_Z17ChoosePerfProfilei+0xe0>
  3b60a4:	e59d000c 	ldr	r0, [sp, #12]
  3b60a8:	e3500e32 	cmp	r0, #800	; 0x320
  3b60ac:	0a0001c8 	beq	3b67d4 <_Z17ChoosePerfProfilei+0x804>
  3b60b0:	eb064413 	bl	547104 <_Z27AndroidGetPhoneManufacturerv>
  3b60b4:	e59f1880 	ldr	r1, [pc, #2176]	; 3b693c <_Z17ChoosePerfProfilei+0x96c>
  3b60b8:	e08f1001 	add	r1, pc, r1
  3b60bc:	e58d0024 	str	r0, [sp, #36]
  3b60c0:	e59d0010 	ldr	r0, [sp, #16]
  3b60c4:	eb0107f6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b60c8:	e3500000 	cmp	r0, #0	; 0x0
  3b60cc:	1a000189 	bne	3b66f8 <_Z17ChoosePerfProfilei+0x728>
  3b60d0:	e59f3868 	ldr	r3, [pc, #2152]	; 3b6940 <_Z17ChoosePerfProfilei+0x970>
  3b60d4:	e3a02001 	mov	r2, #1	; 0x1
  3b60d8:	e59f1864 	ldr	r1, [pc, #2148]	; 3b6944 <_Z17ChoosePerfProfilei+0x974>
  3b60dc:	e1a00005 	mov	r0, r5
  3b60e0:	e7943003 	ldr	r3, [r4, r3]
  3b60e4:	e08f1001 	add	r1, pc, r1
  3b60e8:	e5c32000 	strb	r2, [r3]
  3b60ec:	eb00ffe1 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  3b60f0:	e59d0030 	ldr	r0, [sp, #48]
  3b60f4:	e28d103c 	add	r1, sp, #60	; 0x3c
  3b60f8:	e28d2040 	add	r2, sp, #64	; 0x40
  3b60fc:	e240000c 	sub	r0, r0, #12	; 0xc
  3b6100:	eb013be6 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3b6104:	e28d3050 	add	r3, sp, #80	; 0x50
  3b6108:	e59d1024 	ldr	r1, [sp, #36]
  3b610c:	e5230024 	str	r0, [r3, #-36]!
  3b6110:	e1a00003 	mov	r0, r3
  3b6114:	ebfffbc9 	bl	3b5040 <_Z20detectSpecialDevicesSbIcSt11char_traitsIcE13GameAllocatorIcEEPKc>
  3b6118:	e59f3828 	ldr	r3, [pc, #2088]	; 3b6948 <_Z17ChoosePerfProfilei+0x978>
  3b611c:	e59d602c 	ldr	r6, [sp, #44]
  3b6120:	e7943003 	ldr	r3, [r4, r3]
  3b6124:	e246600c 	sub	r6, r6, #12	; 0xc
  3b6128:	e1560003 	cmp	r6, r3
  3b612c:	e58d301c 	str	r3, [sp, #28]
  3b6130:	1a0001f3 	bne	3b6904 <_Z17ChoosePerfProfilei+0x934>
  3b6134:	e59fb810 	ldr	fp, [pc, #2064]	; 3b694c <_Z17ChoosePerfProfilei+0x97c>
  3b6138:	e1a00005 	mov	r0, r5
  3b613c:	ebfffc13 	bl	3b5190 <_Z29chooseProfileForSpecialDeviceRSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3b6140:	e794300b 	ldr	r3, [r4, fp]
  3b6144:	e8930220 	ldm	r3, {r5, r9}
  3b6148:	e0659009 	rsb	r9, r5, r9
  3b614c:	e1a09149 	asr	r9, r9, #2
  3b6150:	e0699189 	rsb	r9, r9, r9, lsl #3
  3b6154:	e0899489 	add	r9, r9, r9, lsl #9
  3b6158:	e0899909 	add	r9, r9, r9, lsl #18
  3b615c:	e2699000 	rsb	r9, r9, #0	; 0x0
  3b6160:	e3590000 	cmp	r9, #0	; 0x0
  3b6164:	da000052 	ble	3b62b4 <_Z17ChoosePerfProfilei+0x2e4>
  3b6168:	e59f37e0 	ldr	r3, [pc, #2016]	; 3b6950 <_Z17ChoosePerfProfilei+0x980>
  3b616c:	e3a06000 	mov	r6, #0	; 0x0
  3b6170:	e1a07006 	mov	r7, r6
  3b6174:	e58d4000 	str	r4, [sp]
  3b6178:	e08f8003 	add	r8, pc, r3
  3b617c:	ea000002 	b	3b618c <_Z17ChoosePerfProfilei+0x1bc>
  3b6180:	e2877001 	add	r7, r7, #1	; 0x1
  3b6184:	e1570009 	cmp	r7, r9
  3b6188:	0a0000fd 	beq	3b6584 <_Z17ChoosePerfProfilei+0x5b4>
  3b618c:	e085a006 	add	sl, r5, r6
  3b6190:	e1a01008 	mov	r1, r8
  3b6194:	e2866f49 	add	r6, r6, #292	; 0x124
  3b6198:	e59a3030 	ldr	r3, [sl, #48]
  3b619c:	e1a00003 	mov	r0, r3
  3b61a0:	e513400c 	ldr	r4, [r3, #-12]
  3b61a4:	e354000e 	cmp	r4, #14	; 0xe
  3b61a8:	31a02004 	movcc	r2, r4
  3b61ac:	23a0200e 	movcs	r2, #14	; 0xe
  3b61b0:	ebfeead7 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3b61b4:	e3500000 	cmp	r0, #0	; 0x0
  3b61b8:	1afffff0 	bne	3b6180 <_Z17ChoosePerfProfilei+0x1b0>
  3b61bc:	e354000e 	cmp	r4, #14	; 0xe
  3b61c0:	1affffee 	bne	3b6180 <_Z17ChoosePerfProfilei+0x1b0>
  3b61c4:	e59d4000 	ldr	r4, [sp]
  3b61c8:	e59f6784 	ldr	r6, [pc, #1924]	; 3b6954 <_Z17ChoosePerfProfilei+0x984>
  3b61cc:	e7943006 	ldr	r3, [r4, r6]
  3b61d0:	e583a000 	str	sl, [r3]
  3b61d4:	e3a08000 	mov	r8, #0	; 0x0
  3b61d8:	e1a06008 	mov	r6, r8
  3b61dc:	e1560007 	cmp	r6, r7
  3b61e0:	0a00002b 	beq	3b6294 <_Z17ChoosePerfProfilei+0x2c4>
  3b61e4:	e0855008 	add	r5, r5, r8
  3b61e8:	e1a00005 	mov	r0, r5
  3b61ec:	ebfffb31 	bl	3b4eb8 <_Z13has_GPU_NamesRN7Structs11PerfProfileE>
  3b61f0:	e3500000 	cmp	r0, #0	; 0x0
  3b61f4:	1a00009b 	bne	3b6468 <_Z17ChoosePerfProfilei+0x498>
  3b61f8:	e1a00005 	mov	r0, r5
  3b61fc:	e3a0a001 	mov	sl, #1	; 0x1
  3b6200:	ebfffb36 	bl	3b4ee0 <_Z16has_Memory_RangeRN7Structs11PerfProfileE>
  3b6204:	e3500000 	cmp	r0, #0	; 0x0
  3b6208:	1a00009f 	bne	3b648c <_Z17ChoosePerfProfilei+0x4bc>
  3b620c:	e1a00005 	mov	r0, r5
  3b6210:	e3a01001 	mov	r1, #1	; 0x1
  3b6214:	e58d1000 	str	r1, [sp]
  3b6218:	ebfffb38 	bl	3b4f00 <_Z21has_ScreenWidth_RangeRN7Structs11PerfProfileE>
  3b621c:	e3500000 	cmp	r0, #0	; 0x0
  3b6220:	1a0000a3 	bne	3b64b4 <_Z17ChoosePerfProfilei+0x4e4>
  3b6224:	e1a00005 	mov	r0, r5
  3b6228:	e3a02001 	mov	r2, #1	; 0x1
  3b622c:	e58d2004 	str	r2, [sp, #4]
  3b6230:	ebfffb3a 	bl	3b4f20 <_Z22has_ScreenHeight_RangeRN7Structs11PerfProfileE>
  3b6234:	e3500000 	cmp	r0, #0	; 0x0
  3b6238:	1a0000a7 	bne	3b64dc <_Z17ChoosePerfProfilei+0x50c>
  3b623c:	e3a03001 	mov	r3, #1	; 0x1
  3b6240:	e58d3008 	str	r3, [sp, #8]
  3b6244:	e1a00005 	mov	r0, r5
  3b6248:	ebfffb3c 	bl	3b4f40 <_Z15has_Model_NamesRN7Structs11PerfProfileE>
  3b624c:	e3500000 	cmp	r0, #0	; 0x0
  3b6250:	1a00007e 	bne	3b6450 <_Z17ChoosePerfProfilei+0x480>
  3b6254:	e3a03001 	mov	r3, #1	; 0x1
  3b6258:	e35a0000 	cmp	sl, #0	; 0x0
  3b625c:	0a00000a 	beq	3b628c <_Z17ChoosePerfProfilei+0x2bc>
  3b6260:	e59dc000 	ldr	ip, [sp]
  3b6264:	e35c0000 	cmp	ip, #0	; 0x0
  3b6268:	0a000007 	beq	3b628c <_Z17ChoosePerfProfilei+0x2bc>
  3b626c:	e59d0004 	ldr	r0, [sp, #4]
  3b6270:	e3500000 	cmp	r0, #0	; 0x0
  3b6274:	0a000004 	beq	3b628c <_Z17ChoosePerfProfilei+0x2bc>
  3b6278:	e59d1008 	ldr	r1, [sp, #8]
  3b627c:	e3510000 	cmp	r1, #0	; 0x0
  3b6280:	0a000001 	beq	3b628c <_Z17ChoosePerfProfilei+0x2bc>
  3b6284:	e3530000 	cmp	r3, #0	; 0x0
  3b6288:	1a00009a 	bne	3b64f8 <_Z17ChoosePerfProfilei+0x528>
  3b628c:	e794300b 	ldr	r3, [r4, fp]
  3b6290:	e5935000 	ldr	r5, [r3]
  3b6294:	e2866001 	add	r6, r6, #1	; 0x1
  3b6298:	e2888f49 	add	r8, r8, #292	; 0x124
  3b629c:	e1560009 	cmp	r6, r9
  3b62a0:	0a00009b 	beq	3b6514 <_Z17ChoosePerfProfilei+0x544>
  3b62a4:	e794300b 	ldr	r3, [r4, fp]
  3b62a8:	e5935000 	ldr	r5, [r3]
  3b62ac:	eaffffca 	b	3b61dc <_Z17ChoosePerfProfilei+0x20c>
  3b62b0:	e59d4000 	ldr	r4, [sp]
  3b62b4:	e59f169c 	ldr	r1, [pc, #1692]	; 3b6958 <_Z17ChoosePerfProfilei+0x988>
  3b62b8:	e59d0010 	ldr	r0, [sp, #16]
  3b62bc:	e08f1001 	add	r1, pc, r1
  3b62c0:	eb010777 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b62c4:	e3500000 	cmp	r0, #0	; 0x0
  3b62c8:	1a0000b0 	bne	3b6590 <_Z17ChoosePerfProfilei+0x5c0>
  3b62cc:	e59f6680 	ldr	r6, [pc, #1664]	; 3b6954 <_Z17ChoosePerfProfilei+0x984>
  3b62d0:	e306adb7 	movw	sl, #28087	; 0x6db7
  3b62d4:	e59f3680 	ldr	r3, [pc, #1664]	; 3b695c <_Z17ChoosePerfProfilei+0x98c>
  3b62d8:	e34ba6db 	movt	sl, #46811	; 0xb6db
  3b62dc:	e7942006 	ldr	r2, [r4, r6]
  3b62e0:	e7943003 	ldr	r3, [r4, r3]
  3b62e4:	e5925000 	ldr	r5, [r2]
  3b62e8:	e3a02001 	mov	r2, #1	; 0x1
  3b62ec:	e5c32000 	strb	r2, [r3]
  3b62f0:	e595107c 	ldr	r1, [r5, #124]
  3b62f4:	e595e078 	ldr	lr, [r5, #120]
  3b62f8:	e06e1001 	rsb	r1, lr, r1
  3b62fc:	e1a03141 	asr	r3, r1, #2
  3b6300:	e003039a 	mul	r3, sl, r3
  3b6304:	e3530000 	cmp	r3, #0	; 0x0
  3b6308:	0a000027 	beq	3b63ac <_Z17ChoosePerfProfilei+0x3dc>
  3b630c:	eeb37a04 	fconsts	s14, #52
  3b6310:	e3a03000 	mov	r3, #0	; 0x0
  3b6314:	e1a08003 	mov	r8, r3
  3b6318:	e1a07283 	lsl	r7, r3, #5
  3b631c:	e0477103 	sub	r7, r7, r3, lsl #2
  3b6320:	e08e3007 	add	r3, lr, r7
  3b6324:	e5932010 	ldr	r2, [r3, #16]
  3b6328:	e593c014 	ldr	ip, [r3, #20]
  3b632c:	e062300c 	rsb	r3, r2, ip
  3b6330:	e1b03123 	lsrs	r3, r3, #2
  3b6334:	13a01000 	movne	r1, #0	; 0x0
  3b6338:	11a03001 	movne	r3, r1
  3b633c:	0a000014 	beq	3b6394 <_Z17ChoosePerfProfilei+0x3c4>
  3b6340:	e0820101 	add	r0, r2, r1, lsl #2
  3b6344:	edd07a00 	flds	s15, [r0]
  3b6348:	eef57a40 	fcmpzs	s15
  3b634c:	e2833001 	add	r3, r3, #1	; 0x1
  3b6350:	eef1fa10 	fmstat
  3b6354:	0a000008 	beq	3b637c <_Z17ChoosePerfProfilei+0x3ac>
  3b6358:	ee777a87 	fadds	s15, s15, s14
  3b635c:	e7940006 	ldr	r0, [r4, r6]
  3b6360:	ee17ca90 	fmrs	ip, s15
  3b6364:	e782c101 	str	ip, [r2, r1, lsl #2]
  3b6368:	e5905000 	ldr	r5, [r0]
  3b636c:	e595e078 	ldr	lr, [r5, #120]
  3b6370:	e08e1007 	add	r1, lr, r7
  3b6374:	e5912010 	ldr	r2, [r1, #16]
  3b6378:	e591c014 	ldr	ip, [r1, #20]
  3b637c:	e062000c 	rsb	r0, r2, ip
  3b6380:	e1a01003 	mov	r1, r3
  3b6384:	e1530140 	cmp	r3, r0, asr #2
  3b6388:	3affffec 	bcc	3b6340 <_Z17ChoosePerfProfilei+0x370>
  3b638c:	e595107c 	ldr	r1, [r5, #124]
  3b6390:	e06e1001 	rsb	r1, lr, r1
  3b6394:	e1a02141 	asr	r2, r1, #2
  3b6398:	e2888001 	add	r8, r8, #1	; 0x1
  3b639c:	e1a03008 	mov	r3, r8
  3b63a0:	e002029a 	mul	r2, sl, r2
  3b63a4:	e1520008 	cmp	r2, r8
  3b63a8:	8affffda 	bhi	3b6318 <_Z17ChoosePerfProfilei+0x348>
  3b63ac:	e59d000c 	ldr	r0, [sp, #12]
  3b63b0:	e3500e2d 	cmp	r0, #720	; 0x2d0
  3b63b4:	da000008 	ble	3b63dc <_Z17ChoosePerfProfilei+0x40c>
  3b63b8:	e59f6594 	ldr	r6, [pc, #1428]	; 3b6954 <_Z17ChoosePerfProfilei+0x984>
  3b63bc:	e59f159c 	ldr	r1, [pc, #1436]	; 3b6960 <_Z17ChoosePerfProfilei+0x990>
  3b63c0:	e7943006 	ldr	r3, [r4, r6]
  3b63c4:	e08f1001 	add	r1, pc, r1
  3b63c8:	e5930000 	ldr	r0, [r3]
  3b63cc:	e2800030 	add	r0, r0, #48	; 0x30
  3b63d0:	eb010733 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b63d4:	e3500000 	cmp	r0, #0	; 0x0
  3b63d8:	0a000006 	beq	3b63f8 <_Z17ChoosePerfProfilei+0x428>
  3b63dc:	eb0642e6 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3b63e0:	e59f157c 	ldr	r1, [pc, #1404]	; 3b6964 <_Z17ChoosePerfProfilei+0x994>
  3b63e4:	e08f1001 	add	r1, pc, r1
  3b63e8:	ebfeebc3 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3b63ec:	e3500000 	cmp	r0, #0	; 0x0
  3b63f0:	0a0000fc 	beq	3b67e8 <_Z17ChoosePerfProfilei+0x818>
  3b63f4:	e59f6558 	ldr	r6, [pc, #1368]	; 3b6954 <_Z17ChoosePerfProfilei+0x984>
  3b63f8:	eef77a00 	fconsts	s15, #112
  3b63fc:	e7943006 	ldr	r3, [r4, r6]
  3b6400:	e5933000 	ldr	r3, [r3]
  3b6404:	edc37a1c 	fsts	s15, [r3, #112]
  3b6408:	ebfffb8b 	bl	3b523c <_Z30customProfileForSpecialDevicesv>
  3b640c:	e59d4030 	ldr	r4, [sp, #48]
  3b6410:	e59d101c 	ldr	r1, [sp, #28]
  3b6414:	e244400c 	sub	r4, r4, #12	; 0xc
  3b6418:	e1510004 	cmp	r1, r4
  3b641c:	1a00012f 	bne	3b68e0 <_Z17ChoosePerfProfilei+0x910>
  3b6420:	e59d4034 	ldr	r4, [sp, #52]
  3b6424:	e59d201c 	ldr	r2, [sp, #28]
  3b6428:	e244400c 	sub	r4, r4, #12	; 0xc
  3b642c:	e1520004 	cmp	r2, r4
  3b6430:	1a000121 	bne	3b68bc <_Z17ChoosePerfProfilei+0x8ec>
  3b6434:	e59d4038 	ldr	r4, [sp, #56]
  3b6438:	e59d301c 	ldr	r3, [sp, #28]
  3b643c:	e244400c 	sub	r4, r4, #12	; 0xc
  3b6440:	e1530004 	cmp	r3, r4
  3b6444:	1a000113 	bne	3b6898 <_Z17ChoosePerfProfilei+0x8c8>
  3b6448:	e28dd054 	add	sp, sp, #84	; 0x54
  3b644c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b6450:	e59d0010 	ldr	r0, [sp, #16]
  3b6454:	e2851024 	add	r1, r5, #36	; 0x24
  3b6458:	ebfffac2 	bl	3b4f68 <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE>
  3b645c:	e2503000 	subs	r3, r0, #0	; 0x0
  3b6460:	0affff7c 	beq	3b6258 <_Z17ChoosePerfProfilei+0x288>
  3b6464:	eaffff7a 	b	3b6254 <_Z17ChoosePerfProfilei+0x284>
  3b6468:	e59d0018 	ldr	r0, [sp, #24]
  3b646c:	e285100c 	add	r1, r5, #12	; 0xc
  3b6470:	ebfffabc 	bl	3b4f68 <_Z7isExistRSbIcSt11char_traitsIcE13GameAllocatorIcEERSt6vectorIS3_S1_IS3_EE>
  3b6474:	e250a000 	subs	sl, r0, #0	; 0x0
  3b6478:	1affff5e 	bne	3b61f8 <_Z17ChoosePerfProfilei+0x228>
  3b647c:	e1a00005 	mov	r0, r5
  3b6480:	ebfffa96 	bl	3b4ee0 <_Z16has_Memory_RangeRN7Structs11PerfProfileE>
  3b6484:	e3500000 	cmp	r0, #0	; 0x0
  3b6488:	0affff5f 	beq	3b620c <_Z17ChoosePerfProfilei+0x23c>
  3b648c:	e59d0020 	ldr	r0, [sp, #32]
  3b6490:	e2851018 	add	r1, r5, #24	; 0x18
  3b6494:	ebfffad0 	bl	3b4fdc <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE>
  3b6498:	e3500000 	cmp	r0, #0	; 0x0
  3b649c:	058d0000 	streq	r0, [sp]
  3b64a0:	1affff59 	bne	3b620c <_Z17ChoosePerfProfilei+0x23c>
  3b64a4:	e1a00005 	mov	r0, r5
  3b64a8:	ebfffa94 	bl	3b4f00 <_Z21has_ScreenWidth_RangeRN7Structs11PerfProfileE>
  3b64ac:	e3500000 	cmp	r0, #0	; 0x0
  3b64b0:	0affff5b 	beq	3b6224 <_Z17ChoosePerfProfilei+0x254>
  3b64b4:	e59d000c 	ldr	r0, [sp, #12]
  3b64b8:	e2851040 	add	r1, r5, #64	; 0x40
  3b64bc:	ebfffac6 	bl	3b4fdc <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE>
  3b64c0:	e3500000 	cmp	r0, #0	; 0x0
  3b64c4:	058d0004 	streq	r0, [sp, #4]
  3b64c8:	1affff55 	bne	3b6224 <_Z17ChoosePerfProfilei+0x254>
  3b64cc:	e1a00005 	mov	r0, r5
  3b64d0:	ebfffa92 	bl	3b4f20 <_Z22has_ScreenHeight_RangeRN7Structs11PerfProfileE>
  3b64d4:	e3500000 	cmp	r0, #0	; 0x0
  3b64d8:	0affff57 	beq	3b623c <_Z17ChoosePerfProfilei+0x26c>
  3b64dc:	e59d0014 	ldr	r0, [sp, #20]
  3b64e0:	e2851034 	add	r1, r5, #52	; 0x34
  3b64e4:	ebfffabc 	bl	3b4fdc <_Z9isInRangeiRSt6vectorIi13GameAllocatorIiEE>
  3b64e8:	e3500000 	cmp	r0, #0	; 0x0
  3b64ec:	058d0008 	streq	r0, [sp, #8]
  3b64f0:	0affff53 	beq	3b6244 <_Z17ChoosePerfProfilei+0x274>
  3b64f4:	eaffff50 	b	3b623c <_Z17ChoosePerfProfilei+0x26c>
  3b64f8:	e59f6454 	ldr	r6, [pc, #1108]	; 3b6954 <_Z17ChoosePerfProfilei+0x984>
  3b64fc:	e1a01005 	mov	r1, r5
  3b6500:	e7943006 	ldr	r3, [r4, r6]
  3b6504:	e5930000 	ldr	r0, [r3]
  3b6508:	ebfffb5b 	bl	3b527c <_ZN7Structs11PerfProfileaSERKS0_>
  3b650c:	e794300b 	ldr	r3, [r4, fp]
  3b6510:	e5935000 	ldr	r5, [r3]
  3b6514:	e59d8038 	ldr	r8, [sp, #56]
  3b6518:	e3a06000 	mov	r6, #0	; 0x0
  3b651c:	e1a07006 	mov	r7, r6
  3b6520:	e518b00c 	ldr	fp, [r8, #-12]
  3b6524:	e58d4000 	str	r4, [sp]
  3b6528:	ea000001 	b	3b6534 <_Z17ChoosePerfProfilei+0x564>
  3b652c:	e1570009 	cmp	r7, r9
  3b6530:	0affff5e 	beq	3b62b0 <_Z17ChoosePerfProfilei+0x2e0>
  3b6534:	e085a006 	add	sl, r5, r6
  3b6538:	e1a01008 	mov	r1, r8
  3b653c:	e2877001 	add	r7, r7, #1	; 0x1
  3b6540:	e2866f49 	add	r6, r6, #292	; 0x124
  3b6544:	e59a3030 	ldr	r3, [sl, #48]
  3b6548:	e1a00003 	mov	r0, r3
  3b654c:	e513400c 	ldr	r4, [r3, #-12]
  3b6550:	e15b0004 	cmp	fp, r4
  3b6554:	31a0200b 	movcc	r2, fp
  3b6558:	21a02004 	movcs	r2, r4
  3b655c:	ebfee9ec 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3b6560:	e3500000 	cmp	r0, #0	; 0x0
  3b6564:	1afffff0 	bne	3b652c <_Z17ChoosePerfProfilei+0x55c>
  3b6568:	e154000b 	cmp	r4, fp
  3b656c:	1affffee 	bne	3b652c <_Z17ChoosePerfProfilei+0x55c>
  3b6570:	e59d4000 	ldr	r4, [sp]
  3b6574:	e59f63d8 	ldr	r6, [pc, #984]	; 3b6954 <_Z17ChoosePerfProfilei+0x984>
  3b6578:	e7943006 	ldr	r3, [r4, r6]
  3b657c:	e583a000 	str	sl, [r3]
  3b6580:	eaffff4b 	b	3b62b4 <_Z17ChoosePerfProfilei+0x2e4>
  3b6584:	e59d4000 	ldr	r4, [sp]
  3b6588:	e3e07000 	mvn	r7, #0	; 0x0
  3b658c:	eaffff10 	b	3b61d4 <_Z17ChoosePerfProfilei+0x204>
  3b6590:	e59f13d0 	ldr	r1, [pc, #976]	; 3b6968 <_Z17ChoosePerfProfilei+0x998>
  3b6594:	e59d0018 	ldr	r0, [sp, #24]
  3b6598:	e08f1001 	add	r1, pc, r1
  3b659c:	eb019529 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b65a0:	e3700001 	cmn	r0, #1	; 0x1
  3b65a4:	0a000011 	beq	3b65f0 <_Z17ChoosePerfProfilei+0x620>
  3b65a8:	e59f13bc 	ldr	r1, [pc, #956]	; 3b696c <_Z17ChoosePerfProfilei+0x99c>
  3b65ac:	e59d0018 	ldr	r0, [sp, #24]
  3b65b0:	e08f1001 	add	r1, pc, r1
  3b65b4:	eb019523 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b65b8:	e3700001 	cmn	r0, #1	; 0x1
  3b65bc:	0a00000b 	beq	3b65f0 <_Z17ChoosePerfProfilei+0x620>
  3b65c0:	e59f13a8 	ldr	r1, [pc, #936]	; 3b6970 <_Z17ChoosePerfProfilei+0x9a0>
  3b65c4:	e59d0024 	ldr	r0, [sp, #36]
  3b65c8:	e08f1001 	add	r1, pc, r1
  3b65cc:	ebfee919 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b65d0:	e59d2014 	ldr	r2, [sp, #20]
  3b65d4:	e3003438 	movw	r3, #1080	; 0x438
  3b65d8:	e3500000 	cmp	r0, #0	; 0x0
  3b65dc:	01520003 	cmpeq	r2, r3
  3b65e0:	1a000002 	bne	3b65f0 <_Z17ChoosePerfProfilei+0x620>
  3b65e4:	e59d300c 	ldr	r3, [sp, #12]
  3b65e8:	e3530d1e 	cmp	r3, #1920	; 0x780
  3b65ec:	0affff36 	beq	3b62cc <_Z17ChoosePerfProfilei+0x2fc>
  3b65f0:	e59f137c 	ldr	r1, [pc, #892]	; 3b6974 <_Z17ChoosePerfProfilei+0x9a4>
  3b65f4:	e59d0010 	ldr	r0, [sp, #16]
  3b65f8:	e08f1001 	add	r1, pc, r1
  3b65fc:	eb0106a8 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b6600:	e3500000 	cmp	r0, #0	; 0x0
  3b6604:	1a00008a 	bne	3b6834 <_Z17ChoosePerfProfilei+0x864>
  3b6608:	e59f6344 	ldr	r6, [pc, #836]	; 3b6954 <_Z17ChoosePerfProfilei+0x984>
  3b660c:	e3a00001 	mov	r0, #1	; 0x1
  3b6610:	e59f2360 	ldr	r2, [pc, #864]	; 3b6978 <_Z17ChoosePerfProfilei+0x9a8>
  3b6614:	e306adb7 	movw	sl, #28087	; 0x6db7
  3b6618:	e34ba6db 	movt	sl, #46811	; 0xb6db
  3b661c:	e7943006 	ldr	r3, [r4, r6]
  3b6620:	e7941002 	ldr	r1, [r4, r2]
  3b6624:	e5932000 	ldr	r2, [r3]
  3b6628:	e5c10000 	strb	r0, [r1]
  3b662c:	e3031a98 	movw	r1, #15000	; 0x3a98
  3b6630:	e582105c 	str	r1, [r2, #92]
  3b6634:	e5935000 	ldr	r5, [r3]
  3b6638:	e595107c 	ldr	r1, [r5, #124]
  3b663c:	e595e078 	ldr	lr, [r5, #120]
  3b6640:	e06e1001 	rsb	r1, lr, r1
  3b6644:	e1a03141 	asr	r3, r1, #2
  3b6648:	e003039a 	mul	r3, sl, r3
  3b664c:	e3530000 	cmp	r3, #0	; 0x0
  3b6650:	0affff55 	beq	3b63ac <_Z17ChoosePerfProfilei+0x3dc>
  3b6654:	eeb37a04 	fconsts	s14, #52
  3b6658:	e3a03000 	mov	r3, #0	; 0x0
  3b665c:	e1a08003 	mov	r8, r3
  3b6660:	e1a07283 	lsl	r7, r3, #5
  3b6664:	e0477103 	sub	r7, r7, r3, lsl #2
  3b6668:	e08e3007 	add	r3, lr, r7
  3b666c:	e5932010 	ldr	r2, [r3, #16]
  3b6670:	e593c014 	ldr	ip, [r3, #20]
  3b6674:	e062300c 	rsb	r3, r2, ip
  3b6678:	e1b03123 	lsrs	r3, r3, #2
  3b667c:	13a01000 	movne	r1, #0	; 0x0
  3b6680:	11a03001 	movne	r3, r1
  3b6684:	0a000014 	beq	3b66dc <_Z17ChoosePerfProfilei+0x70c>
  3b6688:	e0820101 	add	r0, r2, r1, lsl #2
  3b668c:	edd07a00 	flds	s15, [r0]
  3b6690:	eef57a40 	fcmpzs	s15
  3b6694:	e2833001 	add	r3, r3, #1	; 0x1
  3b6698:	eef1fa10 	fmstat
  3b669c:	0a000008 	beq	3b66c4 <_Z17ChoosePerfProfilei+0x6f4>
  3b66a0:	ee777a87 	fadds	s15, s15, s14
  3b66a4:	e7940006 	ldr	r0, [r4, r6]
  3b66a8:	ee17ca90 	fmrs	ip, s15
  3b66ac:	e782c101 	str	ip, [r2, r1, lsl #2]
  3b66b0:	e5905000 	ldr	r5, [r0]
  3b66b4:	e595e078 	ldr	lr, [r5, #120]
  3b66b8:	e08e1007 	add	r1, lr, r7
  3b66bc:	e5912010 	ldr	r2, [r1, #16]
  3b66c0:	e591c014 	ldr	ip, [r1, #20]
  3b66c4:	e062000c 	rsb	r0, r2, ip
  3b66c8:	e1a01003 	mov	r1, r3
  3b66cc:	e1530140 	cmp	r3, r0, asr #2
  3b66d0:	3affffec 	bcc	3b6688 <_Z17ChoosePerfProfilei+0x6b8>
  3b66d4:	e595107c 	ldr	r1, [r5, #124]
  3b66d8:	e06e1001 	rsb	r1, lr, r1
  3b66dc:	e1a02141 	asr	r2, r1, #2
  3b66e0:	e2888001 	add	r8, r8, #1	; 0x1
  3b66e4:	e1a03008 	mov	r3, r8
  3b66e8:	e002029a 	mul	r2, sl, r2
  3b66ec:	e1580002 	cmp	r8, r2
  3b66f0:	3affffda 	bcc	3b6660 <_Z17ChoosePerfProfilei+0x690>
  3b66f4:	eaffff2c 	b	3b63ac <_Z17ChoosePerfProfilei+0x3dc>
  3b66f8:	e59f127c 	ldr	r1, [pc, #636]	; 3b697c <_Z17ChoosePerfProfilei+0x9ac>
  3b66fc:	e59d0010 	ldr	r0, [sp, #16]
  3b6700:	e08f1001 	add	r1, pc, r1
  3b6704:	eb010666 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3b6708:	e3500000 	cmp	r0, #0	; 0x0
  3b670c:	0afffe6f 	beq	3b60d0 <_Z17ChoosePerfProfilei+0x100>
  3b6710:	e59f1268 	ldr	r1, [pc, #616]	; 3b6980 <_Z17ChoosePerfProfilei+0x9b0>
  3b6714:	e59d0018 	ldr	r0, [sp, #24]
  3b6718:	e08f1001 	add	r1, pc, r1
  3b671c:	eb0194c9 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b6720:	e3700001 	cmn	r0, #1	; 0x1
  3b6724:	0a000011 	beq	3b6770 <_Z17ChoosePerfProfilei+0x7a0>
  3b6728:	e59f1254 	ldr	r1, [pc, #596]	; 3b6984 <_Z17ChoosePerfProfilei+0x9b4>
  3b672c:	e59d0018 	ldr	r0, [sp, #24]
  3b6730:	e08f1001 	add	r1, pc, r1
  3b6734:	eb0194c3 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b6738:	e3700001 	cmn	r0, #1	; 0x1
  3b673c:	0a00000b 	beq	3b6770 <_Z17ChoosePerfProfilei+0x7a0>
  3b6740:	e59f1240 	ldr	r1, [pc, #576]	; 3b6988 <_Z17ChoosePerfProfilei+0x9b8>
  3b6744:	e59d0024 	ldr	r0, [sp, #36]
  3b6748:	e08f1001 	add	r1, pc, r1
  3b674c:	ebfee8b9 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b6750:	e59d1014 	ldr	r1, [sp, #20]
  3b6754:	e3003438 	movw	r3, #1080	; 0x438
  3b6758:	e3500000 	cmp	r0, #0	; 0x0
  3b675c:	01510003 	cmpeq	r1, r3
  3b6760:	1a000002 	bne	3b6770 <_Z17ChoosePerfProfilei+0x7a0>
  3b6764:	e59d200c 	ldr	r2, [sp, #12]
  3b6768:	e3520d1e 	cmp	r2, #1920	; 0x780
  3b676c:	0afffe57 	beq	3b60d0 <_Z17ChoosePerfProfilei+0x100>
  3b6770:	e59f1214 	ldr	r1, [pc, #532]	; 3b698c <_Z17ChoosePerfProfilei+0x9bc>
  3b6774:	e59d0018 	ldr	r0, [sp, #24]
  3b6778:	e08f1001 	add	r1, pc, r1
  3b677c:	eb0194b1 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b6780:	e3700001 	cmn	r0, #1	; 0x1
  3b6784:	0afffe59 	beq	3b60f0 <_Z17ChoosePerfProfilei+0x120>
  3b6788:	e59f1200 	ldr	r1, [pc, #512]	; 3b6990 <_Z17ChoosePerfProfilei+0x9c0>
  3b678c:	e59d0018 	ldr	r0, [sp, #24]
  3b6790:	e08f1001 	add	r1, pc, r1
  3b6794:	eb0194ab 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b6798:	e3700001 	cmn	r0, #1	; 0x1
  3b679c:	0afffe53 	beq	3b60f0 <_Z17ChoosePerfProfilei+0x120>
  3b67a0:	e59f11ec 	ldr	r1, [pc, #492]	; 3b6994 <_Z17ChoosePerfProfilei+0x9c4>
  3b67a4:	e59d0024 	ldr	r0, [sp, #36]
  3b67a8:	e08f1001 	add	r1, pc, r1
  3b67ac:	ebfee8a1 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b67b0:	e59dc014 	ldr	ip, [sp, #20]
  3b67b4:	e3003438 	movw	r3, #1080	; 0x438
  3b67b8:	e3500000 	cmp	r0, #0	; 0x0
  3b67bc:	015c0003 	cmpeq	ip, r3
  3b67c0:	1afffe4a 	bne	3b60f0 <_Z17ChoosePerfProfilei+0x120>
  3b67c4:	e59d000c 	ldr	r0, [sp, #12]
  3b67c8:	e3500d1e 	cmp	r0, #1920	; 0x780
  3b67cc:	1afffe47 	bne	3b60f0 <_Z17ChoosePerfProfilei+0x120>
  3b67d0:	eafffe3e 	b	3b60d0 <_Z17ChoosePerfProfilei+0x100>
  3b67d4:	e59f11bc 	ldr	r1, [pc, #444]	; 3b6998 <_Z17ChoosePerfProfilei+0x9c8>
  3b67d8:	e59d0010 	ldr	r0, [sp, #16]
  3b67dc:	e08f1001 	add	r1, pc, r1
  3b67e0:	eb00fe24 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  3b67e4:	eafffe31 	b	3b60b0 <_Z17ChoosePerfProfilei+0xe0>
  3b67e8:	eb0641e3 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3b67ec:	e59f11a8 	ldr	r1, [pc, #424]	; 3b699c <_Z17ChoosePerfProfilei+0x9cc>
  3b67f0:	e08f1001 	add	r1, pc, r1
  3b67f4:	ebfeeac0 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3b67f8:	e3500000 	cmp	r0, #0	; 0x0
  3b67fc:	1afffefc 	bne	3b63f4 <_Z17ChoosePerfProfilei+0x424>
  3b6800:	eb0641dd 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3b6804:	e59f1194 	ldr	r1, [pc, #404]	; 3b69a0 <_Z17ChoosePerfProfilei+0x9d0>
  3b6808:	e08f1001 	add	r1, pc, r1
  3b680c:	ebfeeaba 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3b6810:	e3500000 	cmp	r0, #0	; 0x0
  3b6814:	1afffef6 	bne	3b63f4 <_Z17ChoosePerfProfilei+0x424>
  3b6818:	eb0641d7 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3b681c:	e59f1180 	ldr	r1, [pc, #384]	; 3b69a4 <_Z17ChoosePerfProfilei+0x9d4>
  3b6820:	e08f1001 	add	r1, pc, r1
  3b6824:	ebfeeab4 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3b6828:	e3500000 	cmp	r0, #0	; 0x0
  3b682c:	1afffef0 	bne	3b63f4 <_Z17ChoosePerfProfilei+0x424>
  3b6830:	eafffef4 	b	3b6408 <_Z17ChoosePerfProfilei+0x438>
  3b6834:	e59f116c 	ldr	r1, [pc, #364]	; 3b69a8 <_Z17ChoosePerfProfilei+0x9d8>
  3b6838:	e59d0018 	ldr	r0, [sp, #24]
  3b683c:	e08f1001 	add	r1, pc, r1
  3b6840:	eb019480 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b6844:	e3700001 	cmn	r0, #1	; 0x1
  3b6848:	0afffed7 	beq	3b63ac <_Z17ChoosePerfProfilei+0x3dc>
  3b684c:	e59f1158 	ldr	r1, [pc, #344]	; 3b69ac <_Z17ChoosePerfProfilei+0x9dc>
  3b6850:	e59d0018 	ldr	r0, [sp, #24]
  3b6854:	e08f1001 	add	r1, pc, r1
  3b6858:	eb01947a 	bl	41ba48 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x3230>
  3b685c:	e3700001 	cmn	r0, #1	; 0x1
  3b6860:	0afffed1 	beq	3b63ac <_Z17ChoosePerfProfilei+0x3dc>
  3b6864:	e59f1144 	ldr	r1, [pc, #324]	; 3b69b0 <_Z17ChoosePerfProfilei+0x9e0>
  3b6868:	e59d0024 	ldr	r0, [sp, #36]
  3b686c:	e08f1001 	add	r1, pc, r1
  3b6870:	ebfee870 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3b6874:	e59d1014 	ldr	r1, [sp, #20]
  3b6878:	e3003438 	movw	r3, #1080	; 0x438
  3b687c:	e3500000 	cmp	r0, #0	; 0x0
  3b6880:	01510003 	cmpeq	r1, r3
  3b6884:	1afffec8 	bne	3b63ac <_Z17ChoosePerfProfilei+0x3dc>
  3b6888:	e59d200c 	ldr	r2, [sp, #12]
  3b688c:	e3520d1e 	cmp	r2, #1920	; 0x780
  3b6890:	1afffec5 	bne	3b63ac <_Z17ChoosePerfProfilei+0x3dc>
  3b6894:	eaffff5b 	b	3b6608 <_Z17ChoosePerfProfilei+0x638>
  3b6898:	e2840008 	add	r0, r4, #8	; 0x8
  3b689c:	e3e01000 	mvn	r1, #0	; 0x0
  3b68a0:	eb23358e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b68a4:	e3500000 	cmp	r0, #0	; 0x0
  3b68a8:	cafffee6 	bgt	3b6448 <_Z17ChoosePerfProfilei+0x478>
  3b68ac:	e1a00004 	mov	r0, r4
  3b68b0:	e3a01000 	mov	r1, #0	; 0x0
  3b68b4:	ebff56b1 	bl	38c380 <_Z10CustomFreePvi>
  3b68b8:	eafffee2 	b	3b6448 <_Z17ChoosePerfProfilei+0x478>
  3b68bc:	e2840008 	add	r0, r4, #8	; 0x8
  3b68c0:	e3e01000 	mvn	r1, #0	; 0x0
  3b68c4:	eb233585 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b68c8:	e3500000 	cmp	r0, #0	; 0x0
  3b68cc:	cafffed8 	bgt	3b6434 <_Z17ChoosePerfProfilei+0x464>
  3b68d0:	e1a00004 	mov	r0, r4
  3b68d4:	e3a01000 	mov	r1, #0	; 0x0
  3b68d8:	ebff56a8 	bl	38c380 <_Z10CustomFreePvi>
  3b68dc:	eafffed4 	b	3b6434 <_Z17ChoosePerfProfilei+0x464>
  3b68e0:	e2840008 	add	r0, r4, #8	; 0x8
  3b68e4:	e3e01000 	mvn	r1, #0	; 0x0
  3b68e8:	eb23357c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b68ec:	e3500000 	cmp	r0, #0	; 0x0
  3b68f0:	cafffeca 	bgt	3b6420 <_Z17ChoosePerfProfilei+0x450>
  3b68f4:	e1a00004 	mov	r0, r4
  3b68f8:	e3a01000 	mov	r1, #0	; 0x0
  3b68fc:	ebff569f 	bl	38c380 <_Z10CustomFreePvi>
  3b6900:	eafffec6 	b	3b6420 <_Z17ChoosePerfProfilei+0x450>
  3b6904:	e2860008 	add	r0, r6, #8	; 0x8
  3b6908:	e3e01000 	mvn	r1, #0	; 0x0
  3b690c:	eb233573 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b6910:	e3500000 	cmp	r0, #0	; 0x0
  3b6914:	cafffe06 	bgt	3b6134 <_Z17ChoosePerfProfilei+0x164>
  3b6918:	e1a00006 	mov	r0, r6
  3b691c:	e3a01000 	mov	r1, #0	; 0x0
  3b6920:	ebff5696 	bl	38c380 <_Z10CustomFreePvi>
  3b6924:	eafffe02 	b	3b6134 <_Z17ChoosePerfProfilei+0x164>
  3b6928:	00acf4c0 	.word	0x00acf4c0
  3b692c:	009be4ec 	.word	0x009be4ec
  3b6930:	00001164 	.word	0x00001164
  3b6934:	00001bb0 	.word	0x00001bb0
  3b6938:	009770b0 	.word	0x009770b0
  3b693c:	009770a4 	.word	0x009770a4
  3b6940:	0000296c 	.word	0x0000296c
  3b6944:	009770a8 	.word	0x009770a8
  3b6948:	000041b8 	.word	0x000041b8
  3b694c:	0000429c 	.word	0x0000429c
  3b6950:	00977024 	.word	0x00977024
  3b6954:	000019f8 	.word	0x000019f8
  3b6958:	00976ea0 	.word	0x00976ea0
  3b695c:	000017c8 	.word	0x000017c8
  3b6960:	00976dd8 	.word	0x00976dd8
  3b6964:	00974054 	.word	0x00974054
  3b6968:	00976be4 	.word	0x00976be4
  3b696c:	00976bd4 	.word	0x00976bd4
  3b6970:	00973f18 	.word	0x00973f18
  3b6974:	00976b70 	.word	0x00976b70
  3b6978:	000043c8 	.word	0x000043c8
  3b697c:	00976a68 	.word	0x00976a68
  3b6980:	00976a5c 	.word	0x00976a5c
  3b6984:	00982010 	.word	0x00982010
  3b6988:	00973d98 	.word	0x00973d98
  3b698c:	00976a04 	.word	0x00976a04
  3b6990:	009769f4 	.word	0x009769f4
  3b6994:	00973d38 	.word	0x00973d38
  3b6998:	00976974 	.word	0x00976974
  3b699c:	009769bc 	.word	0x009769bc
  3b69a0:	009769b4 	.word	0x009769b4
  3b69a4:	00973c0c 	.word	0x00973c0c
  3b69a8:	00976938 	.word	0x00976938
  3b69ac:	00981eec 	.word	0x00981eec
  3b69b0:	00973c74 	.word	0x00973c74
