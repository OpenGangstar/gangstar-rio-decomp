/* _ZN12CameraDebugsC1EPN6glitch7IDeviceE
 * CameraDebugs::CameraDebugs(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12417
 * Address: 0x003a3e5c  Size: 0x65c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12417
 * Status: analysis listing
 */

003a3e5c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE>:
  3a3e5c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a3e60:	e59f554c 	ldr	r5, [pc, #1356]	; 3a43b4 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x558>
  3a3e64:	e24dd034 	sub	sp, sp, #52	; 0x34
  3a3e68:	e1a04000 	mov	r4, r0
  3a3e6c:	e1a07001 	mov	r7, r1
  3a3e70:	eb15aacf 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a3e74:	e59f353c 	ldr	r3, [pc, #1340]	; 3a43b8 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x55c>
  3a3e78:	e08f5005 	add	r5, pc, r5
  3a3e7c:	e59f6538 	ldr	r6, [pc, #1336]	; 3a43bc <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x560>
  3a3e80:	e1a00004 	mov	r0, r4
  3a3e84:	e5847054 	str	r7, [r4, #84]
  3a3e88:	e3a02006 	mov	r2, #6	; 0x6
  3a3e8c:	e7953003 	ldr	r3, [r5, r3]
  3a3e90:	e08f6006 	add	r6, pc, r6
  3a3e94:	e1a01006 	mov	r1, r6
  3a3e98:	e59fa520 	ldr	sl, [pc, #1312]	; 3a43c0 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x564>
  3a3e9c:	e2833008 	add	r3, r3, #8	; 0x8
  3a3ea0:	e4803040 	str	r3, [r0], #64
  3a3ea4:	eb232fb7 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a3ea8:	e1a00004 	mov	r0, r4
  3a3eac:	e1a01006 	mov	r1, r6
  3a3eb0:	e59f850c 	ldr	r8, [pc, #1292]	; 3a43c4 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x568>
  3a3eb4:	ebff9f59 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a3eb8:	e59f3508 	ldr	r3, [pc, #1288]	; 3a43c8 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x56c>
  3a3ebc:	e59f1508 	ldr	r1, [pc, #1288]	; 3a43cc <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x570>
  3a3ec0:	e1a00004 	mov	r0, r4
  3a3ec4:	e59fb504 	ldr	fp, [pc, #1284]	; 3a43d0 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x574>
  3a3ec8:	e08fa00a 	add	sl, pc, sl
  3a3ecc:	e7952003 	ldr	r2, [r5, r3]
  3a3ed0:	e08f1001 	add	r1, pc, r1
  3a3ed4:	ebff9eae 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3ed8:	e59f34f4 	ldr	r3, [pc, #1268]	; 3a43d4 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x578>
  3a3edc:	e59f14f4 	ldr	r1, [pc, #1268]	; 3a43d8 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x57c>
  3a3ee0:	e1a00004 	mov	r0, r4
  3a3ee4:	e08f8008 	add	r8, pc, r8
  3a3ee8:	e08fb00b 	add	fp, pc, fp
  3a3eec:	e7952003 	ldr	r2, [r5, r3]
  3a3ef0:	e08f1001 	add	r1, pc, r1
  3a3ef4:	ebff9ea6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3ef8:	e59f24dc 	ldr	r2, [pc, #1244]	; 3a43dc <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x580>
  3a3efc:	e59f14dc 	ldr	r1, [pc, #1244]	; 3a43e0 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x584>
  3a3f00:	e1a00004 	mov	r0, r4
  3a3f04:	e59f94d8 	ldr	r9, [pc, #1240]	; 3a43e4 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x588>
  3a3f08:	e08f1001 	add	r1, pc, r1
  3a3f0c:	e58d2004 	str	r2, [sp, #4]
  3a3f10:	ebff9f42 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a3f14:	e59d3004 	ldr	r3, [sp, #4]
  3a3f18:	e59f14c8 	ldr	r1, [pc, #1224]	; 3a43e8 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x58c>
  3a3f1c:	e1a00004 	mov	r0, r4
  3a3f20:	e08f3003 	add	r3, pc, r3
  3a3f24:	e58d3004 	str	r3, [sp, #4]
  3a3f28:	e59f34bc 	ldr	r3, [pc, #1212]	; 3a43ec <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x590>
  3a3f2c:	e08f1001 	add	r1, pc, r1
  3a3f30:	e08f9009 	add	r9, pc, r9
  3a3f34:	e59f74b4 	ldr	r7, [pc, #1204]	; 3a43f0 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x594>
  3a3f38:	e59f64b4 	ldr	r6, [pc, #1204]	; 3a43f4 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x598>
  3a3f3c:	e7952003 	ldr	r2, [r5, r3]
  3a3f40:	e08f7007 	add	r7, pc, r7
  3a3f44:	ebff9e92 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a3f48:	e59f34a8 	ldr	r3, [pc, #1192]	; 3a43f8 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x59c>
  3a3f4c:	e1a00004 	mov	r0, r4
  3a3f50:	e1a0100a 	mov	r1, sl
  3a3f54:	e08f6006 	add	r6, pc, r6
  3a3f58:	e7952003 	ldr	r2, [r5, r3]
  3a3f5c:	ebff9e26 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3f60:	e1a0100a 	mov	r1, sl
  3a3f64:	e1a00004 	mov	r0, r4
  3a3f68:	e1a02008 	mov	r2, r8
  3a3f6c:	e1a0300b 	mov	r3, fp
  3a3f70:	e59fa484 	ldr	sl, [pc, #1156]	; 3a43fc <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5a0>
  3a3f74:	ebff9eec 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a3f78:	e59f3480 	ldr	r3, [pc, #1152]	; 3a4400 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5a4>
  3a3f7c:	e59fc480 	ldr	ip, [pc, #1152]	; 3a4404 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5a8>
  3a3f80:	e1a00004 	mov	r0, r4
  3a3f84:	e1a01009 	mov	r1, r9
  3a3f88:	e08fa00a 	add	sl, pc, sl
  3a3f8c:	e7952003 	ldr	r2, [r5, r3]
  3a3f90:	e58dc008 	str	ip, [sp, #8]
  3a3f94:	ebff9e18 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3f98:	e59dc008 	ldr	ip, [sp, #8]
  3a3f9c:	e1a00004 	mov	r0, r4
  3a3fa0:	e1a01009 	mov	r1, r9
  3a3fa4:	e1a02008 	mov	r2, r8
  3a3fa8:	e1a0300b 	mov	r3, fp
  3a3fac:	e08fc00c 	add	ip, pc, ip
  3a3fb0:	e58dc008 	str	ip, [sp, #8]
  3a3fb4:	ebff9edc 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a3fb8:	e594303c 	ldr	r3, [r4, #60]
  3a3fbc:	e1a00004 	mov	r0, r4
  3a3fc0:	e59f2440 	ldr	r2, [pc, #1088]	; 3a4408 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5ac>
  3a3fc4:	e59f1440 	ldr	r1, [pc, #1088]	; 3a440c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5b0>
  3a3fc8:	e593301c 	ldr	r3, [r3, #28]
  3a3fcc:	e7952002 	ldr	r2, [r5, r2]
  3a3fd0:	e08f1001 	add	r1, pc, r1
  3a3fd4:	e59fb434 	ldr	fp, [pc, #1076]	; 3a4410 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5b4>
  3a3fd8:	e584303c 	str	r3, [r4, #60]
  3a3fdc:	ebff9e06 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a3fe0:	e59f342c 	ldr	r3, [pc, #1068]	; 3a4414 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5b8>
  3a3fe4:	e59f142c 	ldr	r1, [pc, #1068]	; 3a4418 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5bc>
  3a3fe8:	e1a00004 	mov	r0, r4
  3a3fec:	e59f9428 	ldr	r9, [pc, #1064]	; 3a441c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5c0>
  3a3ff0:	e08fb00b 	add	fp, pc, fp
  3a3ff4:	e7952003 	ldr	r2, [r5, r3]
  3a3ff8:	e08f1001 	add	r1, pc, r1
  3a3ffc:	ebff9dfe 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4000:	e59f3418 	ldr	r3, [pc, #1048]	; 3a4420 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5c4>
  3a4004:	e59f1418 	ldr	r1, [pc, #1048]	; 3a4424 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5c8>
  3a4008:	e1a00004 	mov	r0, r4
  3a400c:	e08f9009 	add	r9, pc, r9
  3a4010:	e7952003 	ldr	r2, [r5, r3]
  3a4014:	e08f1001 	add	r1, pc, r1
  3a4018:	ebff9df7 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a401c:	e59f3404 	ldr	r3, [pc, #1028]	; 3a4428 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5cc>
  3a4020:	e59f2404 	ldr	r2, [pc, #1028]	; 3a442c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5d0>
  3a4024:	e1a00004 	mov	r0, r4
  3a4028:	e59f1400 	ldr	r1, [pc, #1024]	; 3a4430 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5d4>
  3a402c:	e58d200c 	str	r2, [sp, #12]
  3a4030:	e08f1001 	add	r1, pc, r1
  3a4034:	e7952003 	ldr	r2, [r5, r3]
  3a4038:	ebff9def 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a403c:	e59d300c 	ldr	r3, [sp, #12]
  3a4040:	e59f23ec 	ldr	r2, [pc, #1004]	; 3a4434 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5d8>
  3a4044:	e1a00004 	mov	r0, r4
  3a4048:	e08f3003 	add	r3, pc, r3
  3a404c:	e58d300c 	str	r3, [sp, #12]
  3a4050:	e59f33e0 	ldr	r3, [pc, #992]	; 3a4438 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5dc>
  3a4054:	e58d2010 	str	r2, [sp, #16]
  3a4058:	e59f13dc 	ldr	r1, [pc, #988]	; 3a443c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5e0>
  3a405c:	e7953003 	ldr	r3, [r5, r3]
  3a4060:	e59fc3d8 	ldr	ip, [pc, #984]	; 3a4440 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5e4>
  3a4064:	e08f1001 	add	r1, pc, r1
  3a4068:	e1a02003 	mov	r2, r3
  3a406c:	e58d3028 	str	r3, [sp, #40]
  3a4070:	e08fc00c 	add	ip, pc, ip
  3a4074:	e59f33c8 	ldr	r3, [pc, #968]	; 3a4444 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5e8>
  3a4078:	e58dc000 	str	ip, [sp]
  3a407c:	e58d3014 	str	r3, [sp, #20]
  3a4080:	ebff9ddd 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4084:	e59d3014 	ldr	r3, [sp, #20]
  3a4088:	e1a00004 	mov	r0, r4
  3a408c:	e59d2010 	ldr	r2, [sp, #16]
  3a4090:	e08f3003 	add	r3, pc, r3
  3a4094:	e58d3014 	str	r3, [sp, #20]
  3a4098:	e59f33a8 	ldr	r3, [pc, #936]	; 3a4448 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5ec>
  3a409c:	e08f2002 	add	r2, pc, r2
  3a40a0:	e58d2010 	str	r2, [sp, #16]
  3a40a4:	e59f23a0 	ldr	r2, [pc, #928]	; 3a444c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5f0>
  3a40a8:	e7953003 	ldr	r3, [r5, r3]
  3a40ac:	e59f139c 	ldr	r1, [pc, #924]	; 3a4450 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5f4>
  3a40b0:	e58d2018 	str	r2, [sp, #24]
  3a40b4:	e1a02003 	mov	r2, r3
  3a40b8:	e58d302c 	str	r3, [sp, #44]
  3a40bc:	e08f1001 	add	r1, pc, r1
  3a40c0:	e59f338c 	ldr	r3, [pc, #908]	; 3a4454 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5f8>
  3a40c4:	e58d301c 	str	r3, [sp, #28]
  3a40c8:	ebff9dcb 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a40cc:	e59d301c 	ldr	r3, [sp, #28]
  3a40d0:	e1a00004 	mov	r0, r4
  3a40d4:	e59d2018 	ldr	r2, [sp, #24]
  3a40d8:	e08f3003 	add	r3, pc, r3
  3a40dc:	e58d301c 	str	r3, [sp, #28]
  3a40e0:	e59f3370 	ldr	r3, [pc, #880]	; 3a4458 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x5fc>
  3a40e4:	e08f2002 	add	r2, pc, r2
  3a40e8:	e59f136c 	ldr	r1, [pc, #876]	; 3a445c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x600>
  3a40ec:	e58d2018 	str	r2, [sp, #24]
  3a40f0:	e08f1001 	add	r1, pc, r1
  3a40f4:	e7952003 	ldr	r2, [r5, r3]
  3a40f8:	ebff9e25 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a40fc:	e59f335c 	ldr	r3, [pc, #860]	; 3a4460 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x604>
  3a4100:	e59f235c 	ldr	r2, [pc, #860]	; 3a4464 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x608>
  3a4104:	e1a00004 	mov	r0, r4
  3a4108:	e59f1358 	ldr	r1, [pc, #856]	; 3a4468 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x60c>
  3a410c:	e58d2020 	str	r2, [sp, #32]
  3a4110:	e08f1001 	add	r1, pc, r1
  3a4114:	e7952003 	ldr	r2, [r5, r3]
  3a4118:	ebff9e1d 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a411c:	e59d3020 	ldr	r3, [sp, #32]
  3a4120:	e59f2344 	ldr	r2, [pc, #836]	; 3a446c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x610>
  3a4124:	e1a00004 	mov	r0, r4
  3a4128:	e08f3003 	add	r3, pc, r3
  3a412c:	e58d3020 	str	r3, [sp, #32]
  3a4130:	e59f3338 	ldr	r3, [pc, #824]	; 3a4470 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x614>
  3a4134:	e59f1338 	ldr	r1, [pc, #824]	; 3a4474 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x618>
  3a4138:	e58d2024 	str	r2, [sp, #36]
  3a413c:	e08f1001 	add	r1, pc, r1
  3a4140:	e7952003 	ldr	r2, [r5, r3]
  3a4144:	ebff9d79 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a4148:	e594303c 	ldr	r3, [r4, #60]
  3a414c:	e59d2024 	ldr	r2, [sp, #36]
  3a4150:	e1a00004 	mov	r0, r4
  3a4154:	e59f131c 	ldr	r1, [pc, #796]	; 3a4478 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x61c>
  3a4158:	e08f2002 	add	r2, pc, r2
  3a415c:	e58d2024 	str	r2, [sp, #36]
  3a4160:	e593301c 	ldr	r3, [r3, #28]
  3a4164:	e08f1001 	add	r1, pc, r1
  3a4168:	e584303c 	str	r3, [r4, #60]
  3a416c:	ebff9eab 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a4170:	e59f3304 	ldr	r3, [pc, #772]	; 3a447c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x620>
  3a4174:	e59f1304 	ldr	r1, [pc, #772]	; 3a4480 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x624>
  3a4178:	e1a00004 	mov	r0, r4
  3a417c:	e7952003 	ldr	r2, [r5, r3]
  3a4180:	e08f1001 	add	r1, pc, r1
  3a4184:	ebff9e02 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a4188:	e59f32f4 	ldr	r3, [pc, #756]	; 3a4484 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x628>
  3a418c:	e59f12f4 	ldr	r1, [pc, #756]	; 3a4488 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x62c>
  3a4190:	e1a00004 	mov	r0, r4
  3a4194:	e7952003 	ldr	r2, [r5, r3]
  3a4198:	e08f1001 	add	r1, pc, r1
  3a419c:	ebff9dfc 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a41a0:	e59f32e4 	ldr	r3, [pc, #740]	; 3a448c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x630>
  3a41a4:	e1a00004 	mov	r0, r4
  3a41a8:	e59d1004 	ldr	r1, [sp, #4]
  3a41ac:	e7952003 	ldr	r2, [r5, r3]
  3a41b0:	ebff9d91 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a41b4:	e59d1004 	ldr	r1, [sp, #4]
  3a41b8:	e1a00004 	mov	r0, r4
  3a41bc:	e1a02007 	mov	r2, r7
  3a41c0:	e1a03006 	mov	r3, r6
  3a41c4:	ebff9e58 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a41c8:	e59f32c0 	ldr	r3, [pc, #704]	; 3a4490 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x634>
  3a41cc:	e1a00004 	mov	r0, r4
  3a41d0:	e59d1008 	ldr	r1, [sp, #8]
  3a41d4:	e7952003 	ldr	r2, [r5, r3]
  3a41d8:	ebff9d87 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a41dc:	e1a03006 	mov	r3, r6
  3a41e0:	e1a00004 	mov	r0, r4
  3a41e4:	e59d1008 	ldr	r1, [sp, #8]
  3a41e8:	e1a02007 	mov	r2, r7
  3a41ec:	ebff9e4e 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a41f0:	e59d2028 	ldr	r2, [sp, #40]
  3a41f4:	e1a00004 	mov	r0, r4
  3a41f8:	e1a0100a 	mov	r1, sl
  3a41fc:	ebff9d7e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4200:	e1a03006 	mov	r3, r6
  3a4204:	e1a0100a 	mov	r1, sl
  3a4208:	e1a00004 	mov	r0, r4
  3a420c:	e1a0200b 	mov	r2, fp
  3a4210:	ebff9e45 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4214:	e59d202c 	ldr	r2, [sp, #44]
  3a4218:	e1a00004 	mov	r0, r4
  3a421c:	e1a01009 	mov	r1, r9
  3a4220:	ebff9d75 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4224:	e1a0200b 	mov	r2, fp
  3a4228:	e1a00004 	mov	r0, r4
  3a422c:	e1a01009 	mov	r1, r9
  3a4230:	e1a03006 	mov	r3, r6
  3a4234:	ebff9e3c 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4238:	e594303c 	ldr	r3, [r4, #60]
  3a423c:	e59f1250 	ldr	r1, [pc, #592]	; 3a4494 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x638>
  3a4240:	e1a00004 	mov	r0, r4
  3a4244:	e593301c 	ldr	r3, [r3, #28]
  3a4248:	e08f1001 	add	r1, pc, r1
  3a424c:	e584303c 	str	r3, [r4, #60]
  3a4250:	ebff9e72 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a4254:	e59f323c 	ldr	r3, [pc, #572]	; 3a4498 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x63c>
  3a4258:	e1a00004 	mov	r0, r4
  3a425c:	e59d100c 	ldr	r1, [sp, #12]
  3a4260:	e7952003 	ldr	r2, [r5, r3]
  3a4264:	ebff9d64 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4268:	e1a00004 	mov	r0, r4
  3a426c:	e59d100c 	ldr	r1, [sp, #12]
  3a4270:	e1a02007 	mov	r2, r7
  3a4274:	e1a03006 	mov	r3, r6
  3a4278:	ebff9e2b 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a427c:	e59f3218 	ldr	r3, [pc, #536]	; 3a449c <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x640>
  3a4280:	e59dc000 	ldr	ip, [sp]
  3a4284:	e1a00004 	mov	r0, r4
  3a4288:	e7952003 	ldr	r2, [r5, r3]
  3a428c:	e1a0100c 	mov	r1, ip
  3a4290:	ebff9d59 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4294:	e59dc000 	ldr	ip, [sp]
  3a4298:	e1a00004 	mov	r0, r4
  3a429c:	e1a02008 	mov	r2, r8
  3a42a0:	e1a0100c 	mov	r1, ip
  3a42a4:	e1a03006 	mov	r3, r6
  3a42a8:	ebff9e1f 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a42ac:	e59f31ec 	ldr	r3, [pc, #492]	; 3a44a0 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x644>
  3a42b0:	e1a00004 	mov	r0, r4
  3a42b4:	e59d1010 	ldr	r1, [sp, #16]
  3a42b8:	e7952003 	ldr	r2, [r5, r3]
  3a42bc:	ebff9d4e 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a42c0:	e1a00004 	mov	r0, r4
  3a42c4:	e59d1010 	ldr	r1, [sp, #16]
  3a42c8:	e1a02008 	mov	r2, r8
  3a42cc:	e1a03006 	mov	r3, r6
  3a42d0:	ebff9e15 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a42d4:	e59f31c8 	ldr	r3, [pc, #456]	; 3a44a4 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x648>
  3a42d8:	e1a00004 	mov	r0, r4
  3a42dc:	e59d1014 	ldr	r1, [sp, #20]
  3a42e0:	e7952003 	ldr	r2, [r5, r3]
  3a42e4:	ebff9d44 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a42e8:	e1a00004 	mov	r0, r4
  3a42ec:	e59d1014 	ldr	r1, [sp, #20]
  3a42f0:	e1a02007 	mov	r2, r7
  3a42f4:	e1a03006 	mov	r3, r6
  3a42f8:	ebff9e0b 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a42fc:	e59f31a4 	ldr	r3, [pc, #420]	; 3a44a8 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x64c>
  3a4300:	e1a00004 	mov	r0, r4
  3a4304:	e59d1018 	ldr	r1, [sp, #24]
  3a4308:	e7952003 	ldr	r2, [r5, r3]
  3a430c:	ebff9d3a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4310:	e1a00004 	mov	r0, r4
  3a4314:	e59d1018 	ldr	r1, [sp, #24]
  3a4318:	e1a02007 	mov	r2, r7
  3a431c:	e1a03006 	mov	r3, r6
  3a4320:	ebff9e01 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4324:	e59f3180 	ldr	r3, [pc, #384]	; 3a44ac <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x650>
  3a4328:	e1a00004 	mov	r0, r4
  3a432c:	e59d101c 	ldr	r1, [sp, #28]
  3a4330:	e7952003 	ldr	r2, [r5, r3]
  3a4334:	ebff9d30 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4338:	e1a00004 	mov	r0, r4
  3a433c:	e59d101c 	ldr	r1, [sp, #28]
  3a4340:	e1a02008 	mov	r2, r8
  3a4344:	e1a03006 	mov	r3, r6
  3a4348:	ebff9df7 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a434c:	e59f315c 	ldr	r3, [pc, #348]	; 3a44b0 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x654>
  3a4350:	e1a00004 	mov	r0, r4
  3a4354:	e59d1020 	ldr	r1, [sp, #32]
  3a4358:	e7952003 	ldr	r2, [r5, r3]
  3a435c:	ebff9d26 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4360:	e1a00004 	mov	r0, r4
  3a4364:	e59d1020 	ldr	r1, [sp, #32]
  3a4368:	e1a02007 	mov	r2, r7
  3a436c:	e1a03006 	mov	r3, r6
  3a4370:	ebff9ded 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a4374:	e59f3138 	ldr	r3, [pc, #312]	; 3a44b4 <_ZN12CameraDebugsC1EPN6glitch7IDeviceE+0x658>
  3a4378:	e1a00004 	mov	r0, r4
  3a437c:	e59d1024 	ldr	r1, [sp, #36]
  3a4380:	e7952003 	ldr	r2, [r5, r3]
  3a4384:	ebff9d1c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a4388:	e1a00004 	mov	r0, r4
  3a438c:	e1a03006 	mov	r3, r6
  3a4390:	e59d1024 	ldr	r1, [sp, #36]
  3a4394:	e1a02008 	mov	r2, r8
  3a4398:	ebff9de3 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a439c:	e594303c 	ldr	r3, [r4, #60]
  3a43a0:	e1a00004 	mov	r0, r4
  3a43a4:	e593301c 	ldr	r3, [r3, #28]
  3a43a8:	e584303c 	str	r3, [r4, #60]
  3a43ac:	e28dd034 	add	sp, sp, #52	; 0x34
  3a43b0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a43b4:	00ae162c 	.word	0x00ae162c
  3a43b8:	00003788 	.word	0x00003788
  3a43bc:	00987c40 	.word	0x00987c40
  3a43c0:	00987f58 	.word	0x00987f58
  3a43c4:	009875ec 	.word	0x009875ec
  3a43c8:	00003d5c 	.word	0x00003d5c
  3a43cc:	00987efc 	.word	0x00987efc
  3a43d0:	00a11b64 	.word	0x00a11b64
  3a43d4:	00003b04 	.word	0x00003b04
  3a43d8:	00987ef4 	.word	0x00987ef4
  3a43dc:	00987fec 	.word	0x00987fec
  3a43e0:	00987ef4 	.word	0x00987ef4
  3a43e4:	00987f04 	.word	0x00987f04
  3a43e8:	00987ee4 	.word	0x00987ee4
  3a43ec:	000030a0 	.word	0x000030a0
  3a43f0:	00987fe0 	.word	0x00987fe0
  3a43f4:	009d0590 	.word	0x009d0590
  3a43f8:	00002754 	.word	0x00002754
  3a43fc:	00987fb8 	.word	0x00987fb8
  3a4400:	00001f70 	.word	0x00001f70
  3a4404:	00987f84 	.word	0x00987f84
  3a4408:	00000bb0 	.word	0x00000bb0
  3a440c:	00987e78 	.word	0x00987e78
  3a4410:	00987f64 	.word	0x00987f64
  3a4414:	00002b4c 	.word	0x00002b4c
  3a4418:	00987e60 	.word	0x00987e60
  3a441c:	00987f58 	.word	0x00987f58
  3a4420:	000019bc 	.word	0x000019bc
  3a4424:	00987e58 	.word	0x00987e58
  3a4428:	0000359c 	.word	0x0000359c
  3a442c:	00987f3c 	.word	0x00987f3c
  3a4430:	00987e4c 	.word	0x00987e4c
  3a4434:	00987f08 	.word	0x00987f08
  3a4438:	00000fc0 	.word	0x00000fc0
  3a443c:	00987e28 	.word	0x00987e28
  3a4440:	00987f24 	.word	0x00987f24
  3a4444:	00987f30 	.word	0x00987f30
  3a4448:	00002660 	.word	0x00002660
  3a444c:	00987ef4 	.word	0x00987ef4
  3a4450:	00987ddc 	.word	0x00987ddc
  3a4454:	00987f0c 	.word	0x00987f0c
  3a4458:	00000bf0 	.word	0x00000bf0
  3a445c:	00987db4 	.word	0x00987db4
  3a4460:	000042f4 	.word	0x000042f4
  3a4464:	00987ed4 	.word	0x00987ed4
  3a4468:	00987da4 	.word	0x00987da4
  3a446c:	00987eb0 	.word	0x00987eb0
  3a4470:	000043f4 	.word	0x000043f4
  3a4474:	00987d8c 	.word	0x00987d8c
  3a4478:	00987d78 	.word	0x00987d78
  3a447c:	000044d8 	.word	0x000044d8
  3a4480:	00987d68 	.word	0x00987d68
  3a4484:	000022c4 	.word	0x000022c4
  3a4488:	00987d64 	.word	0x00987d64
  3a448c:	00002fe4 	.word	0x00002fe4
  3a4490:	00003ee0 	.word	0x00003ee0
  3a4494:	00987d30 	.word	0x00987d30
  3a4498:	00004880 	.word	0x00004880
  3a449c:	000007e0 	.word	0x000007e0
  3a44a0:	0000494c 	.word	0x0000494c
  3a44a4:	00003fe0 	.word	0x00003fe0
  3a44a8:	00001414 	.word	0x00001414
  3a44ac:	00002ea8 	.word	0x00002ea8
  3a44b0:	00001d04 	.word	0x00001d04
  3a44b4:	000025f8 	.word	0x000025f8
