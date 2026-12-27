/* _ZN12GlobalTweaks10onSetValueERKSs
 * GlobalTweaks::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6127
 * Address: 0x003a0ff4  Size: 0x3ac
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6127
 * Status: analysis listing
 */

003a0ff4 <_ZN12GlobalTweaks10onSetValueERKSs>:
  3a0ff4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a0ff8:	e1a07001 	mov	r7, r1
  3a0ffc:	e1a04000 	mov	r4, r0
  3a1000:	e1a00001 	mov	r0, r1
  3a1004:	e59f1350 	ldr	r1, [pc, #848]	; 3a135c <_ZN12GlobalTweaks10onSetValueERKSs+0x368>
  3a1008:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3a100c:	e59f634c 	ldr	r6, [pc, #844]	; 3a1360 <_ZN12GlobalTweaks10onSetValueERKSs+0x36c>
  3a1010:	e08f1001 	add	r1, pc, r1
  3a1014:	eb23359b 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a1018:	e08f6006 	add	r6, pc, r6
  3a101c:	e3500000 	cmp	r0, #0	; 0x0
  3a1020:	0a00002b 	beq	3a10d4 <_ZN12GlobalTweaks10onSetValueERKSs+0xe0>
  3a1024:	e59f1338 	ldr	r1, [pc, #824]	; 3a1364 <_ZN12GlobalTweaks10onSetValueERKSs+0x370>
  3a1028:	e1a00007 	mov	r0, r7
  3a102c:	e08f1001 	add	r1, pc, r1
  3a1030:	eb233594 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a1034:	e3500000 	cmp	r0, #0	; 0x0
  3a1038:	1a000014 	bne	3a1090 <_ZN12GlobalTweaks10onSetValueERKSs+0x9c>
  3a103c:	e28d501c 	add	r5, sp, #28	; 0x1c
  3a1040:	ebffbef6 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3a1044:	e5941060 	ldr	r1, [r4, #96]
  3a1048:	e28d2024 	add	r2, sp, #36	; 0x24
  3a104c:	e1a00005 	mov	r0, r5
  3a1050:	eb014ffc 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a1054:	e1a00005 	mov	r0, r5
  3a1058:	eb06d55c 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a105c:	e28d1020 	add	r1, sp, #32	; 0x20
  3a1060:	e1a04000 	mov	r4, r0
  3a1064:	e59d001c 	ldr	r0, [sp, #28]
  3a1068:	e240000c 	sub	r0, r0, #12	; 0xc
  3a106c:	eb018ffb 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3a1070:	e3540000 	cmp	r4, #0	; 0x0
  3a1074:	0a000003 	beq	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a1078:	e1a00004 	mov	r0, r4
  3a107c:	e5943000 	ldr	r3, [r4]
  3a1080:	e1a0e00f 	mov	lr, pc
  3a1084:	e593f0fc 	ldr	pc, [r3, #252]
  3a1088:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3a108c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a1090:	e59f32d0 	ldr	r3, [pc, #720]	; 3a1368 <_ZN12GlobalTweaks10onSetValueERKSs+0x374>
  3a1094:	e1a00007 	mov	r0, r7
  3a1098:	e7961003 	ldr	r1, [r6, r3]
  3a109c:	eb015350 	bl	3f5de4 <_ZSteqIcEN9__gnu_cxx11__enable_ifIXsrSt9__is_charIT_E7__valueEbE6__typeERKSbIS3_St11char_traitsIS3_ESaIS3_EESC_>
  3a10a0:	e3500000 	cmp	r0, #0	; 0x0
  3a10a4:	1a00000d 	bne	3a10e0 <_ZN12GlobalTweaks10onSetValueERKSs+0xec>
  3a10a8:	e59f12bc 	ldr	r1, [pc, #700]	; 3a136c <_ZN12GlobalTweaks10onSetValueERKSs+0x378>
  3a10ac:	e1a00007 	mov	r0, r7
  3a10b0:	e08f1001 	add	r1, pc, r1
  3a10b4:	eb233573 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a10b8:	e3500000 	cmp	r0, #0	; 0x0
  3a10bc:	1a00000a 	bne	3a10ec <_ZN12GlobalTweaks10onSetValueERKSs+0xf8>
  3a10c0:	e59f32a8 	ldr	r3, [pc, #680]	; 3a1370 <_ZN12GlobalTweaks10onSetValueERKSs+0x37c>
  3a10c4:	e3a02001 	mov	r2, #1	; 0x1
  3a10c8:	e7963003 	ldr	r3, [r6, r3]
  3a10cc:	e5c32000 	strb	r2, [r3]
  3a10d0:	eaffffec 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a10d4:	ebffbcfe 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3a10d8:	eb03a445 	bl	48a1f4 <_ZNK15FactionsManager5debugEv>
  3a10dc:	eaffffe9 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a10e0:	e3a00001 	mov	r0, #1	; 0x1
  3a10e4:	eb035118 	bl	47554c <_Z9CheckVramb>
  3a10e8:	eaffffe6 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a10ec:	e59f3280 	ldr	r3, [pc, #640]	; 3a1374 <_ZN12GlobalTweaks10onSetValueERKSs+0x380>
  3a10f0:	e1a00007 	mov	r0, r7
  3a10f4:	e7961003 	ldr	r1, [r6, r3]
  3a10f8:	eb015339 	bl	3f5de4 <_ZSteqIcEN9__gnu_cxx11__enable_ifIXsrSt9__is_charIT_E7__valueEbE6__typeERKSbIS3_St11char_traitsIS3_ESaIS3_EESC_>
  3a10fc:	e3500000 	cmp	r0, #0	; 0x0
  3a1100:	1a000019 	bne	3a116c <_ZN12GlobalTweaks10onSetValueERKSs+0x178>
  3a1104:	e59f326c 	ldr	r3, [pc, #620]	; 3a1378 <_ZN12GlobalTweaks10onSetValueERKSs+0x384>
  3a1108:	e1a00007 	mov	r0, r7
  3a110c:	e7961003 	ldr	r1, [r6, r3]
  3a1110:	eb015333 	bl	3f5de4 <_ZSteqIcEN9__gnu_cxx11__enable_ifIXsrSt9__is_charIT_E7__valueEbE6__typeERKSbIS3_St11char_traitsIS3_ESaIS3_EESC_>
  3a1114:	e2505000 	subs	r5, r0, #0	; 0x0
  3a1118:	0a00001a 	beq	3a1188 <_ZN12GlobalTweaks10onSetValueERKSs+0x194>
  3a111c:	e59f3258 	ldr	r3, [pc, #600]	; 3a137c <_ZN12GlobalTweaks10onSetValueERKSs+0x388>
  3a1120:	e7963003 	ldr	r3, [r6, r3]
  3a1124:	e5d34000 	ldrb	r4, [r3]
  3a1128:	e3540000 	cmp	r4, #0	; 0x0
  3a112c:	1a000008 	bne	3a1154 <_ZN12GlobalTweaks10onSetValueERKSs+0x160>
  3a1130:	ebff5081 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3a1134:	ebff5085 	bl	375350 <_ZN3glf3App11GetEventMgrEv>
  3a1138:	e28d1010 	add	r1, sp, #16	; 0x10
  3a113c:	e3a03065 	mov	r3, #101	; 0x65
  3a1140:	e1cd41b2 	strh	r4, [sp, #18]
  3a1144:	e1cd31b0 	strh	r3, [sp, #16]
  3a1148:	e3a03002 	mov	r3, #2	; 0x2
  3a114c:	e58d3014 	str	r3, [sp, #20]
  3a1150:	eb1580b8 	bl	901438 <_ZN3glf12EventManager9SendEventERKNS_9CoreEventE>
  3a1154:	e59f3224 	ldr	r3, [pc, #548]	; 3a1380 <_ZN12GlobalTweaks10onSetValueERKSs+0x38c>
  3a1158:	e7963003 	ldr	r3, [r6, r3]
  3a115c:	e5930000 	ldr	r0, [r3]
  3a1160:	ebff507c 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  3a1164:	eb159a6c 	bl	907b1c <_ZN3glf12InputManager11UpdateFrameEv>
  3a1168:	eaffffc6 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a116c:	e59f320c 	ldr	r3, [pc, #524]	; 3a1380 <_ZN12GlobalTweaks10onSetValueERKSs+0x38c>
  3a1170:	e7964003 	ldr	r4, [r6, r3]
  3a1174:	e5940000 	ldr	r0, [r4]
  3a1178:	ebffe73d 	bl	39ae74 <_ZN11Application11suspendGameEv>
  3a117c:	e5940000 	ldr	r0, [r4]
  3a1180:	ebffeb1c 	bl	39bdf8 <_ZN11Application10resumeGameEv>
  3a1184:	eaffffbf 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a1188:	e59f31f4 	ldr	r3, [pc, #500]	; 3a1384 <_ZN12GlobalTweaks10onSetValueERKSs+0x390>
  3a118c:	e1a00007 	mov	r0, r7
  3a1190:	e7961003 	ldr	r1, [r6, r3]
  3a1194:	eb015312 	bl	3f5de4 <_ZSteqIcEN9__gnu_cxx11__enable_ifIXsrSt9__is_charIT_E7__valueEbE6__typeERKSbIS3_St11char_traitsIS3_ESaIS3_EESC_>
  3a1198:	e3500000 	cmp	r0, #0	; 0x0
  3a119c:	0a00000e 	beq	3a11dc <_ZN12GlobalTweaks10onSetValueERKSs+0x1e8>
  3a11a0:	e59f31d4 	ldr	r3, [pc, #468]	; 3a137c <_ZN12GlobalTweaks10onSetValueERKSs+0x388>
  3a11a4:	e7963003 	ldr	r3, [r6, r3]
  3a11a8:	e5d33000 	ldrb	r3, [r3]
  3a11ac:	e3530000 	cmp	r3, #0	; 0x0
  3a11b0:	0affffb4 	beq	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a11b4:	ebff5060 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3a11b8:	ebff5064 	bl	375350 <_ZN3glf3App11GetEventMgrEv>
  3a11bc:	e28d1008 	add	r1, sp, #8	; 0x8
  3a11c0:	e3a03065 	mov	r3, #101	; 0x65
  3a11c4:	e1cd50ba 	strh	r5, [sp, #10]
  3a11c8:	e1cd30b8 	strh	r3, [sp, #8]
  3a11cc:	e3a03001 	mov	r3, #1	; 0x1
  3a11d0:	e58d300c 	str	r3, [sp, #12]
  3a11d4:	eb158097 	bl	901438 <_ZN3glf12EventManager9SendEventERKNS_9CoreEventE>
  3a11d8:	eaffffaa 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a11dc:	e59f11a4 	ldr	r1, [pc, #420]	; 3a1388 <_ZN12GlobalTweaks10onSetValueERKSs+0x394>
  3a11e0:	e1a00007 	mov	r0, r7
  3a11e4:	e08f1001 	add	r1, pc, r1
  3a11e8:	eb233526 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a11ec:	e3500000 	cmp	r0, #0	; 0x0
  3a11f0:	0a000038 	beq	3a12d8 <_ZN12GlobalTweaks10onSetValueERKSs+0x2e4>
  3a11f4:	e59f1190 	ldr	r1, [pc, #400]	; 3a138c <_ZN12GlobalTweaks10onSetValueERKSs+0x398>
  3a11f8:	e1a00007 	mov	r0, r7
  3a11fc:	e08f1001 	add	r1, pc, r1
  3a1200:	eb233520 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a1204:	e2505000 	subs	r5, r0, #0	; 0x0
  3a1208:	0a00003d 	beq	3a1304 <_ZN12GlobalTweaks10onSetValueERKSs+0x310>
  3a120c:	e59f117c 	ldr	r1, [pc, #380]	; 3a1390 <_ZN12GlobalTweaks10onSetValueERKSs+0x39c>
  3a1210:	e1a00007 	mov	r0, r7
  3a1214:	e08f1001 	add	r1, pc, r1
  3a1218:	eb23351a 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a121c:	e3500000 	cmp	r0, #0	; 0x0
  3a1220:	0a000042 	beq	3a1330 <_ZN12GlobalTweaks10onSetValueERKSs+0x33c>
  3a1224:	e59f1168 	ldr	r1, [pc, #360]	; 3a1394 <_ZN12GlobalTweaks10onSetValueERKSs+0x3a0>
  3a1228:	e1a00007 	mov	r0, r7
  3a122c:	e08f1001 	add	r1, pc, r1
  3a1230:	eb233514 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a1234:	e2504000 	subs	r4, r0, #0	; 0x0
  3a1238:	1affff92 	bne	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a123c:	ebffc0e5 	bl	3915d8 <_Z17GetTextureManagerv>
  3a1240:	e1d082b6 	ldrh	r8, [r0, #38]
  3a1244:	e3580000 	cmp	r8, #0	; 0x0
  3a1248:	0affff8e 	beq	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a124c:	e59f9144 	ldr	r9, [pc, #324]	; 3a1398 <_ZN12GlobalTweaks10onSetValueERKSs+0x3a4>
  3a1250:	e28d7018 	add	r7, sp, #24	; 0x18
  3a1254:	e59fa140 	ldr	sl, [pc, #320]	; 3a139c <_ZN12GlobalTweaks10onSetValueERKSs+0x3a8>
  3a1258:	ebffc0de 	bl	3915d8 <_Z17GetTextureManagerv>
  3a125c:	e6ff3074 	uxth	r3, r4
  3a1260:	e58d3004 	str	r3, [sp, #4]
  3a1264:	e2844001 	add	r4, r4, #1	; 0x1
  3a1268:	e1a0b000 	mov	fp, r0
  3a126c:	e28050d0 	add	r5, r0, #208	; 0xd0
  3a1270:	e1a00005 	mov	r0, r5
  3a1274:	eb1567f2 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3a1278:	e59b2018 	ldr	r2, [fp, #24]
  3a127c:	e59b001c 	ldr	r0, [fp, #28]
  3a1280:	e59d3004 	ldr	r3, [sp, #4]
  3a1284:	e0620000 	rsb	r0, r2, r0
  3a1288:	e15301c0 	cmp	r3, r0, asr #3
  3a128c:	e0821183 	add	r1, r2, r3, lsl #3
  3a1290:	e1a00007 	mov	r0, r7
  3a1294:	27961009 	ldrcs	r1, [r6, r9]
  3a1298:	eb014db8 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  3a129c:	e1a00005 	mov	r0, r5
  3a12a0:	eb1567ef 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3a12a4:	e59d3018 	ldr	r3, [sp, #24]
  3a12a8:	e2530000 	subs	r0, r3, #0	; 0x0
  3a12ac:	0a000004 	beq	3a12c4 <_ZN12GlobalTweaks10onSetValueERKSs+0x2d0>
  3a12b0:	e796300a 	ldr	r3, [r6, sl]
  3a12b4:	edd37a00 	flds	s15, [r3]
  3a12b8:	eef87ae7 	fsitos	s15, s15
  3a12bc:	ee171a90 	fmrs	r1, s15
  3a12c0:	eb0ef653 	bl	75ec14 <_ZN6glitch5video8ITexture13setAnisotropyEf>
  3a12c4:	e1a00007 	mov	r0, r7
  3a12c8:	eb014db7 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3a12cc:	e1580004 	cmp	r8, r4
  3a12d0:	caffffe0 	bgt	3a1258 <_ZN12GlobalTweaks10onSetValueERKSs+0x264>
  3a12d4:	eaffff6b 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a12d8:	ebffbc7d 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3a12dc:	e5941058 	ldr	r1, [r4, #88]
  3a12e0:	e594205c 	ldr	r2, [r4, #92]
  3a12e4:	e3e03000 	mvn	r3, #0	; 0x0
  3a12e8:	eb03a3b3 	bl	48a1bc <_ZN15FactionsManager18setReputationLevelEiii>
  3a12ec:	ebffbc78 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3a12f0:	e5942058 	ldr	r2, [r4, #88]
  3a12f4:	e594105c 	ldr	r1, [r4, #92]
  3a12f8:	e3e03000 	mvn	r3, #0	; 0x0
  3a12fc:	eb03a3ae 	bl	48a1bc <_ZN15FactionsManager18setReputationLevelEiii>
  3a1300:	eaffff60 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a1304:	ebffbc72 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3a1308:	e5941058 	ldr	r1, [r4, #88]
  3a130c:	e594205c 	ldr	r2, [r4, #92]
  3a1310:	e1a03005 	mov	r3, r5
  3a1314:	eb03a3a8 	bl	48a1bc <_ZN15FactionsManager18setReputationLevelEiii>
  3a1318:	ebffbc6d 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3a131c:	e5942058 	ldr	r2, [r4, #88]
  3a1320:	e1a03005 	mov	r3, r5
  3a1324:	e594105c 	ldr	r1, [r4, #92]
  3a1328:	eb03a3a3 	bl	48a1bc <_ZN15FactionsManager18setReputationLevelEiii>
  3a132c:	eaffff55 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a1330:	ebffbc67 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3a1334:	e5941058 	ldr	r1, [r4, #88]
  3a1338:	e594205c 	ldr	r2, [r4, #92]
  3a133c:	e3a03001 	mov	r3, #1	; 0x1
  3a1340:	eb03a39d 	bl	48a1bc <_ZN15FactionsManager18setReputationLevelEiii>
  3a1344:	ebffbc62 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  3a1348:	e5942058 	ldr	r2, [r4, #88]
  3a134c:	e594105c 	ldr	r1, [r4, #92]
  3a1350:	e3a03001 	mov	r3, #1	; 0x1
  3a1354:	eb03a398 	bl	48a1bc <_ZN15FactionsManager18setReputationLevelEiii>
  3a1358:	eaffff4a 	b	3a1088 <_ZN12GlobalTweaks10onSetValueERKSs+0x94>
  3a135c:	0098a1e0 	.word	0x0098a1e0
  3a1360:	00ae448c 	.word	0x00ae448c
  3a1364:	0098a418 	.word	0x0098a418
  3a1368:	00000fb4 	.word	0x00000fb4
  3a136c:	0098a024 	.word	0x0098a024
  3a1370:	00002798 	.word	0x00002798
  3a1374:	00002944 	.word	0x00002944
  3a1378:	0000372c 	.word	0x0000372c
  3a137c:	0000121c 	.word	0x0000121c
  3a1380:	000047e0 	.word	0x000047e0
  3a1384:	00003ff0 	.word	0x00003ff0
  3a1388:	0098a030 	.word	0x0098a030
  3a138c:	0098a028 	.word	0x0098a028
  3a1390:	0098a020 	.word	0x0098a020
  3a1394:	00989f88 	.word	0x00989f88
  3a1398:	000010f0 	.word	0x000010f0
  3a139c:	00001378 	.word	0x00001378
