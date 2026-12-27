/* _ZN12StoryManager9gameResetEbi
 * StoryManager::gameReset(bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30982
 * Address: 0x00460f40  Size: 0x598
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 30982
 * Status: analysis listing
 */

00460f40 <_ZN12StoryManager9gameResetEbi>:
  460f40:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  460f44:	e24dd024 	sub	sp, sp, #36	; 0x24
  460f48:	e1a09001 	mov	r9, r1
  460f4c:	e1a06000 	mov	r6, r0
  460f50:	e58d2010 	str	r2, [sp, #16]
  460f54:	ebffffd0 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  460f58:	e59f451c 	ldr	r4, [pc, #1308]	; 46147c <_ZN12StoryManager9gameResetEbi+0x53c>
  460f5c:	e08f4004 	add	r4, pc, r4
  460f60:	e5900004 	ldr	r0, [r0, #4]
  460f64:	eb05acf2 	bl	5cc334 <_ZN7Mission4idleEv>
  460f68:	e59f3510 	ldr	r3, [pc, #1296]	; 461480 <_ZN12StoryManager9gameResetEbi+0x540>
  460f6c:	e3a01000 	mov	r1, #0	; 0x0
  460f70:	e7940003 	ldr	r0, [r4, r3]
  460f74:	eb05f359 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  460f78:	e2505000 	subs	r5, r0, #0	; 0x0
  460f7c:	0a00002a 	beq	46102c <_ZN12StoryManager9gameResetEbi+0xec>
  460f80:	e59f34fc 	ldr	r3, [pc, #1276]	; 461484 <_ZN12StoryManager9gameResetEbi+0x544>
  460f84:	e59f84fc 	ldr	r8, [pc, #1276]	; 461488 <_ZN12StoryManager9gameResetEbi+0x548>
  460f88:	e59f74fc 	ldr	r7, [pc, #1276]	; 46148c <_ZN12StoryManager9gameResetEbi+0x54c>
  460f8c:	e59fa4fc 	ldr	sl, [pc, #1276]	; 461490 <_ZN12StoryManager9gameResetEbi+0x550>
  460f90:	e58d3014 	str	r3, [sp, #20]
  460f94:	ea000002 	b	460fa4 <_ZN12StoryManager9gameResetEbi+0x64>
  460f98:	e5955014 	ldr	r5, [r5, #20]
  460f9c:	e3550000 	cmp	r5, #0	; 0x0
  460fa0:	0a000021 	beq	46102c <_ZN12StoryManager9gameResetEbi+0xec>
  460fa4:	e595304c 	ldr	r3, [r5, #76]
  460fa8:	e5933010 	ldr	r3, [r3, #16]
  460fac:	e353000b 	cmp	r3, #11	; 0xb
  460fb0:	1afffff8 	bne	460f98 <_ZN12StoryManager9gameResetEbi+0x58>
  460fb4:	e1a00005 	mov	r0, r5
  460fb8:	e3a01000 	mov	r1, #0	; 0x0
  460fbc:	e3a02001 	mov	r2, #1	; 0x1
  460fc0:	ebfefd50 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  460fc4:	e794b008 	ldr	fp, [r4, r8]
  460fc8:	e59b3000 	ldr	r3, [fp]
  460fcc:	e3130001 	tst	r3, #1	; 0x1
  460fd0:	0a00010b 	beq	461404 <_ZN12StoryManager9gameResetEbi+0x4c4>
  460fd4:	e7942007 	ldr	r2, [r4, r7]
  460fd8:	e5b230fc 	ldr	r3, [r2, #252]!
  460fdc:	e1530002 	cmp	r3, r2
  460fe0:	0a000008 	beq	461008 <_ZN12StoryManager9gameResetEbi+0xc8>
  460fe4:	e5932008 	ldr	r2, [r3, #8]
  460fe8:	e593b000 	ldr	fp, [r3]
  460fec:	e1550002 	cmp	r5, r2
  460ff0:	0a0000fb 	beq	4613e4 <_ZN12StoryManager9gameResetEbi+0x4a4>
  460ff4:	e7942007 	ldr	r2, [r4, r7]
  460ff8:	e1a0300b 	mov	r3, fp
  460ffc:	e28220fc 	add	r2, r2, #252	; 0xfc
  461000:	e15b0002 	cmp	fp, r2
  461004:	1afffff6 	bne	460fe4 <_ZN12StoryManager9gameResetEbi+0xa4>
  461008:	e5953024 	ldr	r3, [r5, #36]
  46100c:	e3a01000 	mov	r1, #0	; 0x0
  461010:	e1a00003 	mov	r0, r3
  461014:	e5933000 	ldr	r3, [r3]
  461018:	e1a0e00f 	mov	lr, pc
  46101c:	e593f054 	ldr	pc, [r3, #84]
  461020:	e5955014 	ldr	r5, [r5, #20]
  461024:	e3550000 	cmp	r5, #0	; 0x0
  461028:	1affffdd 	bne	460fa4 <_ZN12StoryManager9gameResetEbi+0x64>
  46102c:	e59f7460 	ldr	r7, [pc, #1120]	; 461494 <_ZN12StoryManager9gameResetEbi+0x554>
  461030:	e3a08000 	mov	r8, #0	; 0x0
  461034:	e7943007 	ldr	r3, [r4, r7]
  461038:	e5935000 	ldr	r5, [r3]
  46103c:	e1a00005 	mov	r0, r5
  461040:	e5953000 	ldr	r3, [r5]
  461044:	e1a0e00f 	mov	lr, pc
  461048:	e593f090 	ldr	pc, [r3, #144]
  46104c:	e1a01000 	mov	r1, r0
  461050:	e1a00005 	mov	r0, r5
  461054:	eb04cbe3 	bl	593fe8 <_ZN9Character9setHealthEi>
  461058:	e1a00005 	mov	r0, r5
  46105c:	e1a01008 	mov	r1, r8
  461060:	eb015040 	bl	4b5168 <_ZN6Player7setCashEi>
  461064:	e1a00005 	mov	r0, r5
  461068:	e1a01008 	mov	r1, r8
  46106c:	eb015115 	bl	4b54c8 <_ZN6Player8setArmorEi>
  461070:	e585860c 	str	r8, [r5, #1548]
  461074:	e3a02001 	mov	r2, #1	; 0x1
  461078:	e1a00005 	mov	r0, r5
  46107c:	e1a01008 	mov	r1, r8
  461080:	eb015a29 	bl	4b792c <_ZN6Player8setLevelEib>
  461084:	e1a00005 	mov	r0, r5
  461088:	e1a01008 	mov	r1, r8
  46108c:	eb015993 	bl	4b76e0 <_ZN6Player13setReputationEi>
  461090:	e1a00005 	mov	r0, r5
  461094:	eb015fd5 	bl	4b8ff0 <_ZN6Player18resetRentedVehicleEv>
  461098:	e59f33f8 	ldr	r3, [pc, #1016]	; 461498 <_ZN12StoryManager9gameResetEbi+0x558>
  46109c:	e7945003 	ldr	r5, [r4, r3]
  4610a0:	e5958000 	ldr	r8, [r5]
  4610a4:	e3580000 	cmp	r8, #0	; 0x0
  4610a8:	0a0000e9 	beq	461454 <_ZN12StoryManager9gameResetEbi+0x514>
  4610ac:	e1a00008 	mov	r0, r8
  4610b0:	e3a01000 	mov	r1, #0	; 0x0
  4610b4:	ebffc122 	bl	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  4610b8:	e59f33dc 	ldr	r3, [pc, #988]	; 46149c <_ZN12StoryManager9gameResetEbi+0x55c>
  4610bc:	e3a05000 	mov	r5, #0	; 0x0
  4610c0:	e59fa3d8 	ldr	sl, [pc, #984]	; 4614a0 <_ZN12StoryManager9gameResetEbi+0x560>
  4610c4:	e7943003 	ldr	r3, [r4, r3]
  4610c8:	e5c35000 	strb	r5, [r3]
  4610cc:	ebfcbf54 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4610d0:	e7943007 	ldr	r3, [r4, r7]
  4610d4:	e5933000 	ldr	r3, [r3]
  4610d8:	e5931700 	ldr	r1, [r3, #1792]
  4610dc:	ebffa8d5 	bl	44b438 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  4610e0:	e59f33bc 	ldr	r3, [pc, #956]	; 4614a4 <_ZN12StoryManager9gameResetEbi+0x564>
  4610e4:	e794000a 	ldr	r0, [r4, sl]
  4610e8:	e7941003 	ldr	r1, [r4, r3]
  4610ec:	e59f33b4 	ldr	r3, [pc, #948]	; 4614a8 <_ZN12StoryManager9gameResetEbi+0x568>
  4610f0:	e5c15000 	strb	r5, [r1]
  4610f4:	e7942003 	ldr	r2, [r4, r3]
  4610f8:	e59f33ac 	ldr	r3, [pc, #940]	; 4614ac <_ZN12StoryManager9gameResetEbi+0x56c>
  4610fc:	e5c25000 	strb	r5, [r2]
  461100:	e7943003 	ldr	r3, [r4, r3]
  461104:	e5c35000 	strb	r5, [r3]
  461108:	ebfffd8b 	bl	46073c <_ZN18AchievementManager19resetNumMissionStatEv>
  46110c:	e5968004 	ldr	r8, [r6, #4]
  461110:	e1a00008 	mov	r0, r8
  461114:	ebfcbe24 	bl	3909ac <_ZN7Mission6decodeEv>
  461118:	e1a00008 	mov	r0, r8
  46111c:	e588502c 	str	r5, [r8, #44]
  461120:	ebffd1d4 	bl	455878 <_ZN7Mission6encodeEv>
  461124:	e5968004 	ldr	r8, [r6, #4]
  461128:	e1a00008 	mov	r0, r8
  46112c:	ebfcbe1e 	bl	3909ac <_ZN7Mission6decodeEv>
  461130:	e5885034 	str	r5, [r8, #52]
  461134:	e1a00008 	mov	r0, r8
  461138:	e3a05000 	mov	r5, #0	; 0x0
  46113c:	ebffd1cd 	bl	455878 <_ZN7Mission6encodeEv>
  461140:	e5968008 	ldr	r8, [r6, #8]
  461144:	e598102c 	ldr	r1, [r8, #44]
  461148:	e5980030 	ldr	r0, [r8, #48]
  46114c:	ebfc80f7 	bl	381530 <__aeabi_idiv>
  461150:	e5983028 	ldr	r3, [r8, #40]
  461154:	e1500003 	cmp	r0, r3
  461158:	15880028 	strne	r0, [r8, #40]
  46115c:	e1a00008 	mov	r0, r8
  461160:	e5885028 	str	r5, [r8, #40]
  461164:	ebffd8a1 	bl	4573f0 <_ZN4Race6encodeEv>
  461168:	e59f3340 	ldr	r3, [pc, #832]	; 4614b0 <_ZN12StoryManager9gameResetEbi+0x570>
  46116c:	e28d8018 	add	r8, sp, #24	; 0x18
  461170:	e7940003 	ldr	r0, [r4, r3]
  461174:	e59f3338 	ldr	r3, [pc, #824]	; 4614b4 <_ZN12StoryManager9gameResetEbi+0x574>
  461178:	e5c05000 	strb	r5, [r0]
  46117c:	e7941003 	ldr	r1, [r4, r3]
  461180:	e59f3330 	ldr	r3, [pc, #816]	; 4614b8 <_ZN12StoryManager9gameResetEbi+0x578>
  461184:	e5c15000 	strb	r5, [r1]
  461188:	e7942003 	ldr	r2, [r4, r3]
  46118c:	e59f3328 	ldr	r3, [pc, #808]	; 4614bc <_ZN12StoryManager9gameResetEbi+0x57c>
  461190:	e5c25000 	strb	r5, [r2]
  461194:	e7943003 	ldr	r3, [r4, r3]
  461198:	e5c35000 	strb	r5, [r3]
  46119c:	ebfcbe9f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4611a0:	e1a01005 	mov	r1, r5
  4611a4:	e3a02e17 	mov	r2, #368	; 0x170
  4611a8:	e2800e5a 	add	r0, r0, #1440	; 0x5a0
  4611ac:	e280000c 	add	r0, r0, #12	; 0xc
  4611b0:	ebfc3e6e 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4611b4:	ebfcbe99 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4611b8:	e1a01009 	mov	r1, r9
  4611bc:	e59d2010 	ldr	r2, [sp, #16]
  4611c0:	eb03d06c 	bl	555378 <_ZN13ScriptManager17resetStoryScriptsEbi>
  4611c4:	eb0280f6 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4611c8:	e7947007 	ldr	r7, [r4, r7]
  4611cc:	e3a03000 	mov	r3, #0	; 0x0
  4611d0:	e1a01005 	mov	r1, r5
  4611d4:	e58d5000 	str	r5, [sp]
  4611d8:	e5972000 	ldr	r2, [r7]
  4611dc:	eb028437 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  4611e0:	eb0280ef 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4611e4:	e1a01005 	mov	r1, r5
  4611e8:	eb028ad9 	bl	503d54 <_ZN13CameraManager22setCinematicCameraNodeEPN6glitch5scene16ICameraSceneNodeE>
  4611ec:	e59f22cc 	ldr	r2, [pc, #716]	; 4614c0 <_ZN12StoryManager9gameResetEbi+0x580>
  4611f0:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  4611f4:	e34f3fff 	movt	r3, #65535	; 0xffff
  4611f8:	e7942002 	ldr	r2, [r4, r2]
  4611fc:	e5823000 	str	r3, [r2]
  461200:	e5960004 	ldr	r0, [r6, #4]
  461204:	eb05af31 	bl	5cced0 <_ZN7Mission15getMissionMasksEv>
  461208:	e1a03000 	mov	r3, r0
  46120c:	e1a02000 	mov	r2, r0
  461210:	e1a00008 	mov	r0, r8
  461214:	e4835004 	str	r5, [r3], #4
  461218:	e2833004 	add	r3, r3, #4	; 0x4
  46121c:	e5825004 	str	r5, [r2, #4]
  461220:	e4835004 	str	r5, [r3], #4
  461224:	e4835004 	str	r5, [r3], #4
  461228:	e4835004 	str	r5, [r3], #4
  46122c:	e4835004 	str	r5, [r3], #4
  461230:	e4835004 	str	r5, [r3], #4
  461234:	e5835000 	str	r5, [r3]
  461238:	ebffd8b0 	bl	457500 <_ZN8SaveGameC1Ev>
  46123c:	e1a00008 	mov	r0, r8
  461240:	ebffeddf 	bl	45c9c4 <_ZN8SaveGame13MiniSaveEraseEv>
  461244:	ebfca62b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  461248:	ebff0598 	bl	4228b0 <_ZN11CHudManager12hideMinisaveEv>
  46124c:	e794000a 	ldr	r0, [r4, sl]
  461250:	ebfffaae 	bl	45fd10 <_ZN18AchievementManager5resetEv>
  461254:	ebffff10 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  461258:	eb000ae1 	bl	463de4 <_ZNK12StoryManager17LockAllSafeHousesEv>
  46125c:	e5973000 	ldr	r3, [r7]
  461260:	e593367c 	ldr	r3, [r3, #1660]
  461264:	e1530005 	cmp	r3, r5
  461268:	ba000076 	blt	461448 <_ZN12StoryManager9gameResetEbi+0x508>
  46126c:	e59f7250 	ldr	r7, [pc, #592]	; 4614c4 <_ZN12StoryManager9gameResetEbi+0x584>
  461270:	e7943007 	ldr	r3, [r4, r7]
  461274:	e5932004 	ldr	r2, [r3, #4]
  461278:	e5933000 	ldr	r3, [r3]
  46127c:	e0632002 	rsb	r2, r3, r2
  461280:	e1b02122 	lsrs	r2, r2, #2
  461284:	0a00000e 	beq	4612c4 <_ZN12StoryManager9gameResetEbi+0x384>
  461288:	e3a02000 	mov	r2, #0	; 0x0
  46128c:	e1a05002 	mov	r5, r2
  461290:	e1a0a002 	mov	sl, r2
  461294:	e7936102 	ldr	r6, [r3, r2, lsl #2]
  461298:	e2855001 	add	r5, r5, #1	; 0x1
  46129c:	e1a00006 	mov	r0, r6
  4612a0:	eb00a93d 	bl	48b79c <_ZN4Item6unlockEv>
  4612a4:	e7943007 	ldr	r3, [r4, r7]
  4612a8:	e5c6a09c 	strb	sl, [r6, #156]
  4612ac:	e1a02005 	mov	r2, r5
  4612b0:	e5931004 	ldr	r1, [r3, #4]
  4612b4:	e5933000 	ldr	r3, [r3]
  4612b8:	e0631001 	rsb	r1, r3, r1
  4612bc:	e1550141 	cmp	r5, r1, asr #2
  4612c0:	3afffff3 	bcc	461294 <_ZN12StoryManager9gameResetEbi+0x354>
  4612c4:	e59f71fc 	ldr	r7, [pc, #508]	; 4614c8 <_ZN12StoryManager9gameResetEbi+0x588>
  4612c8:	e7943007 	ldr	r3, [r4, r7]
  4612cc:	e5932004 	ldr	r2, [r3, #4]
  4612d0:	e5933000 	ldr	r3, [r3]
  4612d4:	e0632002 	rsb	r2, r3, r2
  4612d8:	e1b02122 	lsrs	r2, r2, #2
  4612dc:	0a00000e 	beq	46131c <_ZN12StoryManager9gameResetEbi+0x3dc>
  4612e0:	e3a02000 	mov	r2, #0	; 0x0
  4612e4:	e1a05002 	mov	r5, r2
  4612e8:	e1a0a002 	mov	sl, r2
  4612ec:	e7936102 	ldr	r6, [r3, r2, lsl #2]
  4612f0:	e2855001 	add	r5, r5, #1	; 0x1
  4612f4:	e1a00006 	mov	r0, r6
  4612f8:	eb00a927 	bl	48b79c <_ZN4Item6unlockEv>
  4612fc:	e7943007 	ldr	r3, [r4, r7]
  461300:	e5c6a09c 	strb	sl, [r6, #156]
  461304:	e1a02005 	mov	r2, r5
  461308:	e5931004 	ldr	r1, [r3, #4]
  46130c:	e5933000 	ldr	r3, [r3]
  461310:	e0631001 	rsb	r1, r3, r1
  461314:	e1550141 	cmp	r5, r1, asr #2
  461318:	3afffff3 	bcc	4612ec <_ZN12StoryManager9gameResetEbi+0x3ac>
  46131c:	e59f71a8 	ldr	r7, [pc, #424]	; 4614cc <_ZN12StoryManager9gameResetEbi+0x58c>
  461320:	e7943007 	ldr	r3, [r4, r7]
  461324:	e5932004 	ldr	r2, [r3, #4]
  461328:	e5933000 	ldr	r3, [r3]
  46132c:	e0632002 	rsb	r2, r3, r2
  461330:	e1b02122 	lsrs	r2, r2, #2
  461334:	0a000010 	beq	46137c <_ZN12StoryManager9gameResetEbi+0x43c>
  461338:	e3a02000 	mov	r2, #0	; 0x0
  46133c:	e1a05002 	mov	r5, r2
  461340:	e1a0a002 	mov	sl, r2
  461344:	e7936102 	ldr	r6, [r3, r2, lsl #2]
  461348:	e2855001 	add	r5, r5, #1	; 0x1
  46134c:	e1a00006 	mov	r0, r6
  461350:	e5963000 	ldr	r3, [r6]
  461354:	e1a0e00f 	mov	lr, pc
  461358:	e593f010 	ldr	pc, [r3, #16]
  46135c:	e7943007 	ldr	r3, [r4, r7]
  461360:	e5c6a0fc 	strb	sl, [r6, #252]
  461364:	e1a02005 	mov	r2, r5
  461368:	e5931004 	ldr	r1, [r3, #4]
  46136c:	e5933000 	ldr	r3, [r3]
  461370:	e0631001 	rsb	r1, r3, r1
  461374:	e1550141 	cmp	r5, r1, asr #2
  461378:	3afffff1 	bcc	461344 <_ZN12StoryManager9gameResetEbi+0x404>
  46137c:	e59f714c 	ldr	r7, [pc, #332]	; 4614d0 <_ZN12StoryManager9gameResetEbi+0x590>
  461380:	e7943007 	ldr	r3, [r4, r7]
  461384:	e5932004 	ldr	r2, [r3, #4]
  461388:	e5933000 	ldr	r3, [r3]
  46138c:	e0632002 	rsb	r2, r3, r2
  461390:	e1b02122 	lsrs	r2, r2, #2
  461394:	0a00000e 	beq	4613d4 <_ZN12StoryManager9gameResetEbi+0x494>
  461398:	e3a02000 	mov	r2, #0	; 0x0
  46139c:	e1a05002 	mov	r5, r2
  4613a0:	e1a0a002 	mov	sl, r2
  4613a4:	e7936102 	ldr	r6, [r3, r2, lsl #2]
  4613a8:	e2855001 	add	r5, r5, #1	; 0x1
  4613ac:	e1a00006 	mov	r0, r6
  4613b0:	eb00a8f9 	bl	48b79c <_ZN4Item6unlockEv>
  4613b4:	e7943007 	ldr	r3, [r4, r7]
  4613b8:	e5c6a09c 	strb	sl, [r6, #156]
  4613bc:	e1a02005 	mov	r2, r5
  4613c0:	e5931004 	ldr	r1, [r3, #4]
  4613c4:	e5933000 	ldr	r3, [r3]
  4613c8:	e0631001 	rsb	r1, r3, r1
  4613cc:	e1550141 	cmp	r5, r1, asr #2
  4613d0:	3afffff3 	bcc	4613a4 <_ZN12StoryManager9gameResetEbi+0x464>
  4613d4:	e1a00008 	mov	r0, r8
  4613d8:	ebffd863 	bl	45756c <_ZN8SaveGameD1Ev>
  4613dc:	e28dd024 	add	sp, sp, #36	; 0x24
  4613e0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4613e4:	e1a00003 	mov	r0, r3
  4613e8:	e58d300c 	str	r3, [sp, #12]
  4613ec:	eb1f6811 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  4613f0:	e59d300c 	ldr	r3, [sp, #12]
  4613f4:	e3a01000 	mov	r1, #0	; 0x0
  4613f8:	e1a00003 	mov	r0, r3
  4613fc:	ebfcabdf 	bl	38c380 <_Z10CustomFreePvi>
  461400:	eafffefb 	b	460ff4 <_ZN12StoryManager9gameResetEbi+0xb4>
  461404:	e1a0000b 	mov	r0, fp
  461408:	ebfc3eaa 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  46140c:	e3500000 	cmp	r0, #0	; 0x0
  461410:	0afffeef 	beq	460fd4 <_ZN12StoryManager9gameResetEbi+0x94>
  461414:	e7943007 	ldr	r3, [r4, r7]
  461418:	e1a00003 	mov	r0, r3
  46141c:	e58d300c 	str	r3, [sp, #12]
  461420:	eb056308 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  461424:	e1a0000b 	mov	r0, fp
  461428:	ebfc3f50 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  46142c:	e59d300c 	ldr	r3, [sp, #12]
  461430:	e794100a 	ldr	r1, [r4, sl]
  461434:	e1a00003 	mov	r0, r3
  461438:	e59d3014 	ldr	r3, [sp, #20]
  46143c:	e7942003 	ldr	r2, [r4, r3]
  461440:	ebfc3d76 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  461444:	eafffee2 	b	460fd4 <_ZN12StoryManager9gameResetEbi+0x94>
  461448:	e1a00006 	mov	r0, r6
  46144c:	eb000021 	bl	4614d8 <_ZN12StoryManager26UnlockSpecialLevelFeaturesEv>
  461450:	eaffff85 	b	46126c <_ZN12StoryManager9gameResetEbi+0x32c>
  461454:	e59f1078 	ldr	r1, [pc, #120]	; 4614d4 <_ZN12StoryManager9gameResetEbi+0x594>
  461458:	e3a02085 	mov	r2, #133	; 0x85
  46145c:	e3a03001 	mov	r3, #1	; 0x1
  461460:	e3a00080 	mov	r0, #128	; 0x80
  461464:	e08f1001 	add	r1, pc, r1
  461468:	ebfcab8f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46146c:	e1a08000 	mov	r8, r0
  461470:	ebffbe86 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  461474:	e5858000 	str	r8, [r5]
  461478:	eaffff0b 	b	4610ac <_ZN12StoryManager9gameResetEbi+0x16c>
  46147c:	00a24548 	.word	0x00a24548
  461480:	00003600 	.word	0x00003600
  461484:	00001838 	.word	0x00001838
  461488:	00000fd4 	.word	0x00000fd4
  46148c:	00002a7c 	.word	0x00002a7c
  461490:	00003998 	.word	0x00003998
  461494:	00003748 	.word	0x00003748
  461498:	00002c54 	.word	0x00002c54
  46149c:	00002c14 	.word	0x00002c14
  4614a0:	00001670 	.word	0x00001670
  4614a4:	000049c0 	.word	0x000049c0
  4614a8:	00004aa0 	.word	0x00004aa0
  4614ac:	000042a4 	.word	0x000042a4
  4614b0:	00003dfc 	.word	0x00003dfc
  4614b4:	00000968 	.word	0x00000968
  4614b8:	00002100 	.word	0x00002100
  4614bc:	00001d1c 	.word	0x00001d1c
  4614c0:	00002834 	.word	0x00002834
  4614c4:	00001480 	.word	0x00001480
  4614c8:	000045dc 	.word	0x000045dc
  4614cc:	00003130 	.word	0x00003130
  4614d0:	000005a4 	.word	0x000005a4
  4614d4:	008c8b00 	.word	0x008c8b00
