/* _ZN25MissionConditionDriveWell8evaluateEi
 * MissionConditionDriveWell::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20727
 * Address: 0x0047de5c  Size: 0x650
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20727
 * Status: analysis listing
 */

0047de5c <_ZN25MissionConditionDriveWell8evaluateEi>:
  47de5c:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47de60:	ed2d8b02 	vstmdb	sp!, {d8}
  47de64:	e1a06001 	mov	r6, r1
  47de68:	e1a04000 	mov	r4, r0
  47de6c:	ebfc4b6b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47de70:	eb0362a5 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  47de74:	e59f54ec 	ldr	r5, [pc, #1260]	; 47e368 <_ZN25MissionConditionDriveWell8evaluateEi+0x50c>
  47de78:	e08f5005 	add	r5, pc, r5
  47de7c:	e3500000 	cmp	r0, #0	; 0x0
  47de80:	0a000002 	beq	47de90 <_ZN25MissionConditionDriveWell8evaluateEi+0x34>
  47de84:	e3a00001 	mov	r0, #1	; 0x1
  47de88:	ecbd8b02 	vldmia	sp!, {d8}
  47de8c:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47de90:	ebfc3318 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47de94:	ebfe9915 	bl	4242f0 <_ZN11CHudManager24useDriveWellBGInSpyGaugeEv>
  47de98:	ebfc3316 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47de9c:	e59f34c8 	ldr	r3, [pc, #1224]	; 47e36c <_ZN25MissionConditionDriveWell8evaluateEi+0x510>
  47dea0:	e5948004 	ldr	r8, [r4, #4]
  47dea4:	e7953003 	ldr	r3, [r5, r3]
  47dea8:	e5933000 	ldr	r3, [r3]
  47deac:	e1a07000 	mov	r7, r0
  47deb0:	e1a00003 	mov	r0, r3
  47deb4:	e5933000 	ldr	r3, [r3]
  47deb8:	e1a0e00f 	mov	lr, pc
  47debc:	e593f140 	ldr	pc, [r3, #320]
  47dec0:	e1580000 	cmp	r8, r0
  47dec4:	13a01000 	movne	r1, #0	; 0x0
  47dec8:	03a01001 	moveq	r1, #1	; 0x1
  47decc:	e1a00007 	mov	r0, r7
  47ded0:	ebfe98fd 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47ded4:	e5943004 	ldr	r3, [r4, #4]
  47ded8:	e1a00003 	mov	r0, r3
  47dedc:	e5933000 	ldr	r3, [r3]
  47dee0:	e1a0e00f 	mov	lr, pc
  47dee4:	e593f094 	ldr	pc, [r3, #148]
  47dee8:	e5943008 	ldr	r3, [r4, #8]
  47deec:	edd48a07 	flds	s17, [r4, #28]
  47def0:	e1500003 	cmp	r0, r3
  47def4:	e1a07000 	mov	r7, r0
  47def8:	0a000001 	beq	47df04 <_ZN25MissionConditionDriveWell8evaluateEi+0xa8>
  47defc:	ba0000f8 	blt	47e2e4 <_ZN25MissionConditionDriveWell8evaluateEi+0x488>
  47df00:	e5847008 	str	r7, [r4, #8]
  47df04:	e5943004 	ldr	r3, [r4, #4]
  47df08:	e5d320fc 	ldrb	r2, [r3, #252]
  47df0c:	e3120002 	tst	r2, #2	; 0x2
  47df10:	1a00013b 	bne	47e404 <_ZN25MissionConditionDriveWell8evaluateEi+0x5a8>
  47df14:	e59f3454 	ldr	r3, [pc, #1108]	; 47e370 <_ZN25MissionConditionDriveWell8evaluateEi+0x514>
  47df18:	e5948018 	ldr	r8, [r4, #24]
  47df1c:	e7957003 	ldr	r7, [r5, r3]
  47df20:	e1a00007 	mov	r0, r7
  47df24:	ebff88ec 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  47df28:	e1580000 	cmp	r8, r0
  47df2c:	0a00000d 	beq	47df68 <_ZN25MissionConditionDriveWell8evaluateEi+0x10c>
  47df30:	e1a00007 	mov	r0, r7
  47df34:	ed948a07 	flds	s16, [r4, #28]
  47df38:	ebff88e7 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  47df3c:	e5943018 	ldr	r3, [r4, #24]
  47df40:	e0633000 	rsb	r3, r3, r0
  47df44:	e1a00007 	mov	r0, r7
  47df48:	e0833103 	add	r3, r3, r3, lsl #2
  47df4c:	e1a03083 	lsl	r3, r3, #1
  47df50:	ee073a90 	fmsr	s15, r3
  47df54:	eef87ae7 	fsitos	s15, s15
  47df58:	ee388a67 	fsubs	s16, s16, s15
  47df5c:	ed848a07 	fsts	s16, [r4, #28]
  47df60:	ebff88dd 	bl	4602dc <_ZN18AchievementManager30getDestroyedDestructiblesCountEv>
  47df64:	e5840018 	str	r0, [r4, #24]
  47df68:	e5943004 	ldr	r3, [r4, #4]
  47df6c:	e1a00003 	mov	r0, r3
  47df70:	e5933000 	ldr	r3, [r3]
  47df74:	e1a0e00f 	mov	lr, pc
  47df78:	e593f0a0 	ldr	pc, [r3, #160]
  47df7c:	eddf7af4 	flds	s15, [pc, #976]
  47df80:	ee060a90 	fmsr	s13, r0
  47df84:	eef46a67 	fcmps	s13, s15
  47df88:	eef1fa10 	fmstat
  47df8c:	ca0000c4 	bgt	47e2a4 <_ZN25MissionConditionDriveWell8evaluateEi+0x448>
  47df90:	edd47a08 	flds	s15, [r4, #32]
  47df94:	eef57ac0 	fcmpezs	s15
  47df98:	eef1fa10 	fmstat
  47df9c:	ca000125 	bgt	47e438 <_ZN25MissionConditionDriveWell8evaluateEi+0x5dc>
  47dfa0:	e5940004 	ldr	r0, [r4, #4]
  47dfa4:	eb06ac71 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  47dfa8:	e3500000 	cmp	r0, #0	; 0x0
  47dfac:	0a0000fc 	beq	47e3a4 <_ZN25MissionConditionDriveWell8evaluateEi+0x548>
  47dfb0:	e3a03032 	mov	r3, #50	; 0x32
  47dfb4:	eddf7ae7 	flds	s15, [pc, #924]
  47dfb8:	e0030693 	mul	r3, r3, r6
  47dfbc:	ee073a10 	fmsr	s14, r3
  47dfc0:	eeb87ac7 	fsitos	s14, s14
  47dfc4:	eec77a27 	fdivs	s15, s14, s15
  47dfc8:	eef57ac0 	fcmpezs	s15
  47dfcc:	eef1fa10 	fmstat
  47dfd0:	da000005 	ble	47dfec <_ZN25MissionConditionDriveWell8evaluateEi+0x190>
  47dfd4:	ed947a09 	flds	s14, [r4, #36]
  47dfd8:	edd46a07 	flds	s13, [r4, #28]
  47dfdc:	ee377a27 	fadds	s14, s14, s15
  47dfe0:	ee767ae7 	fsubs	s15, s13, s15
  47dfe4:	ed847a09 	fsts	s14, [r4, #36]
  47dfe8:	edc47a07 	fsts	s15, [r4, #28]
  47dfec:	e5943004 	ldr	r3, [r4, #4]
  47dff0:	edd37a40 	flds	s15, [r3, #256]
  47dff4:	eef57ac0 	fcmpezs	s15
  47dff8:	eef1fa10 	fmstat
  47dffc:	da0000c8 	ble	47e324 <_ZN25MissionConditionDriveWell8evaluateEi+0x4c8>
  47e000:	e3a03032 	mov	r3, #50	; 0x32
  47e004:	eddf7ad3 	flds	s15, [pc, #844]
  47e008:	e0030693 	mul	r3, r3, r6
  47e00c:	ee073a10 	fmsr	s14, r3
  47e010:	eeb87ac7 	fsitos	s14, s14
  47e014:	eec77a27 	fdivs	s15, s14, s15
  47e018:	eef57ac0 	fcmpezs	s15
  47e01c:	eef1fa10 	fmstat
  47e020:	da000005 	ble	47e03c <_ZN25MissionConditionDriveWell8evaluateEi+0x1e0>
  47e024:	ed947a0a 	flds	s14, [r4, #40]
  47e028:	edd46a07 	flds	s13, [r4, #28]
  47e02c:	ee377a27 	fadds	s14, s14, s15
  47e030:	ee767ae7 	fsubs	s15, s13, s15
  47e034:	ed847a0a 	fsts	s14, [r4, #40]
  47e038:	edc47a07 	fsts	s15, [r4, #28]
  47e03c:	ebfc4bc8 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  47e040:	e5907004 	ldr	r7, [r0, #4]
  47e044:	e3570000 	cmp	r7, #0	; 0x0
  47e048:	0a0000e1 	beq	47e3d4 <_ZN25MissionConditionDriveWell8evaluateEi+0x578>
  47e04c:	e0863106 	add	r3, r6, r6, lsl #2
  47e050:	eddf7ac0 	flds	s15, [pc, #768]
  47e054:	e1a03083 	lsl	r3, r3, #1
  47e058:	ee073a10 	fmsr	s14, r3
  47e05c:	eeb87ac7 	fsitos	s14, s14
  47e060:	eec77a27 	fdivs	s15, s14, s15
  47e064:	eef57ac0 	fcmpezs	s15
  47e068:	eef1fa10 	fmstat
  47e06c:	da000007 	ble	47e090 <_ZN25MissionConditionDriveWell8evaluateEi+0x234>
  47e070:	eddf6ab9 	flds	s13, [pc, #740]
  47e074:	ee877a26 	fdivs	s14, s14, s13
  47e078:	ed946a0b 	flds	s12, [r4, #44]
  47e07c:	edd46a07 	flds	s13, [r4, #28]
  47e080:	ee767a27 	fadds	s15, s12, s15
  47e084:	ee367a87 	fadds	s14, s13, s14
  47e088:	edc47a0b 	fsts	s15, [r4, #44]
  47e08c:	ed847a07 	fsts	s14, [r4, #28]
  47e090:	e5943014 	ldr	r3, [r4, #20]
  47e094:	e1530007 	cmp	r3, r7
  47e098:	0a000009 	beq	47e0c4 <_ZN25MissionConditionDriveWell8evaluateEi+0x268>
  47e09c:	aa000007 	bge	47e0c0 <_ZN25MissionConditionDriveWell8evaluateEi+0x264>
  47e0a0:	e0633007 	rsb	r3, r3, r7
  47e0a4:	e3a02064 	mov	r2, #100	; 0x64
  47e0a8:	e0020392 	mul	r2, r2, r3
  47e0ac:	ee082a10 	fmsr	s16, r2
  47e0b0:	eeb88ac8 	fsitos	s16, s16
  47e0b4:	eeb58ac0 	fcmpezs	s16
  47e0b8:	eef1fa10 	fmstat
  47e0bc:	ca0000e5 	bgt	47e458 <_ZN25MissionConditionDriveWell8evaluateEi+0x5fc>
  47e0c0:	e5847014 	str	r7, [r4, #20]
  47e0c4:	ebfc328b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47e0c8:	eddf7aa2 	flds	s15, [pc, #648]
  47e0cc:	ed947a07 	flds	s14, [r4, #28]
  47e0d0:	ee377ac7 	fsubs	s14, s15, s14
  47e0d4:	ee876a27 	fdivs	s12, s14, s15
  47e0d8:	e59000e0 	ldr	r0, [r0, #224]
  47e0dc:	ee161a10 	fmrs	r1, s12
  47e0e0:	ebfeb185 	bl	42a6fc <_ZN5Gauge13setPercentageEf>
  47e0e4:	ee066a90 	fmsr	s13, r6
  47e0e8:	eeb86ae6 	fsitos	s12, s13
  47e0ec:	ed948a07 	flds	s16, [r4, #28]
  47e0f0:	eddf6a9a 	flds	s13, [pc, #616]
  47e0f4:	eddf7a9a 	flds	s15, [pc, #616]
  47e0f8:	ed947a0c 	flds	s14, [r4, #48]
  47e0fc:	ee068a26 	fmacs	s16, s12, s13
  47e100:	ee886a27 	fdivs	s12, s16, s15
  47e104:	ed848a07 	fsts	s16, [r4, #28]
  47e108:	eef76a00 	fconsts	s13, #112
  47e10c:	ee766a26 	fadds	s13, s12, s13
  47e110:	eefd6ae6 	ftosizs	s13, s13
  47e114:	eef86ae6 	fsitos	s13, s13
  47e118:	ee667aa7 	fmuls	s15, s13, s15
  47e11c:	eeb47ae7 	fcmpes	s14, s15
  47e120:	eef1fa10 	fmstat
  47e124:	def07a47 	fcpysle	s15, s14
  47e128:	cdc47a0c 	fstsgt	s15, [r4, #48]
  47e12c:	eeb48ae7 	fcmpes	s16, s15
  47e130:	eef1fa10 	fmstat
  47e134:	ca000003 	bgt	47e148 <_ZN25MissionConditionDriveWell8evaluateEi+0x2ec>
  47e138:	eddf7a86 	flds	s15, [pc, #536]
  47e13c:	eeb48ae7 	fcmpes	s16, s15
  47e140:	eef1fa10 	fmstat
  47e144:	da000001 	ble	47e150 <_ZN25MissionConditionDriveWell8evaluateEi+0x2f4>
  47e148:	eeb08a67 	fcpys	s16, s15
  47e14c:	edc47a07 	fsts	s15, [r4, #28]
  47e150:	eef48ac8 	fcmpes	s17, s16
  47e154:	eef1fa10 	fmstat
  47e158:	da000012 	ble	47e1a8 <_ZN25MissionConditionDriveWell8evaluateEi+0x34c>
  47e15c:	e594600c 	ldr	r6, [r4, #12]
  47e160:	e3560000 	cmp	r6, #0	; 0x0
  47e164:	da00000f 	ble	47e1a8 <_ZN25MissionConditionDriveWell8evaluateEi+0x34c>
  47e168:	e2861001 	add	r1, r6, #1	; 0x1
  47e16c:	e3a00ffa 	mov	r0, #1000	; 0x3e8
  47e170:	ebfc0cee 	bl	381530 <__aeabi_idiv>
  47e174:	e2466001 	sub	r6, r6, #1	; 0x1
  47e178:	e3a03000 	mov	r3, #0	; 0x0
  47e17c:	e0833000 	add	r3, r3, r0
  47e180:	ee073a10 	fmsr	s14, r3
  47e184:	eef87ac7 	fsitos	s15, s14
  47e188:	eef47ac8 	fcmpes	s15, s16
  47e18c:	eef1fa10 	fmstat
  47e190:	ba000002 	blt	47e1a0 <_ZN25MissionConditionDriveWell8evaluateEi+0x344>
  47e194:	eef48ae7 	fcmpes	s17, s15
  47e198:	eef1fa10 	fmstat
  47e19c:	ca0000b6 	bgt	47e47c <_ZN25MissionConditionDriveWell8evaluateEi+0x620>
  47e1a0:	e2566001 	subs	r6, r6, #1	; 0x1
  47e1a4:	2afffff4 	bcs	47e17c <_ZN25MissionConditionDriveWell8evaluateEi+0x320>
  47e1a8:	eeb58ac0 	fcmpezs	s16
  47e1ac:	eef1fa10 	fmstat
  47e1b0:	8affff33 	bhi	47de84 <_ZN25MissionConditionDriveWell8evaluateEi+0x28>
  47e1b4:	e594300c 	ldr	r3, [r4, #12]
  47e1b8:	e3530000 	cmp	r3, #0	; 0x0
  47e1bc:	da000036 	ble	47e29c <_ZN25MissionConditionDriveWell8evaluateEi+0x440>
  47e1c0:	e59f31ac 	ldr	r3, [pc, #428]	; 47e374 <_ZN25MissionConditionDriveWell8evaluateEi+0x518>
  47e1c4:	e3a06000 	mov	r6, #0	; 0x0
  47e1c8:	e59f81a8 	ldr	r8, [pc, #424]	; 47e378 <_ZN25MissionConditionDriveWell8evaluateEi+0x51c>
  47e1cc:	e59fa1a8 	ldr	sl, [pc, #424]	; 47e37c <_ZN25MissionConditionDriveWell8evaluateEi+0x520>
  47e1d0:	e7957003 	ldr	r7, [r5, r3]
  47e1d4:	e59f91a4 	ldr	r9, [pc, #420]	; 47e380 <_ZN25MissionConditionDriveWell8evaluateEi+0x524>
  47e1d8:	ea00000b 	b	47e20c <_ZN25MissionConditionDriveWell8evaluateEi+0x3b0>
  47e1dc:	e5943010 	ldr	r3, [r4, #16]
  47e1e0:	e3a02000 	mov	r2, #0	; 0x0
  47e1e4:	e7950008 	ldr	r0, [r5, r8]
  47e1e8:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  47e1ec:	eb036143 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  47e1f0:	e590301c 	ldr	r3, [r0, #28]
  47e1f4:	e3530002 	cmp	r3, #2	; 0x2
  47e1f8:	0a00001b 	beq	47e26c <_ZN25MissionConditionDriveWell8evaluateEi+0x410>
  47e1fc:	e594300c 	ldr	r3, [r4, #12]
  47e200:	e2866001 	add	r6, r6, #1	; 0x1
  47e204:	e1530006 	cmp	r3, r6
  47e208:	da000023 	ble	47e29c <_ZN25MissionConditionDriveWell8evaluateEi+0x440>
  47e20c:	e5973000 	ldr	r3, [r7]
  47e210:	e3130001 	tst	r3, #1	; 0x1
  47e214:	1afffff0 	bne	47e1dc <_ZN25MissionConditionDriveWell8evaluateEi+0x380>
  47e218:	e1a00007 	mov	r0, r7
  47e21c:	ebfbcb25 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  47e220:	e3500000 	cmp	r0, #0	; 0x0
  47e224:	0affffec 	beq	47e1dc <_ZN25MissionConditionDriveWell8evaluateEi+0x380>
  47e228:	e795b008 	ldr	fp, [r5, r8]
  47e22c:	e1a0000b 	mov	r0, fp
  47e230:	eb034bea 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  47e234:	e1a00007 	mov	r0, r7
  47e238:	ebfbcbcc 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  47e23c:	e795100a 	ldr	r1, [r5, sl]
  47e240:	e7952009 	ldr	r2, [r5, r9]
  47e244:	e1a0000b 	mov	r0, fp
  47e248:	ebfbc9f4 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  47e24c:	e5943010 	ldr	r3, [r4, #16]
  47e250:	e3a02000 	mov	r2, #0	; 0x0
  47e254:	e7950008 	ldr	r0, [r5, r8]
  47e258:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  47e25c:	eb036127 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  47e260:	e590301c 	ldr	r3, [r0, #28]
  47e264:	e3530002 	cmp	r3, #2	; 0x2
  47e268:	1affffe3 	bne	47e1fc <_ZN25MissionConditionDriveWell8evaluateEi+0x3a0>
  47e26c:	ebfc4a6b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47e270:	e5943010 	ldr	r3, [r4, #16]
  47e274:	e3a02000 	mov	r2, #0	; 0x0
  47e278:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  47e27c:	e2866001 	add	r6, r6, #1	; 0x1
  47e280:	eb03611e 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  47e284:	e3e01000 	mvn	r1, #0	; 0x0
  47e288:	e3a02000 	mov	r2, #0	; 0x0
  47e28c:	eb001393 	bl	4830e0 <_ZN6Script6rewindEib>
  47e290:	e594300c 	ldr	r3, [r4, #12]
  47e294:	e1530006 	cmp	r3, r6
  47e298:	caffffdb 	bgt	47e20c <_ZN25MissionConditionDriveWell8evaluateEi+0x3b0>
  47e29c:	e3a00000 	mov	r0, #0	; 0x0
  47e2a0:	eafffef8 	b	47de88 <_ZN25MissionConditionDriveWell8evaluateEi+0x2c>
  47e2a4:	e0863106 	add	r3, r6, r6, lsl #2
  47e2a8:	eddf7a2a 	flds	s15, [pc, #168]
  47e2ac:	e0833103 	add	r3, r3, r3, lsl #2
  47e2b0:	ee073a10 	fmsr	s14, r3
  47e2b4:	eeb87ac7 	fsitos	s14, s14
  47e2b8:	eec77a27 	fdivs	s15, s14, s15
  47e2bc:	eef57ac0 	fcmpezs	s15
  47e2c0:	eef1fa10 	fmstat
  47e2c4:	daffff35 	ble	47dfa0 <_ZN25MissionConditionDriveWell8evaluateEi+0x144>
  47e2c8:	ed947a08 	flds	s14, [r4, #32]
  47e2cc:	edd46a07 	flds	s13, [r4, #28]
  47e2d0:	ee377a27 	fadds	s14, s14, s15
  47e2d4:	ee767ae7 	fsubs	s15, s13, s15
  47e2d8:	ed847a08 	fsts	s14, [r4, #32]
  47e2dc:	edc47a07 	fsts	s15, [r4, #28]
  47e2e0:	eaffff2e 	b	47dfa0 <_ZN25MissionConditionDriveWell8evaluateEi+0x144>
  47e2e4:	e0603003 	rsb	r3, r0, r3
  47e2e8:	e0833103 	add	r3, r3, r3, lsl #2
  47e2ec:	ee083a10 	fmsr	s16, r3
  47e2f0:	eeb88ac8 	fsitos	s16, s16
  47e2f4:	eeb58ac0 	fcmpezs	s16
  47e2f8:	eef1fa10 	fmstat
  47e2fc:	dafffeff 	ble	47df00 <_ZN25MissionConditionDriveWell8evaluateEi+0xa4>
  47e300:	eeb76ac8 	fcvtds	d6, s16
  47e304:	e59f0078 	ldr	r0, [pc, #120]	; 47e384 <_ZN25MissionConditionDriveWell8evaluateEi+0x528>
  47e308:	e08f0000 	add	r0, pc, r0
  47e30c:	ec532b16 	vmov	r2, r3, d6
  47e310:	eb121afc 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  47e314:	edd47a07 	flds	s15, [r4, #28]
  47e318:	ee378ac8 	fsubs	s16, s15, s16
  47e31c:	ed848a07 	fsts	s16, [r4, #28]
  47e320:	eafffef6 	b	47df00 <_ZN25MissionConditionDriveWell8evaluateEi+0xa4>
  47e324:	edd47a0a 	flds	s15, [r4, #40]
  47e328:	eef57ac0 	fcmpezs	s15
  47e32c:	eef1fa10 	fmstat
  47e330:	daffff41 	ble	47e03c <_ZN25MissionConditionDriveWell8evaluateEi+0x1e0>
  47e334:	eeb76ae7 	fcvtds	d6, s15
  47e338:	e59f0048 	ldr	r0, [pc, #72]	; 47e388 <_ZN25MissionConditionDriveWell8evaluateEi+0x52c>
  47e33c:	e08f0000 	add	r0, pc, r0
  47e340:	ec532b16 	vmov	r2, r3, d6
  47e344:	eb121aef 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  47e348:	eddf7a14 	flds	s15, [pc, #80]
  47e34c:	edc47a0a 	fsts	s15, [r4, #40]
  47e350:	eaffff39 	b	47e03c <_ZN25MissionConditionDriveWell8evaluateEi+0x1e0>
  47e354:	42960000 	.word	0x42960000
  47e358:	447a0000 	.word	0x447a0000
  47e35c:	c47a0000 	.word	0xc47a0000
  47e360:	3ca3d70a 	.word	0x3ca3d70a
  47e364:	43a6aaab 	.word	0x43a6aaab
  47e368:	00a0762c 	.word	0x00a0762c
  47e36c:	00003748 	.word	0x00003748
  47e370:	00001670 	.word	0x00001670
  47e374:	00001684 	.word	0x00001684
  47e378:	00000e9c 	.word	0x00000e9c
  47e37c:	00004830 	.word	0x00004830
  47e380:	00001838 	.word	0x00001838
  47e384:	008ba58c 	.word	0x008ba58c
  47e388:	008ba5c8 	.word	0x008ba5c8
  47e38c:	008ba530 	.word	0x008ba530
  47e390:	008ba530 	.word	0x008ba530
  47e394:	008ba490 	.word	0x008ba490
  47e398:	008ba494 	.word	0x008ba494
  47e39c:	008ba4e0 	.word	0x008ba4e0
  47e3a0:	00000000 	.word	0x00000000
  47e3a4:	edd47a09 	flds	s15, [r4, #36]
  47e3a8:	eef57ac0 	fcmpezs	s15
  47e3ac:	eef1fa10 	fmstat
  47e3b0:	daffff0d 	ble	47dfec <_ZN25MissionConditionDriveWell8evaluateEi+0x190>
  47e3b4:	eeb76ae7 	fcvtds	d6, s15
  47e3b8:	e51f0034 	ldr	r0, [pc, #-52]	; 47e38c <_ZN25MissionConditionDriveWell8evaluateEi+0x530>
  47e3bc:	e08f0000 	add	r0, pc, r0
  47e3c0:	ec532b16 	vmov	r2, r3, d6
  47e3c4:	eb121acf 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  47e3c8:	ed5f7a0c 	flds	s15, [pc, #-48]
  47e3cc:	edc47a09 	fsts	s15, [r4, #36]
  47e3d0:	eaffff05 	b	47dfec <_ZN25MissionConditionDriveWell8evaluateEi+0x190>
  47e3d4:	edd47a0b 	flds	s15, [r4, #44]
  47e3d8:	eef57ac0 	fcmpezs	s15
  47e3dc:	eef1fa10 	fmstat
  47e3e0:	daffff2a 	ble	47e090 <_ZN25MissionConditionDriveWell8evaluateEi+0x234>
  47e3e4:	eeb76ae7 	fcvtds	d6, s15
  47e3e8:	e51f0060 	ldr	r0, [pc, #-96]	; 47e390 <_ZN25MissionConditionDriveWell8evaluateEi+0x534>
  47e3ec:	e08f0000 	add	r0, pc, r0
  47e3f0:	ec532b16 	vmov	r2, r3, d6
  47e3f4:	eb121ac3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  47e3f8:	ed5f7a18 	flds	s15, [pc, #-96]
  47e3fc:	edc47a0b 	fsts	s15, [r4, #44]
  47e400:	eaffff22 	b	47e090 <_ZN25MissionConditionDriveWell8evaluateEi+0x234>
  47e404:	e51f0078 	ldr	r0, [pc, #-120]	; 47e394 <_ZN25MissionConditionDriveWell8evaluateEi+0x538>
  47e408:	e3c22002 	bic	r2, r2, #2	; 0x2
  47e40c:	e5c320fc 	strb	r2, [r3, #252]
  47e410:	e3003000 	movw	r3, #0	; 0x0
  47e414:	e3a02000 	mov	r2, #0	; 0x0
  47e418:	e3443039 	movt	r3, #16441	; 0x4039
  47e41c:	e08f0000 	add	r0, pc, r0
  47e420:	eb121ab8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  47e424:	eef37a09 	fconsts	s15, #57
  47e428:	ed947a07 	flds	s14, [r4, #28]
  47e42c:	ee777a67 	fsubs	s15, s14, s15
  47e430:	edc47a07 	fsts	s15, [r4, #28]
  47e434:	eafffeb6 	b	47df14 <_ZN25MissionConditionDriveWell8evaluateEi+0xb8>
  47e438:	eeb76ae7 	fcvtds	d6, s15
  47e43c:	e51f00ac 	ldr	r0, [pc, #-172]	; 47e398 <_ZN25MissionConditionDriveWell8evaluateEi+0x53c>
  47e440:	e08f0000 	add	r0, pc, r0
  47e444:	ec532b16 	vmov	r2, r3, d6
  47e448:	eb121aae 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  47e44c:	ed5f7a2d 	flds	s15, [pc, #-180]
  47e450:	edc47a08 	fsts	s15, [r4, #32]
  47e454:	eafffed1 	b	47dfa0 <_ZN25MissionConditionDriveWell8evaluateEi+0x144>
  47e458:	eeb77ac8 	fcvtds	d7, s16
  47e45c:	e51f00c8 	ldr	r0, [pc, #-200]	; 47e39c <_ZN25MissionConditionDriveWell8evaluateEi+0x540>
  47e460:	e08f0000 	add	r0, pc, r0
  47e464:	ec532b17 	vmov	r2, r3, d7
  47e468:	eb121aa6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  47e46c:	edd47a07 	flds	s15, [r4, #28]
  47e470:	ee378ac8 	fsubs	s16, s15, s16
  47e474:	ed848a07 	fsts	s16, [r4, #28]
  47e478:	eaffff10 	b	47e0c0 <_ZN25MissionConditionDriveWell8evaluateEi+0x264>
  47e47c:	ebfc49e7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47e480:	e5943010 	ldr	r3, [r4, #16]
  47e484:	e3a02000 	mov	r2, #0	; 0x0
  47e488:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  47e48c:	eb03609b 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  47e490:	e1a06000 	mov	r6, r0
  47e494:	eb00147c 	bl	48368c <_ZN6Script3runEv>
  47e498:	e1a00006 	mov	r0, r6
  47e49c:	e3a01000 	mov	r1, #0	; 0x0
  47e4a0:	eb001363 	bl	483234 <_ZN6Script6updateEi>
  47e4a4:	ed948a07 	flds	s16, [r4, #28]
  47e4a8:	eaffff3e 	b	47e1a8 <_ZN25MissionConditionDriveWell8evaluateEi+0x34c>
