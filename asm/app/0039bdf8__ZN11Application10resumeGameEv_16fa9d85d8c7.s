/* _ZN11Application10resumeGameEv
 * Application::resumeGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3889
 * Address: 0x0039bdf8  Size: 0x2150
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 3889
 * Status: analysis listing
 */

0039bdf8 <_ZN11Application10resumeGameEv>:
  39bdf8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  39bdfc:	e59f4138 	ldr	r4, [pc, #312]	; 39bf3c <_ZN11Application10resumeGameEv+0x144>
  39be00:	e59f6138 	ldr	r6, [pc, #312]	; 39bf40 <_ZN11Application10resumeGameEv+0x148>
  39be04:	e24dde56 	sub	sp, sp, #1376	; 0x560
  39be08:	e08f4004 	add	r4, pc, r4
  39be0c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  39be10:	e1a05000 	mov	r5, r0
  39be14:	e7943006 	ldr	r3, [r4, r6]
  39be18:	e5d33000 	ldrb	r3, [r3]
  39be1c:	e3530000 	cmp	r3, #0	; 0x0
  39be20:	0a000004 	beq	39be38 <_ZN11Application10resumeGameEv+0x40>
  39be24:	e59f3118 	ldr	r3, [pc, #280]	; 39bf44 <_ZN11Application10resumeGameEv+0x14c>
  39be28:	e7943003 	ldr	r3, [r4, r3]
  39be2c:	e5d33000 	ldrb	r3, [r3]
  39be30:	e3530000 	cmp	r3, #0	; 0x0
  39be34:	0a000002 	beq	39be44 <_ZN11Application10resumeGameEv+0x4c>
  39be38:	e28ddf5b 	add	sp, sp, #364	; 0x16c
  39be3c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  39be40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  39be44:	eb069f0c 	bl	543a7c <_ZN12SoundManager23signalBackFromInterruptEv>
  39be48:	ebffd423 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39be4c:	eb016823 	bl	3f5ee0 <_ZN12StateMachine7isStateI9GS3DStuffEEbv>
  39be50:	e3500000 	cmp	r0, #0	; 0x0
  39be54:	1a0003aa 	bne	39cd04 <_ZN11Application10resumeGameEv+0xf0c>
  39be58:	e3073abc 	movw	r3, #31420	; 0x7abc
  39be5c:	e3403001 	movt	r3, #1	; 0x1
  39be60:	e7953003 	ldr	r3, [r5, r3]
  39be64:	e593301c 	ldr	r3, [r3, #28]
  39be68:	e1a00003 	mov	r0, r3
  39be6c:	e5933000 	ldr	r3, [r3]
  39be70:	e1a0e00f 	mov	lr, pc
  39be74:	e593f00c 	ldr	pc, [r3, #12]
  39be78:	e59f10c8 	ldr	r1, [pc, #200]	; 39bf48 <_ZN11Application10resumeGameEv+0x150>
  39be7c:	e794c006 	ldr	ip, [r4, r6]
  39be80:	e3072b08 	movw	r2, #31496	; 0x7b08
  39be84:	e59fe0c0 	ldr	lr, [pc, #192]	; 39bf4c <_ZN11Application10resumeGameEv+0x154>
  39be88:	e3402001 	movt	r2, #1	; 0x1
  39be8c:	e7946001 	ldr	r6, [r4, r1]
  39be90:	e3a03000 	mov	r3, #0	; 0x0
  39be94:	e59f10b4 	ldr	r1, [pc, #180]	; 39bf50 <_ZN11Application10resumeGameEv+0x158>
  39be98:	e794e00e 	ldr	lr, [r4, lr]
  39be9c:	e7941001 	ldr	r1, [r4, r1]
  39bea0:	e2400001 	sub	r0, r0, #1	; 0x1
  39bea4:	e7850002 	str	r0, [r5, r2]
  39bea8:	e3a02001 	mov	r2, #1	; 0x1
  39beac:	e5ce3000 	strb	r3, [lr]
  39beb0:	e5c62000 	strb	r2, [r6]
  39beb4:	e5cc3000 	strb	r3, [ip]
  39beb8:	e5813000 	str	r3, [r1]
  39bebc:	ebffd357 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39bec0:	eb06ea91 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  39bec4:	e3500000 	cmp	r0, #0	; 0x0
  39bec8:	0a0003a8 	beq	39cd70 <_ZN11Application10resumeGameEv+0xf78>
  39becc:	ebffd353 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39bed0:	e3a07001 	mov	r7, #1	; 0x1
  39bed4:	eb06ea8c 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  39bed8:	ebffd350 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39bedc:	eb06fcad 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  39bee0:	ebffd34e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39bee4:	eb06e520 	bl	55536c <_ZN13ScriptManager6resumeEv>
  39bee8:	ebffd3fb 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39beec:	e1a06000 	mov	r6, r0
  39bef0:	e2800010 	add	r0, r0, #16	; 0x10
  39bef4:	eb0167b5 	bl	3f5dd0 <_ZNKSt6vectorIP9StateBase13GameAllocatorIS1_EE4sizeEv>
  39bef8:	e3500000 	cmp	r0, #0	; 0x0
  39befc:	0a00001e 	beq	39bf7c <_ZN11Application10resumeGameEv+0x184>
  39bf00:	e5963014 	ldr	r3, [r6, #20]
  39bf04:	e5133004 	ldr	r3, [r3, #-4]
  39bf08:	e3530000 	cmp	r3, #0	; 0x0
  39bf0c:	0a00001a 	beq	39bf7c <_ZN11Application10resumeGameEv+0x184>
  39bf10:	e1a00003 	mov	r0, r3
  39bf14:	e5933000 	ldr	r3, [r3]
  39bf18:	e1a0e00f 	mov	lr, pc
  39bf1c:	e593f008 	ldr	pc, [r3, #8]
  39bf20:	e3500000 	cmp	r0, #0	; 0x0
  39bf24:	0a000014 	beq	39bf7c <_ZN11Application10resumeGameEv+0x184>
  39bf28:	e59f2024 	ldr	r2, [pc, #36]	; 39bf54 <_ZN11Application10resumeGameEv+0x15c>
  39bf2c:	e7943002 	ldr	r3, [r4, r2]
  39bf30:	e1500003 	cmp	r0, r3
  39bf34:	1a00000d 	bne	39bf70 <_ZN11Application10resumeGameEv+0x178>
  39bf38:	ea000018 	b	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39bf3c:	00ae969c 	.word	0x00ae969c
  39bf40:	0000121c 	.word	0x0000121c
  39bf44:	000048d4 	.word	0x000048d4
  39bf48:	00001d84 	.word	0x00001d84
  39bf4c:	00001dfc 	.word	0x00001dfc
  39bf50:	000013a0 	.word	0x000013a0
  39bf54:	00000abc 	.word	0x00000abc
  39bf58:	00001a4c 	.word	0x00001a4c
  39bf5c:	00002c18 	.word	0x00002c18
  39bf60:	00003ea4 	.word	0x00003ea4
  39bf64:	e7943002 	ldr	r3, [r4, r2]
  39bf68:	e1500003 	cmp	r0, r3
  39bf6c:	0a00000b 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39bf70:	e5900004 	ldr	r0, [r0, #4]
  39bf74:	e3500000 	cmp	r0, #0	; 0x0
  39bf78:	1afffff9 	bne	39bf64 <_ZN11Application10resumeGameEv+0x16c>
  39bf7c:	ebffd3d6 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39bf80:	ebffd3cf 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39bf84:	eb01a593 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  39bf88:	e3500000 	cmp	r0, #0	; 0x0
  39bf8c:	0a000761 	beq	39dd18 <_ZN11Application10resumeGameEv+0x1f20>
  39bf90:	ebffd3d1 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39bf94:	ebffd3ca 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39bf98:	eb01a58e 	bl	4055d8 <_ZN3glf11DynamicCastI6GSMain9StateBaseEEPT_PT0_>
  39bf9c:	eb00a9a9 	bl	3c6648 <_ZN6GSMain17playMainMenuMusicEv>
  39bfa0:	ebffd3cd 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39bfa4:	e1a06000 	mov	r6, r0
  39bfa8:	e2800010 	add	r0, r0, #16	; 0x10
  39bfac:	eb016787 	bl	3f5dd0 <_ZNKSt6vectorIP9StateBase13GameAllocatorIS1_EE4sizeEv>
  39bfb0:	e3500000 	cmp	r0, #0	; 0x0
  39bfb4:	15963014 	ldrne	r3, [r6, #20]
  39bfb8:	15130004 	ldrne	r0, [r3, #-4]
  39bfbc:	eb01a56a 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  39bfc0:	e3500000 	cmp	r0, #0	; 0x0
  39bfc4:	0a000002 	beq	39bfd4 <_ZN11Application10resumeGameEv+0x1dc>
  39bfc8:	ebffd3c3 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39bfcc:	eb016807 	bl	3f5ff0 <_ZN12StateMachine9getStateTI12GSInGameMenuEEPT_v>
  39bfd0:	eb009c06 	bl	3c2ff0 <_ZN12GSInGameMenu12playIgmMusicEv>
  39bfd4:	e51f3084 	ldr	r3, [pc, #-132]	; 39bf58 <_ZN11Application10resumeGameEv+0x160>
  39bfd8:	e3a06001 	mov	r6, #1	; 0x1
  39bfdc:	e1a00005 	mov	r0, r5
  39bfe0:	e1a01006 	mov	r1, r6
  39bfe4:	e7943003 	ldr	r3, [r4, r3]
  39bfe8:	e5c36000 	strb	r6, [r3]
  39bfec:	ebff6616 	bl	37584c <_ZN3glf3App16GetDisplayStatusEi>
  39bff0:	e2507000 	subs	r7, r0, #0	; 0x0
  39bff4:	0a000366 	beq	39cd94 <_ZN11Application10resumeGameEv+0xf9c>
  39bff8:	e3570002 	cmp	r7, #2	; 0x2
  39bffc:	0a0006b6 	beq	39dadc <_ZN11Application10resumeGameEv+0x1ce4>
  39c000:	e51f50ac 	ldr	r5, [pc, #-172]	; 39bf5c <_ZN11Application10resumeGameEv+0x164>
  39c004:	ebffd2dc 	bl	390b7c <_ZN8Tracking11getInstanceEv>
  39c008:	eb030537 	bl	45d4ec <_ZN8Tracking12loadAndApplyEv>
  39c00c:	ebffbadb 	bl	38ab80 <_ZN11Application7getTimeEv>
  39c010:	e7942005 	ldr	r2, [r4, r5]
  39c014:	e5923000 	ldr	r3, [r2]
  39c018:	e2833001 	add	r3, r3, #1	; 0x1
  39c01c:	e5823000 	str	r3, [r2]
  39c020:	e3530001 	cmp	r3, #1	; 0x1
  39c024:	0a000356 	beq	39cd84 <_ZN11Application10resumeGameEv+0xf8c>
  39c028:	e51f30d0 	ldr	r3, [pc, #-208]	; 39bf60 <_ZN11Application10resumeGameEv+0x168>
  39c02c:	ee050a10 	fmsr	s10, r0
  39c030:	eeb86b45 	fuitod	d6, s10
  39c034:	e7943003 	ldr	r3, [r4, r3]
  39c038:	ed937b00 	vldr	d7, [r3]
  39c03c:	eeb46bc7 	fcmped	d6, d7
  39c040:	eef1fa10 	fmstat
  39c044:	da00034e 	ble	39cd84 <_ZN11Application10resumeGameEv+0xf8c>
  39c048:	ee367b47 	fsubd	d7, d6, d7
  39c04c:	ed9f5bed 	vldr	d5, [pc, #948]	; 39c408 <_ZN11Application10resumeGameEv+0x610>
  39c050:	ee876b05 	fdivd	d6, d7, d5
  39c054:	eeb67b00 	fconstd	d7, #96
  39c058:	ee365b07 	faddd	d5, d6, d7
  39c05c:	ec510b15 	vmov	r0, r1, d5
  39c060:	ebff545d 	bl	3711dc <_ZN3glf11GlobalsBaseD1Ev-0x36c>
  39c064:	e1cd01f8 	strd	r0, [sp, #24]
  39c068:	e59f33a8 	ldr	r3, [pc, #936]	; 39c418 <_ZN11Application10resumeGameEv+0x620>
  39c06c:	e58d300c 	str	r3, [sp, #12]
  39c070:	e7943003 	ldr	r3, [r4, r3]
  39c074:	e5d33000 	ldrb	r3, [r3]
  39c078:	e3530000 	cmp	r3, #0	; 0x0
  39c07c:	0a00034b 	beq	39cdb0 <_ZN11Application10resumeGameEv+0xfb8>
  39c080:	e28d2048 	add	r2, sp, #72	; 0x48
  39c084:	e58d2008 	str	r2, [sp, #8]
  39c088:	e2423004 	sub	r3, r2, #4	; 0x4
  39c08c:	e58d3014 	str	r3, [sp, #20]
  39c090:	e59f3384 	ldr	r3, [pc, #900]	; 39c41c <_ZN11Application10resumeGameEv+0x624>
  39c094:	e305218c 	movw	r2, #20876	; 0x518c
  39c098:	e7943003 	ldr	r3, [r4, r3]
  39c09c:	e5d31000 	ldrb	r1, [r3]
  39c0a0:	e30233eb 	movw	r3, #9195	; 0x23eb
  39c0a4:	e3510000 	cmp	r1, #0	; 0x0
  39c0a8:	11a02003 	movne	r2, r3
  39c0ac:	e58d2024 	str	r2, [sp, #36]
  39c0b0:	eb2252da 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  39c0b4:	e1a07000 	mov	r7, r0
  39c0b8:	ebffbab0 	bl	38ab80 <_ZN11Application7getTimeEv>
  39c0bc:	e59f33b8 	ldr	r3, [pc, #952]	; 39c47c <_ZN11Application10resumeGameEv+0x684>
  39c0c0:	e7943003 	ldr	r3, [r4, r3]
  39c0c4:	ed937b00 	vldr	d7, [r3]
  39c0c8:	ee050a10 	fmsr	s10, r0
  39c0cc:	eeb86b45 	fuitod	d6, s10
  39c0d0:	ee366b47 	fsubd	d6, d6, d7
  39c0d4:	ed9f7bcd 	vldr	d7, [pc, #820]	; 39c410 <_ZN11Application10resumeGameEv+0x618>
  39c0d8:	ee866b07 	fdivd	d6, d6, d7
  39c0dc:	eeb67b00 	fconstd	d7, #96
  39c0e0:	ee365b07 	faddd	d5, d6, d7
  39c0e4:	ec510b15 	vmov	r0, r1, d5
  39c0e8:	ebff543b 	bl	3711dc <_ZN3glf11GlobalsBaseD1Ev-0x36c>
  39c0ec:	e59f232c 	ldr	r2, [pc, #812]	; 39c420 <_ZN11Application10resumeGameEv+0x628>
  39c0f0:	e7943005 	ldr	r3, [r4, r5]
  39c0f4:	e305c1ec 	movw	ip, #20972	; 0x51ec
  39c0f8:	e58dc548 	str	ip, [sp, #1352]
  39c0fc:	e5933000 	ldr	r3, [r3]
  39c100:	e58d3020 	str	r3, [sp, #32]
  39c104:	e1cd03f8 	strd	r0, [sp, #56]
  39c108:	e7941002 	ldr	r1, [r4, r2]
  39c10c:	e59f2310 	ldr	r2, [pc, #784]	; 39c424 <_ZN11Application10resumeGameEv+0x62c>
  39c110:	e59d0014 	ldr	r0, [sp, #20]
  39c114:	e5911000 	ldr	r1, [r1]
  39c118:	e7942002 	ldr	r2, [r4, r2]
  39c11c:	e58d1034 	str	r1, [sp, #52]
  39c120:	e5922000 	ldr	r2, [r2]
  39c124:	e58d2028 	str	r2, [sp, #40]
  39c128:	eb01f8bb 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  39c12c:	e597305c 	ldr	r3, [r7, #92]
  39c130:	e2870058 	add	r0, r7, #88	; 0x58
  39c134:	e1a01000 	mov	r1, r0
  39c138:	e3530000 	cmp	r3, #0	; 0x0
  39c13c:	0a000007 	beq	39c160 <_ZN11Application10resumeGameEv+0x368>
  39c140:	e59d2548 	ldr	r2, [sp, #1352]
  39c144:	e593c010 	ldr	ip, [r3, #16]
  39c148:	e15c0002 	cmp	ip, r2
  39c14c:	a1a01003 	movge	r1, r3
  39c150:	b593300c 	ldrlt	r3, [r3, #12]
  39c154:	a5933008 	ldrge	r3, [r3, #8]
  39c158:	e3530000 	cmp	r3, #0	; 0x0
  39c15c:	1afffff8 	bne	39c144 <_ZN11Application10resumeGameEv+0x34c>
  39c160:	e1500001 	cmp	r0, r1
  39c164:	0a000003 	beq	39c178 <_ZN11Application10resumeGameEv+0x380>
  39c168:	e5913010 	ldr	r3, [r1, #16]
  39c16c:	e59d2548 	ldr	r2, [sp, #1352]
  39c170:	e1520003 	cmp	r2, r3
  39c174:	aa000000 	bge	39c17c <_ZN11Application10resumeGameEv+0x384>
  39c178:	e1a01000 	mov	r1, r0
  39c17c:	e1500001 	cmp	r0, r1
  39c180:	0a000652 	beq	39dad0 <_ZN11Application10resumeGameEv+0x1cd8>
  39c184:	e28d1d15 	add	r1, sp, #1344	; 0x540
  39c188:	e2870054 	add	r0, r7, #84	; 0x54
  39c18c:	e2811008 	add	r1, r1, #8	; 0x8
  39c190:	e28dae53 	add	sl, sp, #1328	; 0x530
  39c194:	eb01a473 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  39c198:	e28d2e4d 	add	r2, sp, #1232	; 0x4d0
  39c19c:	e58d2004 	str	r2, [sp, #4]
  39c1a0:	e3a01007 	mov	r1, #7	; 0x7
  39c1a4:	e28dbc05 	add	fp, sp, #1280	; 0x500
  39c1a8:	e28d9e4f 	add	r9, sp, #1264	; 0x4f0
  39c1ac:	e28d8e4e 	add	r8, sp, #1248	; 0x4e0
  39c1b0:	e28d6e52 	add	r6, sp, #1312	; 0x520
  39c1b4:	e5900000 	ldr	r0, [r0]
  39c1b8:	e58d0010 	str	r0, [sp, #16]
  39c1bc:	e1a0000a 	mov	r0, sl
  39c1c0:	eb1c069e 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39c1c4:	e59f125c 	ldr	r1, [pc, #604]	; 39c428 <_ZN11Application10resumeGameEv+0x630>
  39c1c8:	e1a0000a 	mov	r0, sl
  39c1cc:	e59d5010 	ldr	r5, [sp, #16]
  39c1d0:	e08f1001 	add	r1, pc, r1
  39c1d4:	eb1c0f36 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c1d8:	e59d1548 	ldr	r1, [sp, #1352]
  39c1dc:	e1a03000 	mov	r3, r0
  39c1e0:	e1a0000b 	mov	r0, fp
  39c1e4:	e58d3000 	str	r3, [sp]
  39c1e8:	eb1c06c8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c1ec:	e59d3000 	ldr	r3, [sp]
  39c1f0:	e1a0100b 	mov	r1, fp
  39c1f4:	e1a00003 	mov	r0, r3
  39c1f8:	eb1c0ac2 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c1fc:	e1a0000b 	mov	r0, fp
  39c200:	eb1c0a0f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c204:	e59f1220 	ldr	r1, [pc, #544]	; 39c42c <_ZN11Application10resumeGameEv+0x634>
  39c208:	e1a0000a 	mov	r0, sl
  39c20c:	e08f1001 	add	r1, pc, r1
  39c210:	eb1c0f27 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c214:	e59f1214 	ldr	r1, [pc, #532]	; 39c430 <_ZN11Application10resumeGameEv+0x638>
  39c218:	e08f1001 	add	r1, pc, r1
  39c21c:	e1a0b000 	mov	fp, r0
  39c220:	e1a00009 	mov	r0, r9
  39c224:	eb1c070d 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39c228:	e1a01009 	mov	r1, r9
  39c22c:	e1a0000b 	mov	r0, fp
  39c230:	eb1c0ab4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c234:	e1a00009 	mov	r0, r9
  39c238:	eb1c0a01 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c23c:	e59f11f0 	ldr	r1, [pc, #496]	; 39c434 <_ZN11Application10resumeGameEv+0x63c>
  39c240:	e1a0000a 	mov	r0, sl
  39c244:	e08f1001 	add	r1, pc, r1
  39c248:	eb1c0f19 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c24c:	e59f11e4 	ldr	r1, [pc, #484]	; 39c438 <_ZN11Application10resumeGameEv+0x640>
  39c250:	e08f1001 	add	r1, pc, r1
  39c254:	e1a09000 	mov	r9, r0
  39c258:	e1a00008 	mov	r0, r8
  39c25c:	eb1c06ff 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39c260:	e1a01008 	mov	r1, r8
  39c264:	e1a00009 	mov	r0, r9
  39c268:	eb1c0aa6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c26c:	e1a00008 	mov	r0, r8
  39c270:	eb1c09f3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c274:	e3a01007 	mov	r1, #7	; 0x7
  39c278:	e1a00006 	mov	r0, r6
  39c27c:	eb1c066f 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39c280:	e59f11b4 	ldr	r1, [pc, #436]	; 39c43c <_ZN11Application10resumeGameEv+0x644>
  39c284:	e1a00006 	mov	r0, r6
  39c288:	e08f1001 	add	r1, pc, r1
  39c28c:	eb1c0f08 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c290:	e2871098 	add	r1, r7, #152	; 0x98
  39c294:	e1a08000 	mov	r8, r0
  39c298:	e59d0004 	ldr	r0, [sp, #4]
  39c29c:	eb1c07c9 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  39c2a0:	e1a00008 	mov	r0, r8
  39c2a4:	e59d1004 	ldr	r1, [sp, #4]
  39c2a8:	eb1c0a96 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c2ac:	e59d0004 	ldr	r0, [sp, #4]
  39c2b0:	eb1c09e3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c2b4:	e5b5801c 	ldr	r8, [r5, #28]!
  39c2b8:	e1580005 	cmp	r8, r5
  39c2bc:	0a000025 	beq	39c358 <_ZN11Application10resumeGameEv+0x560>
  39c2c0:	e5983008 	ldr	r3, [r8, #8]
  39c2c4:	e3530000 	cmp	r3, #0	; 0x0
  39c2c8:	0a00000c 	beq	39c300 <_ZN11Application10resumeGameEv+0x508>
  39c2cc:	e5931004 	ldr	r1, [r3, #4]
  39c2d0:	e1a00006 	mov	r0, r6
  39c2d4:	eb1c0ef6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c2d8:	e28d9d13 	add	r9, sp, #1216	; 0x4c0
  39c2dc:	e59d1024 	ldr	r1, [sp, #36]
  39c2e0:	e1a0b000 	mov	fp, r0
  39c2e4:	e1a00009 	mov	r0, r9
  39c2e8:	eb1c0688 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c2ec:	e1a0000b 	mov	r0, fp
  39c2f0:	e1a01009 	mov	r1, r9
  39c2f4:	eb1c0a83 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c2f8:	e1a00009 	mov	r0, r9
  39c2fc:	eb1c09d0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c300:	e1580005 	cmp	r8, r5
  39c304:	0a000013 	beq	39c358 <_ZN11Application10resumeGameEv+0x560>
  39c308:	e5988000 	ldr	r8, [r8]
  39c30c:	e1550008 	cmp	r5, r8
  39c310:	01a08005 	moveq	r8, r5
  39c314:	0a00000f 	beq	39c358 <_ZN11Application10resumeGameEv+0x560>
  39c318:	e5983008 	ldr	r3, [r8, #8]
  39c31c:	e3530000 	cmp	r3, #0	; 0x0
  39c320:	0a00000c 	beq	39c358 <_ZN11Application10resumeGameEv+0x560>
  39c324:	e5931004 	ldr	r1, [r3, #4]
  39c328:	e1a00006 	mov	r0, r6
  39c32c:	eb1c0ee0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c330:	e28d9e4b 	add	r9, sp, #1200	; 0x4b0
  39c334:	e1cd23d8 	ldrd	r2, [sp, #56]
  39c338:	e1a0b000 	mov	fp, r0
  39c33c:	e1a00009 	mov	r0, r9
  39c340:	eb1c068a 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  39c344:	e1a0000b 	mov	r0, fp
  39c348:	e1a01009 	mov	r1, r9
  39c34c:	eb1c0a6d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c350:	e1a00009 	mov	r0, r9
  39c354:	eb1c09ba 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c358:	e1550008 	cmp	r5, r8
  39c35c:	0a0005bd 	beq	39da58 <_ZN11Application10resumeGameEv+0x1c60>
  39c360:	e5988000 	ldr	r8, [r8]
  39c364:	e1550008 	cmp	r5, r8
  39c368:	0a0005ba 	beq	39da58 <_ZN11Application10resumeGameEv+0x1c60>
  39c36c:	e5983008 	ldr	r3, [r8, #8]
  39c370:	e3530000 	cmp	r3, #0	; 0x0
  39c374:	0a00000c 	beq	39c3ac <_ZN11Application10resumeGameEv+0x5b4>
  39c378:	e5931004 	ldr	r1, [r3, #4]
  39c37c:	e1a00006 	mov	r0, r6
  39c380:	eb1c0ecb 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c384:	e28d9e4a 	add	r9, sp, #1184	; 0x4a0
  39c388:	e1cd21d8 	ldrd	r2, [sp, #24]
  39c38c:	e1a0b000 	mov	fp, r0
  39c390:	e1a00009 	mov	r0, r9
  39c394:	eb1c0675 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  39c398:	e1a0000b 	mov	r0, fp
  39c39c:	e1a01009 	mov	r1, r9
  39c3a0:	eb1c0a58 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c3a4:	e1a00009 	mov	r0, r9
  39c3a8:	eb1c09a5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c3ac:	e1550008 	cmp	r5, r8
  39c3b0:	0a0005a6 	beq	39da50 <_ZN11Application10resumeGameEv+0x1c58>
  39c3b4:	e5988000 	ldr	r8, [r8]
  39c3b8:	e1550008 	cmp	r5, r8
  39c3bc:	0a0005a3 	beq	39da50 <_ZN11Application10resumeGameEv+0x1c58>
  39c3c0:	e5983008 	ldr	r3, [r8, #8]
  39c3c4:	e3530000 	cmp	r3, #0	; 0x0
  39c3c8:	0a00002c 	beq	39c480 <_ZN11Application10resumeGameEv+0x688>
  39c3cc:	e5931004 	ldr	r1, [r3, #4]
  39c3d0:	e1a00006 	mov	r0, r6
  39c3d4:	eb1c0eb6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c3d8:	e28d9e49 	add	r9, sp, #1168	; 0x490
  39c3dc:	e59d1034 	ldr	r1, [sp, #52]
  39c3e0:	e1a0b000 	mov	fp, r0
  39c3e4:	e1a00009 	mov	r0, r9
  39c3e8:	eb1c0654 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  39c3ec:	e1a0000b 	mov	r0, fp
  39c3f0:	e1a01009 	mov	r1, r9
  39c3f4:	eb1c0a43 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c3f8:	e1a00009 	mov	r0, r9
  39c3fc:	eb1c0990 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c400:	ea00001e 	b	39c480 <_ZN11Application10resumeGameEv+0x688>
  39c404:	e320f000 	nop	{0}
  39c408:	00000000 	.word	0x00000000
  39c40c:	40ed4c00 	.word	0x40ed4c00
  39c410:	00000000 	.word	0x00000000
  39c414:	408f4000 	.word	0x408f4000
  39c418:	00000d24 	.word	0x00000d24
  39c41c:	00002918 	.word	0x00002918
  39c420:	000036dc 	.word	0x000036dc
  39c424:	00001304 	.word	0x00001304
  39c428:	00a16e28 	.word	0x00a16e28
  39c42c:	009c8c68 	.word	0x009c8c68
  39c430:	0098e114 	.word	0x0098e114
  39c434:	0098e0f8 	.word	0x0098e0f8
  39c438:	0098e0f4 	.word	0x0098e0f4
  39c43c:	009f44b8 	.word	0x009f44b8
  39c440:	00a015f0 	.word	0x00a015f0
  39c444:	00004b4c 	.word	0x00004b4c
  39c448:	0098d958 	.word	0x0098d958
  39c44c:	009f417c 	.word	0x009f417c
  39c450:	0098d91c 	.word	0x0098d91c
  39c454:	0098d8c8 	.word	0x0098d8c8
  39c458:	00a12128 	.word	0x00a12128
  39c45c:	0098d860 	.word	0x0098d860
  39c460:	000012c8 	.word	0x000012c8
  39c464:	0098d830 	.word	0x0098d830
  39c468:	0098d80c 	.word	0x0098d80c
  39c46c:	0098d7e8 	.word	0x0098d7e8
  39c470:	0098d7c8 	.word	0x0098d7c8
  39c474:	00000cd4 	.word	0x00000cd4
  39c478:	0098da34 	.word	0x0098da34
  39c47c:	00001440 	.word	0x00001440
  39c480:	e1550008 	cmp	r5, r8
  39c484:	0a00056f 	beq	39da48 <_ZN11Application10resumeGameEv+0x1c50>
  39c488:	e5988000 	ldr	r8, [r8]
  39c48c:	e1550008 	cmp	r5, r8
  39c490:	0a00056c 	beq	39da48 <_ZN11Application10resumeGameEv+0x1c50>
  39c494:	e5983008 	ldr	r3, [r8, #8]
  39c498:	e3530000 	cmp	r3, #0	; 0x0
  39c49c:	0a00000c 	beq	39c4d4 <_ZN11Application10resumeGameEv+0x6dc>
  39c4a0:	e5931004 	ldr	r1, [r3, #4]
  39c4a4:	e1a00006 	mov	r0, r6
  39c4a8:	eb1c0e81 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c4ac:	e28d9d12 	add	r9, sp, #1152	; 0x480
  39c4b0:	e59d1028 	ldr	r1, [sp, #40]
  39c4b4:	e1a0b000 	mov	fp, r0
  39c4b8:	e1a00009 	mov	r0, r9
  39c4bc:	eb1c061f 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  39c4c0:	e1a0000b 	mov	r0, fp
  39c4c4:	e1a01009 	mov	r1, r9
  39c4c8:	eb1c0a0e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c4cc:	e1a00009 	mov	r0, r9
  39c4d0:	eb1c095b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c4d4:	e1550008 	cmp	r5, r8
  39c4d8:	0a00056e 	beq	39da98 <_ZN11Application10resumeGameEv+0x1ca0>
  39c4dc:	e5988000 	ldr	r8, [r8]
  39c4e0:	e1550008 	cmp	r5, r8
  39c4e4:	0a00056b 	beq	39da98 <_ZN11Application10resumeGameEv+0x1ca0>
  39c4e8:	e5983008 	ldr	r3, [r8, #8]
  39c4ec:	e3530000 	cmp	r3, #0	; 0x0
  39c4f0:	0a00000c 	beq	39c528 <_ZN11Application10resumeGameEv+0x730>
  39c4f4:	e5931004 	ldr	r1, [r3, #4]
  39c4f8:	e1a00006 	mov	r0, r6
  39c4fc:	eb1c0e6c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c500:	e28d9e47 	add	r9, sp, #1136	; 0x470
  39c504:	e59d1020 	ldr	r1, [sp, #32]
  39c508:	e1a0b000 	mov	fp, r0
  39c50c:	e1a00009 	mov	r0, r9
  39c510:	eb1c05fe 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c514:	e1a0000b 	mov	r0, fp
  39c518:	e1a01009 	mov	r1, r9
  39c51c:	eb1c09f9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c520:	e1a00009 	mov	r0, r9
  39c524:	eb1c0946 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c528:	e1550008 	cmp	r5, r8
  39c52c:	0a000557 	beq	39da90 <_ZN11Application10resumeGameEv+0x1c98>
  39c530:	e5988000 	ldr	r8, [r8]
  39c534:	e1550008 	cmp	r5, r8
  39c538:	0a000554 	beq	39da90 <_ZN11Application10resumeGameEv+0x1c98>
  39c53c:	e5983008 	ldr	r3, [r8, #8]
  39c540:	e3530000 	cmp	r3, #0	; 0x0
  39c544:	0a00000c 	beq	39c57c <_ZN11Application10resumeGameEv+0x784>
  39c548:	e5931004 	ldr	r1, [r3, #4]
  39c54c:	e1a00006 	mov	r0, r6
  39c550:	eb1c0e57 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c554:	e28d9e46 	add	r9, sp, #1120	; 0x460
  39c558:	e3a01000 	mov	r1, #0	; 0x0
  39c55c:	e1a0b000 	mov	fp, r0
  39c560:	e1a00009 	mov	r0, r9
  39c564:	eb1c05e9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c568:	e1a0000b 	mov	r0, fp
  39c56c:	e1a01009 	mov	r1, r9
  39c570:	eb1c09e4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c574:	e1a00009 	mov	r0, r9
  39c578:	eb1c0931 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c57c:	e1550008 	cmp	r5, r8
  39c580:	0a000540 	beq	39da88 <_ZN11Application10resumeGameEv+0x1c90>
  39c584:	e5988000 	ldr	r8, [r8]
  39c588:	e1550008 	cmp	r5, r8
  39c58c:	0a00053d 	beq	39da88 <_ZN11Application10resumeGameEv+0x1c90>
  39c590:	e5983008 	ldr	r3, [r8, #8]
  39c594:	e3530000 	cmp	r3, #0	; 0x0
  39c598:	0a00000c 	beq	39c5d0 <_ZN11Application10resumeGameEv+0x7d8>
  39c59c:	e5931004 	ldr	r1, [r3, #4]
  39c5a0:	e1a00006 	mov	r0, r6
  39c5a4:	eb1c0e42 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c5a8:	e28d9e45 	add	r9, sp, #1104	; 0x450
  39c5ac:	e3a01000 	mov	r1, #0	; 0x0
  39c5b0:	e1a0b000 	mov	fp, r0
  39c5b4:	e1a00009 	mov	r0, r9
  39c5b8:	eb1c05d4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c5bc:	e1a0000b 	mov	r0, fp
  39c5c0:	e1a01009 	mov	r1, r9
  39c5c4:	eb1c09cf 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c5c8:	e1a00009 	mov	r0, r9
  39c5cc:	eb1c091c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c5d0:	e1550008 	cmp	r5, r8
  39c5d4:	0a000529 	beq	39da80 <_ZN11Application10resumeGameEv+0x1c88>
  39c5d8:	e5988000 	ldr	r8, [r8]
  39c5dc:	e1550008 	cmp	r5, r8
  39c5e0:	0a000526 	beq	39da80 <_ZN11Application10resumeGameEv+0x1c88>
  39c5e4:	e5983008 	ldr	r3, [r8, #8]
  39c5e8:	e3530000 	cmp	r3, #0	; 0x0
  39c5ec:	0a00000c 	beq	39c624 <_ZN11Application10resumeGameEv+0x82c>
  39c5f0:	e5931004 	ldr	r1, [r3, #4]
  39c5f4:	e1a00006 	mov	r0, r6
  39c5f8:	eb1c0e2d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c5fc:	e28d9d11 	add	r9, sp, #1088	; 0x440
  39c600:	e3a01000 	mov	r1, #0	; 0x0
  39c604:	e1a0b000 	mov	fp, r0
  39c608:	e1a00009 	mov	r0, r9
  39c60c:	eb1c05bf 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c610:	e1a0000b 	mov	r0, fp
  39c614:	e1a01009 	mov	r1, r9
  39c618:	eb1c09ba 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c61c:	e1a00009 	mov	r0, r9
  39c620:	eb1c0907 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c624:	e1550008 	cmp	r5, r8
  39c628:	0a000512 	beq	39da78 <_ZN11Application10resumeGameEv+0x1c80>
  39c62c:	e5988000 	ldr	r8, [r8]
  39c630:	e1550008 	cmp	r5, r8
  39c634:	0a00050f 	beq	39da78 <_ZN11Application10resumeGameEv+0x1c80>
  39c638:	e5983008 	ldr	r3, [r8, #8]
  39c63c:	e3530000 	cmp	r3, #0	; 0x0
  39c640:	0a00000c 	beq	39c678 <_ZN11Application10resumeGameEv+0x880>
  39c644:	e5931004 	ldr	r1, [r3, #4]
  39c648:	e1a00006 	mov	r0, r6
  39c64c:	eb1c0e18 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c650:	e28d9e43 	add	r9, sp, #1072	; 0x430
  39c654:	e3a01000 	mov	r1, #0	; 0x0
  39c658:	e1a0b000 	mov	fp, r0
  39c65c:	e1a00009 	mov	r0, r9
  39c660:	eb1c05aa 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c664:	e1a0000b 	mov	r0, fp
  39c668:	e1a01009 	mov	r1, r9
  39c66c:	eb1c09a5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c670:	e1a00009 	mov	r0, r9
  39c674:	eb1c08f2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c678:	e1550008 	cmp	r5, r8
  39c67c:	0a0004fb 	beq	39da70 <_ZN11Application10resumeGameEv+0x1c78>
  39c680:	e5988000 	ldr	r8, [r8]
  39c684:	e1550008 	cmp	r5, r8
  39c688:	0a0004f8 	beq	39da70 <_ZN11Application10resumeGameEv+0x1c78>
  39c68c:	e5983008 	ldr	r3, [r8, #8]
  39c690:	e3530000 	cmp	r3, #0	; 0x0
  39c694:	0a00000c 	beq	39c6cc <_ZN11Application10resumeGameEv+0x8d4>
  39c698:	e5931004 	ldr	r1, [r3, #4]
  39c69c:	e1a00006 	mov	r0, r6
  39c6a0:	eb1c0e03 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c6a4:	e28d9e42 	add	r9, sp, #1056	; 0x420
  39c6a8:	e3a01000 	mov	r1, #0	; 0x0
  39c6ac:	e1a0b000 	mov	fp, r0
  39c6b0:	e1a00009 	mov	r0, r9
  39c6b4:	eb1c0595 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c6b8:	e1a0000b 	mov	r0, fp
  39c6bc:	e1a01009 	mov	r1, r9
  39c6c0:	eb1c0990 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c6c4:	e1a00009 	mov	r0, r9
  39c6c8:	eb1c08dd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c6cc:	e1550008 	cmp	r5, r8
  39c6d0:	0a0004e4 	beq	39da68 <_ZN11Application10resumeGameEv+0x1c70>
  39c6d4:	e5988000 	ldr	r8, [r8]
  39c6d8:	e1550008 	cmp	r5, r8
  39c6dc:	0a0004e1 	beq	39da68 <_ZN11Application10resumeGameEv+0x1c70>
  39c6e0:	e5983008 	ldr	r3, [r8, #8]
  39c6e4:	e3530000 	cmp	r3, #0	; 0x0
  39c6e8:	0a00000c 	beq	39c720 <_ZN11Application10resumeGameEv+0x928>
  39c6ec:	e5931004 	ldr	r1, [r3, #4]
  39c6f0:	e1a00006 	mov	r0, r6
  39c6f4:	eb1c0dee 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c6f8:	e28d9e41 	add	r9, sp, #1040	; 0x410
  39c6fc:	e3a01000 	mov	r1, #0	; 0x0
  39c700:	e1a0b000 	mov	fp, r0
  39c704:	e1a00009 	mov	r0, r9
  39c708:	eb1c0580 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c70c:	e1a0000b 	mov	r0, fp
  39c710:	e1a01009 	mov	r1, r9
  39c714:	eb1c097b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c718:	e1a00009 	mov	r0, r9
  39c71c:	eb1c08c8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c720:	e1550008 	cmp	r5, r8
  39c724:	0a0004cd 	beq	39da60 <_ZN11Application10resumeGameEv+0x1c68>
  39c728:	e5988000 	ldr	r8, [r8]
  39c72c:	e1550008 	cmp	r5, r8
  39c730:	0a0004ca 	beq	39da60 <_ZN11Application10resumeGameEv+0x1c68>
  39c734:	e5983008 	ldr	r3, [r8, #8]
  39c738:	e3530000 	cmp	r3, #0	; 0x0
  39c73c:	0a00000c 	beq	39c774 <_ZN11Application10resumeGameEv+0x97c>
  39c740:	e5931004 	ldr	r1, [r3, #4]
  39c744:	e1a00006 	mov	r0, r6
  39c748:	eb1c0dd9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c74c:	e28d9b01 	add	r9, sp, #1024	; 0x400
  39c750:	e3a01000 	mov	r1, #0	; 0x0
  39c754:	e1a0b000 	mov	fp, r0
  39c758:	e1a00009 	mov	r0, r9
  39c75c:	eb1c056b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c760:	e1a0000b 	mov	r0, fp
  39c764:	e1a01009 	mov	r1, r9
  39c768:	eb1c0966 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c76c:	e1a00009 	mov	r0, r9
  39c770:	eb1c08b3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c774:	e1550008 	cmp	r5, r8
  39c778:	0a0004d2 	beq	39dac8 <_ZN11Application10resumeGameEv+0x1cd0>
  39c77c:	e5988000 	ldr	r8, [r8]
  39c780:	e1550008 	cmp	r5, r8
  39c784:	0a0004cf 	beq	39dac8 <_ZN11Application10resumeGameEv+0x1cd0>
  39c788:	e5983008 	ldr	r3, [r8, #8]
  39c78c:	e3530000 	cmp	r3, #0	; 0x0
  39c790:	0a00000c 	beq	39c7c8 <_ZN11Application10resumeGameEv+0x9d0>
  39c794:	e5931004 	ldr	r1, [r3, #4]
  39c798:	e1a00006 	mov	r0, r6
  39c79c:	eb1c0dc4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c7a0:	e28d9e3f 	add	r9, sp, #1008	; 0x3f0
  39c7a4:	e3a01000 	mov	r1, #0	; 0x0
  39c7a8:	e1a0b000 	mov	fp, r0
  39c7ac:	e1a00009 	mov	r0, r9
  39c7b0:	eb1c0556 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c7b4:	e1a0000b 	mov	r0, fp
  39c7b8:	e1a01009 	mov	r1, r9
  39c7bc:	eb1c0951 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c7c0:	e1a00009 	mov	r0, r9
  39c7c4:	eb1c089e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c7c8:	e1550008 	cmp	r5, r8
  39c7cc:	0a0004bb 	beq	39dac0 <_ZN11Application10resumeGameEv+0x1cc8>
  39c7d0:	e5988000 	ldr	r8, [r8]
  39c7d4:	e1550008 	cmp	r5, r8
  39c7d8:	0a0004b8 	beq	39dac0 <_ZN11Application10resumeGameEv+0x1cc8>
  39c7dc:	e5983008 	ldr	r3, [r8, #8]
  39c7e0:	e3530000 	cmp	r3, #0	; 0x0
  39c7e4:	0a00000c 	beq	39c81c <_ZN11Application10resumeGameEv+0xa24>
  39c7e8:	e5931004 	ldr	r1, [r3, #4]
  39c7ec:	e1a00006 	mov	r0, r6
  39c7f0:	eb1c0daf 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c7f4:	e28d9e3e 	add	r9, sp, #992	; 0x3e0
  39c7f8:	e3a01000 	mov	r1, #0	; 0x0
  39c7fc:	e1a0b000 	mov	fp, r0
  39c800:	e1a00009 	mov	r0, r9
  39c804:	eb1c0541 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c808:	e1a0000b 	mov	r0, fp
  39c80c:	e1a01009 	mov	r1, r9
  39c810:	eb1c093c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c814:	e1a00009 	mov	r0, r9
  39c818:	eb1c0889 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c81c:	e1550008 	cmp	r5, r8
  39c820:	0a0004a4 	beq	39dab8 <_ZN11Application10resumeGameEv+0x1cc0>
  39c824:	e5988000 	ldr	r8, [r8]
  39c828:	e1550008 	cmp	r5, r8
  39c82c:	0a0004a1 	beq	39dab8 <_ZN11Application10resumeGameEv+0x1cc0>
  39c830:	e5983008 	ldr	r3, [r8, #8]
  39c834:	e3530000 	cmp	r3, #0	; 0x0
  39c838:	0a00000c 	beq	39c870 <_ZN11Application10resumeGameEv+0xa78>
  39c83c:	e5931004 	ldr	r1, [r3, #4]
  39c840:	e1a00006 	mov	r0, r6
  39c844:	eb1c0d9a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c848:	e28d9e3d 	add	r9, sp, #976	; 0x3d0
  39c84c:	e3a01000 	mov	r1, #0	; 0x0
  39c850:	e1a0b000 	mov	fp, r0
  39c854:	e1a00009 	mov	r0, r9
  39c858:	eb1c052c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c85c:	e1a0000b 	mov	r0, fp
  39c860:	e1a01009 	mov	r1, r9
  39c864:	eb1c0927 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c868:	e1a00009 	mov	r0, r9
  39c86c:	eb1c0874 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c870:	e1550008 	cmp	r5, r8
  39c874:	0a00048d 	beq	39dab0 <_ZN11Application10resumeGameEv+0x1cb8>
  39c878:	e5988000 	ldr	r8, [r8]
  39c87c:	e1550008 	cmp	r5, r8
  39c880:	0a00048a 	beq	39dab0 <_ZN11Application10resumeGameEv+0x1cb8>
  39c884:	e5983008 	ldr	r3, [r8, #8]
  39c888:	e3530000 	cmp	r3, #0	; 0x0
  39c88c:	0a00000c 	beq	39c8c4 <_ZN11Application10resumeGameEv+0xacc>
  39c890:	e5931004 	ldr	r1, [r3, #4]
  39c894:	e1a00006 	mov	r0, r6
  39c898:	eb1c0d85 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c89c:	e28d9d0f 	add	r9, sp, #960	; 0x3c0
  39c8a0:	e3a01000 	mov	r1, #0	; 0x0
  39c8a4:	e1a0b000 	mov	fp, r0
  39c8a8:	e1a00009 	mov	r0, r9
  39c8ac:	eb1c0517 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c8b0:	e1a0000b 	mov	r0, fp
  39c8b4:	e1a01009 	mov	r1, r9
  39c8b8:	eb1c0912 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c8bc:	e1a00009 	mov	r0, r9
  39c8c0:	eb1c085f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c8c4:	e1550008 	cmp	r5, r8
  39c8c8:	0a000476 	beq	39daa8 <_ZN11Application10resumeGameEv+0x1cb0>
  39c8cc:	e5988000 	ldr	r8, [r8]
  39c8d0:	e1550008 	cmp	r5, r8
  39c8d4:	0a000473 	beq	39daa8 <_ZN11Application10resumeGameEv+0x1cb0>
  39c8d8:	e5983008 	ldr	r3, [r8, #8]
  39c8dc:	e3530000 	cmp	r3, #0	; 0x0
  39c8e0:	0a00000c 	beq	39c918 <_ZN11Application10resumeGameEv+0xb20>
  39c8e4:	e5931004 	ldr	r1, [r3, #4]
  39c8e8:	e1a00006 	mov	r0, r6
  39c8ec:	eb1c0d70 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c8f0:	e28d9e3b 	add	r9, sp, #944	; 0x3b0
  39c8f4:	e3a01000 	mov	r1, #0	; 0x0
  39c8f8:	e1a0b000 	mov	fp, r0
  39c8fc:	e1a00009 	mov	r0, r9
  39c900:	eb1c0502 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c904:	e1a0000b 	mov	r0, fp
  39c908:	e1a01009 	mov	r1, r9
  39c90c:	eb1c08fd 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c910:	e1a00009 	mov	r0, r9
  39c914:	eb1c084a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c918:	e1550008 	cmp	r5, r8
  39c91c:	0a00045f 	beq	39daa0 <_ZN11Application10resumeGameEv+0x1ca8>
  39c920:	e5988000 	ldr	r8, [r8]
  39c924:	e1550008 	cmp	r5, r8
  39c928:	0a00045c 	beq	39daa0 <_ZN11Application10resumeGameEv+0x1ca8>
  39c92c:	e5983008 	ldr	r3, [r8, #8]
  39c930:	e3530000 	cmp	r3, #0	; 0x0
  39c934:	0a00000c 	beq	39c96c <_ZN11Application10resumeGameEv+0xb74>
  39c938:	e5931004 	ldr	r1, [r3, #4]
  39c93c:	e1a00006 	mov	r0, r6
  39c940:	eb1c0d5b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c944:	e28d9e3a 	add	r9, sp, #928	; 0x3a0
  39c948:	e3a01000 	mov	r1, #0	; 0x0
  39c94c:	e1a0b000 	mov	fp, r0
  39c950:	e1a00009 	mov	r0, r9
  39c954:	eb1c04ed 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c958:	e1a0000b 	mov	r0, fp
  39c95c:	e1a01009 	mov	r1, r9
  39c960:	eb1c08e8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c964:	e1a00009 	mov	r0, r9
  39c968:	eb1c0835 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c96c:	e1550008 	cmp	r5, r8
  39c970:	0a000012 	beq	39c9c0 <_ZN11Application10resumeGameEv+0xbc8>
  39c974:	e5983000 	ldr	r3, [r8]
  39c978:	e1550003 	cmp	r5, r3
  39c97c:	0a00000f 	beq	39c9c0 <_ZN11Application10resumeGameEv+0xbc8>
  39c980:	e5933008 	ldr	r3, [r3, #8]
  39c984:	e3530000 	cmp	r3, #0	; 0x0
  39c988:	0a00000c 	beq	39c9c0 <_ZN11Application10resumeGameEv+0xbc8>
  39c98c:	e5931004 	ldr	r1, [r3, #4]
  39c990:	e1a00006 	mov	r0, r6
  39c994:	eb1c0d46 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c998:	e28d5e39 	add	r5, sp, #912	; 0x390
  39c99c:	e3a01000 	mov	r1, #0	; 0x0
  39c9a0:	e1a08000 	mov	r8, r0
  39c9a4:	e1a00005 	mov	r0, r5
  39c9a8:	eb1c04d8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39c9ac:	e1a00008 	mov	r0, r8
  39c9b0:	e1a01005 	mov	r1, r5
  39c9b4:	eb1c08d3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c9b8:	e1a00005 	mov	r0, r5
  39c9bc:	eb1c0820 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39c9c0:	e51f1588 	ldr	r1, [pc, #-1416]	; 39c440 <_ZN11Application10resumeGameEv+0x648>
  39c9c4:	e1a0000a 	mov	r0, sl
  39c9c8:	e08f1001 	add	r1, pc, r1
  39c9cc:	eb1c0d38 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39c9d0:	e1a01006 	mov	r1, r6
  39c9d4:	eb1c08cb 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39c9d8:	e59d3008 	ldr	r3, [sp, #8]
  39c9dc:	e1a0100a 	mov	r1, sl
  39c9e0:	e2830004 	add	r0, r3, #4	; 0x4
  39c9e4:	eb1c281e 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39c9e8:	e3a0000c 	mov	r0, #12	; 0xc
  39c9ec:	ebffbf1a 	bl	38c65c <_Znwj>
  39c9f0:	e51f25b4 	ldr	r2, [pc, #-1460]	; 39c444 <_ZN11Application10resumeGameEv+0x64c>
  39c9f4:	e51f15b4 	ldr	r1, [pc, #-1460]	; 39c448 <_ZN11Application10resumeGameEv+0x650>
  39c9f8:	e3a0c000 	mov	ip, #0	; 0x0
  39c9fc:	e7942002 	ldr	r2, [r4, r2]
  39ca00:	e08f1001 	add	r1, pc, r1
  39ca04:	e282200c 	add	r2, r2, #12	; 0xc
  39ca08:	e1a03000 	mov	r3, r0
  39ca0c:	e59d0010 	ldr	r0, [sp, #16]
  39ca10:	e583c004 	str	ip, [r3, #4]
  39ca14:	e583c000 	str	ip, [r3]
  39ca18:	e5832008 	str	r2, [r3, #8]
  39ca1c:	e58d354c 	str	r3, [sp, #1356]
  39ca20:	eb1b4842 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  39ca24:	e51f15e0 	ldr	r1, [pc, #-1504]	; 39c44c <_ZN11Application10resumeGameEv+0x654>
  39ca28:	e08f1001 	add	r1, pc, r1
  39ca2c:	e5905004 	ldr	r5, [r0, #4]
  39ca30:	e1a00005 	mov	r0, r5
  39ca34:	ebff4fff 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39ca38:	e3500000 	cmp	r0, #0	; 0x0
  39ca3c:	0a0003fb 	beq	39da30 <_ZN11Application10resumeGameEv+0x1c38>
  39ca40:	e51f15f8 	ldr	r1, [pc, #-1528]	; 39c450 <_ZN11Application10resumeGameEv+0x658>
  39ca44:	e1a00005 	mov	r0, r5
  39ca48:	e08f1001 	add	r1, pc, r1
  39ca4c:	ebff4ff9 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39ca50:	e3500000 	cmp	r0, #0	; 0x0
  39ca54:	0a0003f5 	beq	39da30 <_ZN11Application10resumeGameEv+0x1c38>
  39ca58:	e59d354c 	ldr	r3, [sp, #1356]
  39ca5c:	e3a02001 	mov	r2, #1	; 0x1
  39ca60:	e5832004 	str	r2, [r3, #4]
  39ca64:	e59d354c 	ldr	r3, [sp, #1356]
  39ca68:	e59d2548 	ldr	r2, [sp, #1352]
  39ca6c:	e5832000 	str	r2, [r3]
  39ca70:	e59d354c 	ldr	r3, [sp, #1356]
  39ca74:	e5933004 	ldr	r3, [r3, #4]
  39ca78:	e3530002 	cmp	r3, #2	; 0x2
  39ca7c:	0a000421 	beq	39db08 <_ZN11Application10resumeGameEv+0x1d10>
  39ca80:	e5d73120 	ldrb	r3, [r7, #288]
  39ca84:	e3530000 	cmp	r3, #0	; 0x0
  39ca88:	0a000071 	beq	39cc54 <_ZN11Application10resumeGameEv+0xe5c>
  39ca8c:	e28d5e51 	add	r5, sp, #1296	; 0x510
  39ca90:	e3a01000 	mov	r1, #0	; 0x0
  39ca94:	e1a00005 	mov	r0, r5
  39ca98:	e28dbe37 	add	fp, sp, #880	; 0x370
  39ca9c:	eb1c0467 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39caa0:	e51f1654 	ldr	r1, [pc, #-1620]	; 39c454 <_ZN11Application10resumeGameEv+0x65c>
  39caa4:	e1a00005 	mov	r0, r5
  39caa8:	e28d9e36 	add	r9, sp, #864	; 0x360
  39caac:	e08f1001 	add	r1, pc, r1
  39cab0:	e28d8e35 	add	r8, sp, #848	; 0x350
  39cab4:	eb1c0cfe 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cab8:	e28d3d0d 	add	r3, sp, #832	; 0x340
  39cabc:	e58d3004 	str	r3, [sp, #4]
  39cac0:	e28d3e33 	add	r3, sp, #816	; 0x330
  39cac4:	e58d3010 	str	r3, [sp, #16]
  39cac8:	e28d3e32 	add	r3, sp, #800	; 0x320
  39cacc:	e58d3018 	str	r3, [sp, #24]
  39cad0:	e59d354c 	ldr	r3, [sp, #1356]
  39cad4:	e5931004 	ldr	r1, [r3, #4]
  39cad8:	e1a02000 	mov	r2, r0
  39cadc:	e1a0000b 	mov	r0, fp
  39cae0:	e58d2000 	str	r2, [sp]
  39cae4:	eb1c0489 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39cae8:	e59d2000 	ldr	r2, [sp]
  39caec:	e1a0100b 	mov	r1, fp
  39caf0:	e1a00002 	mov	r0, r2
  39caf4:	eb1c0883 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39caf8:	e1a0000b 	mov	r0, fp
  39cafc:	eb1c07d0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cb00:	e51f16b0 	ldr	r1, [pc, #-1712]	; 39c458 <_ZN11Application10resumeGameEv+0x660>
  39cb04:	e1a00005 	mov	r0, r5
  39cb08:	e08f1001 	add	r1, pc, r1
  39cb0c:	eb1c0ce8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cb10:	e1a0100a 	mov	r1, sl
  39cb14:	eb1c087b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cb18:	e51f16c4 	ldr	r1, [pc, #-1732]	; 39c45c <_ZN11Application10resumeGameEv+0x664>
  39cb1c:	e1a00005 	mov	r0, r5
  39cb20:	e08f1001 	add	r1, pc, r1
  39cb24:	eb1c0ce2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cb28:	e51f36d0 	ldr	r3, [pc, #-1744]	; 39c460 <_ZN11Application10resumeGameEv+0x668>
  39cb2c:	e7943003 	ldr	r3, [r4, r3]
  39cb30:	e5931000 	ldr	r1, [r3]
  39cb34:	e1a0b000 	mov	fp, r0
  39cb38:	e1a00009 	mov	r0, r9
  39cb3c:	eb1c0473 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39cb40:	e1a01009 	mov	r1, r9
  39cb44:	e1a0000b 	mov	r0, fp
  39cb48:	eb1c086e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cb4c:	e1a00009 	mov	r0, r9
  39cb50:	eb1c07bb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cb54:	e51f16f8 	ldr	r1, [pc, #-1784]	; 39c464 <_ZN11Application10resumeGameEv+0x66c>
  39cb58:	e1a00005 	mov	r0, r5
  39cb5c:	e08f1001 	add	r1, pc, r1
  39cb60:	eb1c0cd3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cb64:	e597108c 	ldr	r1, [r7, #140]
  39cb68:	e1a09000 	mov	r9, r0
  39cb6c:	e1a00008 	mov	r0, r8
  39cb70:	eb1c0466 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39cb74:	e1a01008 	mov	r1, r8
  39cb78:	e1a00009 	mov	r0, r9
  39cb7c:	eb1c0861 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cb80:	e1a00008 	mov	r0, r8
  39cb84:	eb1c07ae 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cb88:	e51f1728 	ldr	r1, [pc, #-1832]	; 39c468 <_ZN11Application10resumeGameEv+0x670>
  39cb8c:	e1a00005 	mov	r0, r5
  39cb90:	e08f1001 	add	r1, pc, r1
  39cb94:	eb1c0cc6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cb98:	e1a08000 	mov	r8, r0
  39cb9c:	e2870008 	add	r0, r7, #8	; 0x8
  39cba0:	eb01a25b 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39cba4:	e1a01000 	mov	r1, r0
  39cba8:	e59d0004 	ldr	r0, [sp, #4]
  39cbac:	eb1c0457 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39cbb0:	e59d1004 	ldr	r1, [sp, #4]
  39cbb4:	e1a00008 	mov	r0, r8
  39cbb8:	eb1c0852 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cbbc:	e59d0004 	ldr	r0, [sp, #4]
  39cbc0:	eb1c079f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cbc4:	e51f1760 	ldr	r1, [pc, #-1888]	; 39c46c <_ZN11Application10resumeGameEv+0x674>
  39cbc8:	e1a00005 	mov	r0, r5
  39cbcc:	e08f1001 	add	r1, pc, r1
  39cbd0:	eb1c0cb7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cbd4:	e1a08000 	mov	r8, r0
  39cbd8:	e2870014 	add	r0, r7, #20	; 0x14
  39cbdc:	eb01a24c 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39cbe0:	e1a01000 	mov	r1, r0
  39cbe4:	e59d0010 	ldr	r0, [sp, #16]
  39cbe8:	eb1c0448 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39cbec:	e59d1010 	ldr	r1, [sp, #16]
  39cbf0:	e1a00008 	mov	r0, r8
  39cbf4:	eb1c0843 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cbf8:	e59d0010 	ldr	r0, [sp, #16]
  39cbfc:	eb1c0790 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cc00:	e51f1798 	ldr	r1, [pc, #-1944]	; 39c470 <_ZN11Application10resumeGameEv+0x678>
  39cc04:	e1a00005 	mov	r0, r5
  39cc08:	e08f1001 	add	r1, pc, r1
  39cc0c:	eb1c0ca8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cc10:	e1a08000 	mov	r8, r0
  39cc14:	e2870020 	add	r0, r7, #32	; 0x20
  39cc18:	eb01a242 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  39cc1c:	e1a01000 	mov	r1, r0
  39cc20:	e59d0018 	ldr	r0, [sp, #24]
  39cc24:	eb1c0439 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39cc28:	e59d1018 	ldr	r1, [sp, #24]
  39cc2c:	e1a00008 	mov	r0, r8
  39cc30:	eb1c0834 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cc34:	e59d0018 	ldr	r0, [sp, #24]
  39cc38:	eb1c0781 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cc3c:	e1a00007 	mov	r0, r7
  39cc40:	e1a01005 	mov	r1, r5
  39cc44:	e3a02001 	mov	r2, #1	; 0x1
  39cc48:	eb22500b 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  39cc4c:	e1a00005 	mov	r0, r5
  39cc50:	eb1c077b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cc54:	e59d2008 	ldr	r2, [sp, #8]
  39cc58:	e28d0e55 	add	r0, sp, #1360	; 0x550
  39cc5c:	e59d854c 	ldr	r8, [sp, #1356]
  39cc60:	e2875048 	add	r5, r7, #72	; 0x48
  39cc64:	e2821008 	add	r1, r2, #8	; 0x8
  39cc68:	eb23392a 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  39cc6c:	e59d9550 	ldr	r9, [sp, #1360]
  39cc70:	e2888008 	add	r8, r8, #8	; 0x8
  39cc74:	e1a00009 	mov	r0, r9
  39cc78:	ebff4e39 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  39cc7c:	e1a01009 	mov	r1, r9
  39cc80:	e1a02000 	mov	r2, r0
  39cc84:	e1a00008 	mov	r0, r8
  39cc88:	eb234c3e 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  39cc8c:	e59d0550 	ldr	r0, [sp, #1360]
  39cc90:	e28d1e56 	add	r1, sp, #1376	; 0x560
  39cc94:	e240000c 	sub	r0, r0, #12	; 0xc
  39cc98:	eb2344b6 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  39cc9c:	e1a00005 	mov	r0, r5
  39cca0:	eb156739 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  39cca4:	e5972040 	ldr	r2, [r7, #64]
  39cca8:	e5973038 	ldr	r3, [r7, #56]
  39ccac:	e2422004 	sub	r2, r2, #4	; 0x4
  39ccb0:	e1530002 	cmp	r3, r2
  39ccb4:	0a0003e1 	beq	39dc40 <_ZN11Application10resumeGameEv+0x1e48>
  39ccb8:	e3530000 	cmp	r3, #0	; 0x0
  39ccbc:	159d254c 	ldrne	r2, [sp, #1356]
  39ccc0:	15832000 	strne	r2, [r3]
  39ccc4:	15973038 	ldrne	r3, [r7, #56]
  39ccc8:	e2833004 	add	r3, r3, #4	; 0x4
  39cccc:	e5873038 	str	r3, [r7, #56]
  39ccd0:	e1a00005 	mov	r0, r5
  39ccd4:	eb156730 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  39ccd8:	e1a00006 	mov	r0, r6
  39ccdc:	eb1c0758 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cce0:	e1a0000a 	mov	r0, sl
  39cce4:	eb1c0756 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cce8:	e59d0014 	ldr	r0, [sp, #20]
  39ccec:	eb2332db 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39ccf0:	e59d200c 	ldr	r2, [sp, #12]
  39ccf4:	e7943002 	ldr	r3, [r4, r2]
  39ccf8:	e3a02000 	mov	r2, #0	; 0x0
  39ccfc:	e5c32000 	strb	r2, [r3]
  39cd00:	eafffc4c 	b	39be38 <_ZN11Application10resumeGameEv+0x40>
  39cd04:	ebffd074 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39cd08:	ebffd06d 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39cd0c:	e2507000 	subs	r7, r0, #0	; 0x0
  39cd10:	0a00000f 	beq	39cd54 <_ZN11Application10resumeGameEv+0xf5c>
  39cd14:	e5973000 	ldr	r3, [r7]
  39cd18:	e1a0e00f 	mov	lr, pc
  39cd1c:	e593f008 	ldr	pc, [r3, #8]
  39cd20:	e3500000 	cmp	r0, #0	; 0x0
  39cd24:	0a00000a 	beq	39cd54 <_ZN11Application10resumeGameEv+0xf5c>
  39cd28:	e51f28bc 	ldr	r2, [pc, #-2236]	; 39c474 <_ZN11Application10resumeGameEv+0x67c>
  39cd2c:	e7943002 	ldr	r3, [r4, r2]
  39cd30:	e1500003 	cmp	r0, r3
  39cd34:	1a000003 	bne	39cd48 <_ZN11Application10resumeGameEv+0xf50>
  39cd38:	ea000006 	b	39cd58 <_ZN11Application10resumeGameEv+0xf60>
  39cd3c:	e7943002 	ldr	r3, [r4, r2]
  39cd40:	e1500003 	cmp	r0, r3
  39cd44:	0a000003 	beq	39cd58 <_ZN11Application10resumeGameEv+0xf60>
  39cd48:	e5900004 	ldr	r0, [r0, #4]
  39cd4c:	e3500000 	cmp	r0, #0	; 0x0
  39cd50:	1afffff9 	bne	39cd3c <_ZN11Application10resumeGameEv+0xf44>
  39cd54:	e3a07000 	mov	r7, #0	; 0x0
  39cd58:	e1a00007 	mov	r0, r7
  39cd5c:	e5973000 	ldr	r3, [r7]
  39cd60:	e3a01000 	mov	r1, #0	; 0x0
  39cd64:	e1a0e00f 	mov	lr, pc
  39cd68:	e593f018 	ldr	pc, [r3, #24]
  39cd6c:	eafffc39 	b	39be58 <_ZN11Application10resumeGameEv+0x60>
  39cd70:	ebffcfaa 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39cd74:	eb06f907 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  39cd78:	e2507000 	subs	r7, r0, #0	; 0x0
  39cd7c:	0afffc59 	beq	39bee8 <_ZN11Application10resumeGameEv+0xf0>
  39cd80:	eafffc51 	b	39becc <_ZN11Application10resumeGameEv+0xd4>
  39cd84:	e3a02000 	mov	r2, #0	; 0x0
  39cd88:	e3a03000 	mov	r3, #0	; 0x0
  39cd8c:	e1cd21f8 	strd	r2, [sp, #24]
  39cd90:	eafffcb4 	b	39c068 <_ZN11Application10resumeGameEv+0x270>
  39cd94:	e51f0924 	ldr	r0, [pc, #-2340]	; 39c478 <_ZN11Application10resumeGameEv+0x680>
  39cd98:	e08f0000 	add	r0, pc, r0
  39cd9c:	ebff4e89 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  39cda0:	e3073b16 	movw	r3, #31510	; 0x7b16
  39cda4:	e3403001 	movt	r3, #1	; 0x1
  39cda8:	e7c57003 	strb	r7, [r5, r3]
  39cdac:	eafffc93 	b	39c000 <_ZN11Application10resumeGameEv+0x208>
  39cdb0:	eb224f9a 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  39cdb4:	e1a07000 	mov	r7, r0
  39cdb8:	ebffb770 	bl	38ab80 <_ZN11Application7getTimeEv>
  39cdbc:	e28d3048 	add	r3, sp, #72	; 0x48
  39cdc0:	e58d3008 	str	r3, [sp, #8]
  39cdc4:	e51f3950 	ldr	r3, [pc, #-2384]	; 39c47c <_ZN11Application10resumeGameEv+0x684>
  39cdc8:	e59d2008 	ldr	r2, [sp, #8]
  39cdcc:	e7943003 	ldr	r3, [r4, r3]
  39cdd0:	e2422004 	sub	r2, r2, #4	; 0x4
  39cdd4:	e58d2014 	str	r2, [sp, #20]
  39cdd8:	ed937b00 	vldr	d7, [r3]
  39cddc:	ee050a10 	fmsr	s10, r0
  39cde0:	eeb86b45 	fuitod	d6, s10
  39cde4:	ee366b47 	fsubd	d6, d6, d7
  39cde8:	ed9f7bf4 	vldr	d7, [pc, #976]	; 39d1c0 <_ZN11Application10resumeGameEv+0x13c8>
  39cdec:	ee866b07 	fdivd	d6, d6, d7
  39cdf0:	eeb67b00 	fconstd	d7, #96
  39cdf4:	ee365b07 	faddd	d5, d6, d7
  39cdf8:	ec510b15 	vmov	r0, r1, d5
  39cdfc:	ebff50f6 	bl	3711dc <_ZN3glf11GlobalsBaseD1Ev-0x36c>
  39ce00:	e59f23c0 	ldr	r2, [pc, #960]	; 39d1c8 <_ZN11Application10resumeGameEv+0x13d0>
  39ce04:	e7943005 	ldr	r3, [r4, r5]
  39ce08:	e302c3d5 	movw	ip, #9173	; 0x23d5
  39ce0c:	e58dc54c 	str	ip, [sp, #1356]
  39ce10:	e5933000 	ldr	r3, [r3]
  39ce14:	e58d3010 	str	r3, [sp, #16]
  39ce18:	e1cd02f8 	strd	r0, [sp, #40]
  39ce1c:	e7941002 	ldr	r1, [r4, r2]
  39ce20:	e59f23a4 	ldr	r2, [pc, #932]	; 39d1cc <_ZN11Application10resumeGameEv+0x13d4>
  39ce24:	e59d0014 	ldr	r0, [sp, #20]
  39ce28:	e5911000 	ldr	r1, [r1]
  39ce2c:	e7942002 	ldr	r2, [r4, r2]
  39ce30:	e58d1024 	str	r1, [sp, #36]
  39ce34:	e5922000 	ldr	r2, [r2]
  39ce38:	e58d2020 	str	r2, [sp, #32]
  39ce3c:	eb01f576 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  39ce40:	e597305c 	ldr	r3, [r7, #92]
  39ce44:	e2870058 	add	r0, r7, #88	; 0x58
  39ce48:	e1a01000 	mov	r1, r0
  39ce4c:	e3530000 	cmp	r3, #0	; 0x0
  39ce50:	0a000007 	beq	39ce74 <_ZN11Application10resumeGameEv+0x107c>
  39ce54:	e59d254c 	ldr	r2, [sp, #1356]
  39ce58:	e593c010 	ldr	ip, [r3, #16]
  39ce5c:	e15c0002 	cmp	ip, r2
  39ce60:	a1a01003 	movge	r1, r3
  39ce64:	b593300c 	ldrlt	r3, [r3, #12]
  39ce68:	a5933008 	ldrge	r3, [r3, #8]
  39ce6c:	e3530000 	cmp	r3, #0	; 0x0
  39ce70:	1afffff8 	bne	39ce58 <_ZN11Application10resumeGameEv+0x1060>
  39ce74:	e1500001 	cmp	r0, r1
  39ce78:	0a000003 	beq	39ce8c <_ZN11Application10resumeGameEv+0x1094>
  39ce7c:	e5913010 	ldr	r3, [r1, #16]
  39ce80:	e59d254c 	ldr	r2, [sp, #1356]
  39ce84:	e1520003 	cmp	r2, r3
  39ce88:	aa000000 	bge	39ce90 <_ZN11Application10resumeGameEv+0x1098>
  39ce8c:	e1a01000 	mov	r1, r0
  39ce90:	e1500001 	cmp	r0, r1
  39ce94:	0a000366 	beq	39dc34 <_ZN11Application10resumeGameEv+0x1e3c>
  39ce98:	e28d1d15 	add	r1, sp, #1344	; 0x540
  39ce9c:	e2870054 	add	r0, r7, #84	; 0x54
  39cea0:	e281100c 	add	r1, r1, #12	; 0xc
  39cea4:	e28dae31 	add	sl, sp, #784	; 0x310
  39cea8:	eb01a12e 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  39ceac:	e28d2e2b 	add	r2, sp, #688	; 0x2b0
  39ceb0:	e58d200c 	str	r2, [sp, #12]
  39ceb4:	e3a01007 	mov	r1, #7	; 0x7
  39ceb8:	e28dbe2e 	add	fp, sp, #736	; 0x2e0
  39cebc:	e28d9e2d 	add	r9, sp, #720	; 0x2d0
  39cec0:	e28d8d0b 	add	r8, sp, #704	; 0x2c0
  39cec4:	e28d6c03 	add	r6, sp, #768	; 0x300
  39cec8:	e5900000 	ldr	r0, [r0]
  39cecc:	e58d0004 	str	r0, [sp, #4]
  39ced0:	e1a0000a 	mov	r0, sl
  39ced4:	eb1c0359 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39ced8:	e59f12f0 	ldr	r1, [pc, #752]	; 39d1d0 <_ZN11Application10resumeGameEv+0x13d8>
  39cedc:	e1a0000a 	mov	r0, sl
  39cee0:	e59d5004 	ldr	r5, [sp, #4]
  39cee4:	e08f1001 	add	r1, pc, r1
  39cee8:	eb1c0bf1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ceec:	e59d154c 	ldr	r1, [sp, #1356]
  39cef0:	e1a03000 	mov	r3, r0
  39cef4:	e1a0000b 	mov	r0, fp
  39cef8:	e58d3000 	str	r3, [sp]
  39cefc:	eb1c0383 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39cf00:	e59d3000 	ldr	r3, [sp]
  39cf04:	e1a0100b 	mov	r1, fp
  39cf08:	e1a00003 	mov	r0, r3
  39cf0c:	eb1c077d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cf10:	e1a0000b 	mov	r0, fp
  39cf14:	eb1c06ca 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cf18:	e59f12b4 	ldr	r1, [pc, #692]	; 39d1d4 <_ZN11Application10resumeGameEv+0x13dc>
  39cf1c:	e1a0000a 	mov	r0, sl
  39cf20:	e08f1001 	add	r1, pc, r1
  39cf24:	eb1c0be2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cf28:	e59f12a8 	ldr	r1, [pc, #680]	; 39d1d8 <_ZN11Application10resumeGameEv+0x13e0>
  39cf2c:	e08f1001 	add	r1, pc, r1
  39cf30:	e1a0b000 	mov	fp, r0
  39cf34:	e1a00009 	mov	r0, r9
  39cf38:	eb1c03c8 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39cf3c:	e1a01009 	mov	r1, r9
  39cf40:	e1a0000b 	mov	r0, fp
  39cf44:	eb1c076f 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cf48:	e1a00009 	mov	r0, r9
  39cf4c:	eb1c06bc 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cf50:	e59f1284 	ldr	r1, [pc, #644]	; 39d1dc <_ZN11Application10resumeGameEv+0x13e4>
  39cf54:	e1a0000a 	mov	r0, sl
  39cf58:	e08f1001 	add	r1, pc, r1
  39cf5c:	eb1c0bd4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cf60:	e59f1278 	ldr	r1, [pc, #632]	; 39d1e0 <_ZN11Application10resumeGameEv+0x13e8>
  39cf64:	e08f1001 	add	r1, pc, r1
  39cf68:	e1a09000 	mov	r9, r0
  39cf6c:	e1a00008 	mov	r0, r8
  39cf70:	eb1c03ba 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39cf74:	e1a01008 	mov	r1, r8
  39cf78:	e1a00009 	mov	r0, r9
  39cf7c:	eb1c0761 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cf80:	e1a00008 	mov	r0, r8
  39cf84:	eb1c06ae 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cf88:	e3a01007 	mov	r1, #7	; 0x7
  39cf8c:	e1a00006 	mov	r0, r6
  39cf90:	eb1c032a 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39cf94:	e59f1248 	ldr	r1, [pc, #584]	; 39d1e4 <_ZN11Application10resumeGameEv+0x13ec>
  39cf98:	e1a00006 	mov	r0, r6
  39cf9c:	e08f1001 	add	r1, pc, r1
  39cfa0:	eb1c0bc3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cfa4:	e2871098 	add	r1, r7, #152	; 0x98
  39cfa8:	e1a08000 	mov	r8, r0
  39cfac:	e59d000c 	ldr	r0, [sp, #12]
  39cfb0:	eb1c0484 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  39cfb4:	e1a00008 	mov	r0, r8
  39cfb8:	e59d100c 	ldr	r1, [sp, #12]
  39cfbc:	eb1c0751 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39cfc0:	e59d000c 	ldr	r0, [sp, #12]
  39cfc4:	eb1c069e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39cfc8:	e5b5801c 	ldr	r8, [r5, #28]!
  39cfcc:	e1580005 	cmp	r8, r5
  39cfd0:	0a000025 	beq	39d06c <_ZN11Application10resumeGameEv+0x1274>
  39cfd4:	e5983008 	ldr	r3, [r8, #8]
  39cfd8:	e3530000 	cmp	r3, #0	; 0x0
  39cfdc:	0a00000c 	beq	39d014 <_ZN11Application10resumeGameEv+0x121c>
  39cfe0:	e5931004 	ldr	r1, [r3, #4]
  39cfe4:	e1a00006 	mov	r0, r6
  39cfe8:	eb1c0bb1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39cfec:	e28d9e2a 	add	r9, sp, #672	; 0x2a0
  39cff0:	e1cd22d8 	ldrd	r2, [sp, #40]
  39cff4:	e1a0b000 	mov	fp, r0
  39cff8:	e1a00009 	mov	r0, r9
  39cffc:	eb1c035b 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  39d000:	e1a0000b 	mov	r0, fp
  39d004:	e1a01009 	mov	r1, r9
  39d008:	eb1c073e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d00c:	e1a00009 	mov	r0, r9
  39d010:	eb1c068b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d014:	e1580005 	cmp	r8, r5
  39d018:	0a000013 	beq	39d06c <_ZN11Application10resumeGameEv+0x1274>
  39d01c:	e5988000 	ldr	r8, [r8]
  39d020:	e1550008 	cmp	r5, r8
  39d024:	01a08005 	moveq	r8, r5
  39d028:	0a00000f 	beq	39d06c <_ZN11Application10resumeGameEv+0x1274>
  39d02c:	e5983008 	ldr	r3, [r8, #8]
  39d030:	e3530000 	cmp	r3, #0	; 0x0
  39d034:	0a00000c 	beq	39d06c <_ZN11Application10resumeGameEv+0x1274>
  39d038:	e5931004 	ldr	r1, [r3, #4]
  39d03c:	e1a00006 	mov	r0, r6
  39d040:	eb1c0b9b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d044:	e28d9e29 	add	r9, sp, #656	; 0x290
  39d048:	e59d1024 	ldr	r1, [sp, #36]
  39d04c:	e1a0b000 	mov	fp, r0
  39d050:	e1a00009 	mov	r0, r9
  39d054:	eb1c0339 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  39d058:	e1a0000b 	mov	r0, fp
  39d05c:	e1a01009 	mov	r1, r9
  39d060:	eb1c0728 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d064:	e1a00009 	mov	r0, r9
  39d068:	eb1c0675 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d06c:	e1550008 	cmp	r5, r8
  39d070:	0a000272 	beq	39da40 <_ZN11Application10resumeGameEv+0x1c48>
  39d074:	e5988000 	ldr	r8, [r8]
  39d078:	e1550008 	cmp	r5, r8
  39d07c:	0a00026f 	beq	39da40 <_ZN11Application10resumeGameEv+0x1c48>
  39d080:	e5983008 	ldr	r3, [r8, #8]
  39d084:	e3530000 	cmp	r3, #0	; 0x0
  39d088:	0a00000c 	beq	39d0c0 <_ZN11Application10resumeGameEv+0x12c8>
  39d08c:	e5931004 	ldr	r1, [r3, #4]
  39d090:	e1a00006 	mov	r0, r6
  39d094:	eb1c0b86 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d098:	e28d9d0a 	add	r9, sp, #640	; 0x280
  39d09c:	e59d1020 	ldr	r1, [sp, #32]
  39d0a0:	e1a0b000 	mov	fp, r0
  39d0a4:	e1a00009 	mov	r0, r9
  39d0a8:	eb1c0324 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  39d0ac:	e1a0000b 	mov	r0, fp
  39d0b0:	e1a01009 	mov	r1, r9
  39d0b4:	eb1c0713 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d0b8:	e1a00009 	mov	r0, r9
  39d0bc:	eb1c0660 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d0c0:	e1550008 	cmp	r5, r8
  39d0c4:	0a0002d8 	beq	39dc2c <_ZN11Application10resumeGameEv+0x1e34>
  39d0c8:	e5988000 	ldr	r8, [r8]
  39d0cc:	e1550008 	cmp	r5, r8
  39d0d0:	0a0002d5 	beq	39dc2c <_ZN11Application10resumeGameEv+0x1e34>
  39d0d4:	e5983008 	ldr	r3, [r8, #8]
  39d0d8:	e3530000 	cmp	r3, #0	; 0x0
  39d0dc:	0a00000c 	beq	39d114 <_ZN11Application10resumeGameEv+0x131c>
  39d0e0:	e5931004 	ldr	r1, [r3, #4]
  39d0e4:	e1a00006 	mov	r0, r6
  39d0e8:	eb1c0b71 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d0ec:	e28d9e27 	add	r9, sp, #624	; 0x270
  39d0f0:	e1cd21d8 	ldrd	r2, [sp, #24]
  39d0f4:	e1a0b000 	mov	fp, r0
  39d0f8:	e1a00009 	mov	r0, r9
  39d0fc:	eb1c031b 	bl	a9dd70 <_ZN4Json5ValueC1Ed>
  39d100:	e1a0000b 	mov	r0, fp
  39d104:	e1a01009 	mov	r1, r9
  39d108:	eb1c06fe 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d10c:	e1a00009 	mov	r0, r9
  39d110:	eb1c064b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d114:	e1550008 	cmp	r5, r8
  39d118:	0a0002c1 	beq	39dc24 <_ZN11Application10resumeGameEv+0x1e2c>
  39d11c:	e5988000 	ldr	r8, [r8]
  39d120:	e1550008 	cmp	r5, r8
  39d124:	0a0002be 	beq	39dc24 <_ZN11Application10resumeGameEv+0x1e2c>
  39d128:	e5983008 	ldr	r3, [r8, #8]
  39d12c:	e3530000 	cmp	r3, #0	; 0x0
  39d130:	0a00000c 	beq	39d168 <_ZN11Application10resumeGameEv+0x1370>
  39d134:	e5931004 	ldr	r1, [r3, #4]
  39d138:	e1a00006 	mov	r0, r6
  39d13c:	eb1c0b5c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d140:	e28d9e26 	add	r9, sp, #608	; 0x260
  39d144:	e59d1010 	ldr	r1, [sp, #16]
  39d148:	e1a0b000 	mov	fp, r0
  39d14c:	e1a00009 	mov	r0, r9
  39d150:	eb1c02ee 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d154:	e1a0000b 	mov	r0, fp
  39d158:	e1a01009 	mov	r1, r9
  39d15c:	eb1c06e9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d160:	e1a00009 	mov	r0, r9
  39d164:	eb1c0636 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d168:	e1550008 	cmp	r5, r8
  39d16c:	0a0002aa 	beq	39dc1c <_ZN11Application10resumeGameEv+0x1e24>
  39d170:	e5988000 	ldr	r8, [r8]
  39d174:	e1550008 	cmp	r5, r8
  39d178:	0a0002a7 	beq	39dc1c <_ZN11Application10resumeGameEv+0x1e24>
  39d17c:	e5983008 	ldr	r3, [r8, #8]
  39d180:	e3530000 	cmp	r3, #0	; 0x0
  39d184:	0a000035 	beq	39d260 <_ZN11Application10resumeGameEv+0x1468>
  39d188:	e5931004 	ldr	r1, [r3, #4]
  39d18c:	e1a00006 	mov	r0, r6
  39d190:	eb1c0b47 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d194:	e28d9e25 	add	r9, sp, #592	; 0x250
  39d198:	e3a01000 	mov	r1, #0	; 0x0
  39d19c:	e1a0b000 	mov	fp, r0
  39d1a0:	e1a00009 	mov	r0, r9
  39d1a4:	eb1c02d9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d1a8:	e1a0000b 	mov	r0, fp
  39d1ac:	e1a01009 	mov	r1, r9
  39d1b0:	eb1c06d4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d1b4:	e1a00009 	mov	r0, r9
  39d1b8:	eb1c0621 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d1bc:	ea000027 	b	39d260 <_ZN11Application10resumeGameEv+0x1468>
  39d1c0:	00000000 	.word	0x00000000
  39d1c4:	408f4000 	.word	0x408f4000
  39d1c8:	000036dc 	.word	0x000036dc
  39d1cc:	00001304 	.word	0x00001304
  39d1d0:	00a16114 	.word	0x00a16114
  39d1d4:	009c7f54 	.word	0x009c7f54
  39d1d8:	0098d400 	.word	0x0098d400
  39d1dc:	0098d3e4 	.word	0x0098d3e4
  39d1e0:	0098d3e0 	.word	0x0098d3e0
  39d1e4:	009f37a4 	.word	0x009f37a4
  39d1e8:	00a008b4 	.word	0x00a008b4
  39d1ec:	00004b4c 	.word	0x00004b4c
  39d1f0:	0098cc20 	.word	0x0098cc20
  39d1f4:	009f3444 	.word	0x009f3444
  39d1f8:	0098cbe4 	.word	0x0098cbe4
  39d1fc:	0098cb94 	.word	0x0098cb94
  39d200:	00a11414 	.word	0x00a11414
  39d204:	0098cb48 	.word	0x0098cb48
  39d208:	000012c8 	.word	0x000012c8
  39d20c:	0098cb10 	.word	0x0098cb10
  39d210:	0098cae8 	.word	0x0098cae8
  39d214:	0098cabc 	.word	0x0098cabc
  39d218:	0098ca94 	.word	0x0098ca94
  39d21c:	0098cd0c 	.word	0x0098cd0c
  39d220:	0098c854 	.word	0x0098c854
  39d224:	00a00468 	.word	0x00a00468
  39d228:	009d6974 	.word	0x009d6974
  39d22c:	0098c708 	.word	0x0098c708
  39d230:	00a00318 	.word	0x00a00318
  39d234:	009d6824 	.word	0x009d6824
  39d238:	00004318 	.word	0x00004318
  39d23c:	000007a0 	.word	0x000007a0
  39d240:	00003b60 	.word	0x00003b60
  39d244:	000014d0 	.word	0x000014d0
  39d248:	000047d0 	.word	0x000047d0
  39d24c:	000032ac 	.word	0x000032ac
  39d250:	000006b4 	.word	0x000006b4
  39d254:	000040f4 	.word	0x000040f4
  39d258:	00001460 	.word	0x00001460
  39d25c:	0098c7b8 	.word	0x0098c7b8
  39d260:	e1550008 	cmp	r5, r8
  39d264:	0a00026a 	beq	39dc14 <_ZN11Application10resumeGameEv+0x1e1c>
  39d268:	e5988000 	ldr	r8, [r8]
  39d26c:	e1550008 	cmp	r5, r8
  39d270:	0a000267 	beq	39dc14 <_ZN11Application10resumeGameEv+0x1e1c>
  39d274:	e5983008 	ldr	r3, [r8, #8]
  39d278:	e3530000 	cmp	r3, #0	; 0x0
  39d27c:	0a00000c 	beq	39d2b4 <_ZN11Application10resumeGameEv+0x14bc>
  39d280:	e5931004 	ldr	r1, [r3, #4]
  39d284:	e1a00006 	mov	r0, r6
  39d288:	eb1c0b09 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d28c:	e28d9d09 	add	r9, sp, #576	; 0x240
  39d290:	e3a01000 	mov	r1, #0	; 0x0
  39d294:	e1a0b000 	mov	fp, r0
  39d298:	e1a00009 	mov	r0, r9
  39d29c:	eb1c029b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d2a0:	e1a0000b 	mov	r0, fp
  39d2a4:	e1a01009 	mov	r1, r9
  39d2a8:	eb1c0696 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d2ac:	e1a00009 	mov	r0, r9
  39d2b0:	eb1c05e3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d2b4:	e1550008 	cmp	r5, r8
  39d2b8:	0a00024b 	beq	39dbec <_ZN11Application10resumeGameEv+0x1df4>
  39d2bc:	e5988000 	ldr	r8, [r8]
  39d2c0:	e1550008 	cmp	r5, r8
  39d2c4:	0a000248 	beq	39dbec <_ZN11Application10resumeGameEv+0x1df4>
  39d2c8:	e5983008 	ldr	r3, [r8, #8]
  39d2cc:	e3530000 	cmp	r3, #0	; 0x0
  39d2d0:	0a00000c 	beq	39d308 <_ZN11Application10resumeGameEv+0x1510>
  39d2d4:	e5931004 	ldr	r1, [r3, #4]
  39d2d8:	e1a00006 	mov	r0, r6
  39d2dc:	eb1c0af4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d2e0:	e28d9e23 	add	r9, sp, #560	; 0x230
  39d2e4:	e3a01000 	mov	r1, #0	; 0x0
  39d2e8:	e1a0b000 	mov	fp, r0
  39d2ec:	e1a00009 	mov	r0, r9
  39d2f0:	eb1c0286 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d2f4:	e1a0000b 	mov	r0, fp
  39d2f8:	e1a01009 	mov	r1, r9
  39d2fc:	eb1c0681 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d300:	e1a00009 	mov	r0, r9
  39d304:	eb1c05ce 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d308:	e1550008 	cmp	r5, r8
  39d30c:	0a000234 	beq	39dbe4 <_ZN11Application10resumeGameEv+0x1dec>
  39d310:	e5988000 	ldr	r8, [r8]
  39d314:	e1550008 	cmp	r5, r8
  39d318:	0a000231 	beq	39dbe4 <_ZN11Application10resumeGameEv+0x1dec>
  39d31c:	e5983008 	ldr	r3, [r8, #8]
  39d320:	e3530000 	cmp	r3, #0	; 0x0
  39d324:	0a00000c 	beq	39d35c <_ZN11Application10resumeGameEv+0x1564>
  39d328:	e5931004 	ldr	r1, [r3, #4]
  39d32c:	e1a00006 	mov	r0, r6
  39d330:	eb1c0adf 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d334:	e28d9e22 	add	r9, sp, #544	; 0x220
  39d338:	e3a01000 	mov	r1, #0	; 0x0
  39d33c:	e1a0b000 	mov	fp, r0
  39d340:	e1a00009 	mov	r0, r9
  39d344:	eb1c0271 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d348:	e1a0000b 	mov	r0, fp
  39d34c:	e1a01009 	mov	r1, r9
  39d350:	eb1c066c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d354:	e1a00009 	mov	r0, r9
  39d358:	eb1c05b9 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d35c:	e1550008 	cmp	r5, r8
  39d360:	0a00021d 	beq	39dbdc <_ZN11Application10resumeGameEv+0x1de4>
  39d364:	e5988000 	ldr	r8, [r8]
  39d368:	e1550008 	cmp	r5, r8
  39d36c:	0a00021a 	beq	39dbdc <_ZN11Application10resumeGameEv+0x1de4>
  39d370:	e5983008 	ldr	r3, [r8, #8]
  39d374:	e3530000 	cmp	r3, #0	; 0x0
  39d378:	0a00000c 	beq	39d3b0 <_ZN11Application10resumeGameEv+0x15b8>
  39d37c:	e5931004 	ldr	r1, [r3, #4]
  39d380:	e1a00006 	mov	r0, r6
  39d384:	eb1c0aca 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d388:	e28d9e21 	add	r9, sp, #528	; 0x210
  39d38c:	e3a01000 	mov	r1, #0	; 0x0
  39d390:	e1a0b000 	mov	fp, r0
  39d394:	e1a00009 	mov	r0, r9
  39d398:	eb1c025c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d39c:	e1a0000b 	mov	r0, fp
  39d3a0:	e1a01009 	mov	r1, r9
  39d3a4:	eb1c0657 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d3a8:	e1a00009 	mov	r0, r9
  39d3ac:	eb1c05a4 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d3b0:	e1550008 	cmp	r5, r8
  39d3b4:	0a000206 	beq	39dbd4 <_ZN11Application10resumeGameEv+0x1ddc>
  39d3b8:	e5988000 	ldr	r8, [r8]
  39d3bc:	e1550008 	cmp	r5, r8
  39d3c0:	0a000203 	beq	39dbd4 <_ZN11Application10resumeGameEv+0x1ddc>
  39d3c4:	e5983008 	ldr	r3, [r8, #8]
  39d3c8:	e3530000 	cmp	r3, #0	; 0x0
  39d3cc:	0a00000c 	beq	39d404 <_ZN11Application10resumeGameEv+0x160c>
  39d3d0:	e5931004 	ldr	r1, [r3, #4]
  39d3d4:	e1a00006 	mov	r0, r6
  39d3d8:	eb1c0ab5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d3dc:	e28d9c02 	add	r9, sp, #512	; 0x200
  39d3e0:	e3a01000 	mov	r1, #0	; 0x0
  39d3e4:	e1a0b000 	mov	fp, r0
  39d3e8:	e1a00009 	mov	r0, r9
  39d3ec:	eb1c0247 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d3f0:	e1a0000b 	mov	r0, fp
  39d3f4:	e1a01009 	mov	r1, r9
  39d3f8:	eb1c0642 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d3fc:	e1a00009 	mov	r0, r9
  39d400:	eb1c058f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d404:	e1550008 	cmp	r5, r8
  39d408:	0a0001ef 	beq	39dbcc <_ZN11Application10resumeGameEv+0x1dd4>
  39d40c:	e5988000 	ldr	r8, [r8]
  39d410:	e1550008 	cmp	r5, r8
  39d414:	0a0001ec 	beq	39dbcc <_ZN11Application10resumeGameEv+0x1dd4>
  39d418:	e5983008 	ldr	r3, [r8, #8]
  39d41c:	e3530000 	cmp	r3, #0	; 0x0
  39d420:	0a00000c 	beq	39d458 <_ZN11Application10resumeGameEv+0x1660>
  39d424:	e5931004 	ldr	r1, [r3, #4]
  39d428:	e1a00006 	mov	r0, r6
  39d42c:	eb1c0aa0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d430:	e28d9e1f 	add	r9, sp, #496	; 0x1f0
  39d434:	e3a01000 	mov	r1, #0	; 0x0
  39d438:	e1a0b000 	mov	fp, r0
  39d43c:	e1a00009 	mov	r0, r9
  39d440:	eb1c0232 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d444:	e1a0000b 	mov	r0, fp
  39d448:	e1a01009 	mov	r1, r9
  39d44c:	eb1c062d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d450:	e1a00009 	mov	r0, r9
  39d454:	eb1c057a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d458:	e1550008 	cmp	r5, r8
  39d45c:	0a0001d8 	beq	39dbc4 <_ZN11Application10resumeGameEv+0x1dcc>
  39d460:	e5988000 	ldr	r8, [r8]
  39d464:	e1550008 	cmp	r5, r8
  39d468:	0a0001d5 	beq	39dbc4 <_ZN11Application10resumeGameEv+0x1dcc>
  39d46c:	e5983008 	ldr	r3, [r8, #8]
  39d470:	e3530000 	cmp	r3, #0	; 0x0
  39d474:	0a00000c 	beq	39d4ac <_ZN11Application10resumeGameEv+0x16b4>
  39d478:	e5931004 	ldr	r1, [r3, #4]
  39d47c:	e1a00006 	mov	r0, r6
  39d480:	eb1c0a8b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d484:	e28d9e1e 	add	r9, sp, #480	; 0x1e0
  39d488:	e3a01000 	mov	r1, #0	; 0x0
  39d48c:	e1a0b000 	mov	fp, r0
  39d490:	e1a00009 	mov	r0, r9
  39d494:	eb1c021d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d498:	e1a0000b 	mov	r0, fp
  39d49c:	e1a01009 	mov	r1, r9
  39d4a0:	eb1c0618 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d4a4:	e1a00009 	mov	r0, r9
  39d4a8:	eb1c0565 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d4ac:	e1550008 	cmp	r5, r8
  39d4b0:	0a0001c1 	beq	39dbbc <_ZN11Application10resumeGameEv+0x1dc4>
  39d4b4:	e5988000 	ldr	r8, [r8]
  39d4b8:	e1550008 	cmp	r5, r8
  39d4bc:	0a0001be 	beq	39dbbc <_ZN11Application10resumeGameEv+0x1dc4>
  39d4c0:	e5983008 	ldr	r3, [r8, #8]
  39d4c4:	e3530000 	cmp	r3, #0	; 0x0
  39d4c8:	0a00000c 	beq	39d500 <_ZN11Application10resumeGameEv+0x1708>
  39d4cc:	e5931004 	ldr	r1, [r3, #4]
  39d4d0:	e1a00006 	mov	r0, r6
  39d4d4:	eb1c0a76 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d4d8:	e28d9e1d 	add	r9, sp, #464	; 0x1d0
  39d4dc:	e3a01000 	mov	r1, #0	; 0x0
  39d4e0:	e1a0b000 	mov	fp, r0
  39d4e4:	e1a00009 	mov	r0, r9
  39d4e8:	eb1c0208 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d4ec:	e1a0000b 	mov	r0, fp
  39d4f0:	e1a01009 	mov	r1, r9
  39d4f4:	eb1c0603 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d4f8:	e1a00009 	mov	r0, r9
  39d4fc:	eb1c0550 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d500:	e1550008 	cmp	r5, r8
  39d504:	0a0001aa 	beq	39dbb4 <_ZN11Application10resumeGameEv+0x1dbc>
  39d508:	e5988000 	ldr	r8, [r8]
  39d50c:	e1550008 	cmp	r5, r8
  39d510:	0a0001a7 	beq	39dbb4 <_ZN11Application10resumeGameEv+0x1dbc>
  39d514:	e5983008 	ldr	r3, [r8, #8]
  39d518:	e3530000 	cmp	r3, #0	; 0x0
  39d51c:	0a00000c 	beq	39d554 <_ZN11Application10resumeGameEv+0x175c>
  39d520:	e5931004 	ldr	r1, [r3, #4]
  39d524:	e1a00006 	mov	r0, r6
  39d528:	eb1c0a61 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d52c:	e28d9d07 	add	r9, sp, #448	; 0x1c0
  39d530:	e3a01000 	mov	r1, #0	; 0x0
  39d534:	e1a0b000 	mov	fp, r0
  39d538:	e1a00009 	mov	r0, r9
  39d53c:	eb1c01f3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d540:	e1a0000b 	mov	r0, fp
  39d544:	e1a01009 	mov	r1, r9
  39d548:	eb1c05ee 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d54c:	e1a00009 	mov	r0, r9
  39d550:	eb1c053b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d554:	e1550008 	cmp	r5, r8
  39d558:	0a0001ab 	beq	39dc0c <_ZN11Application10resumeGameEv+0x1e14>
  39d55c:	e5988000 	ldr	r8, [r8]
  39d560:	e1550008 	cmp	r5, r8
  39d564:	0a0001a8 	beq	39dc0c <_ZN11Application10resumeGameEv+0x1e14>
  39d568:	e5983008 	ldr	r3, [r8, #8]
  39d56c:	e3530000 	cmp	r3, #0	; 0x0
  39d570:	0a00000c 	beq	39d5a8 <_ZN11Application10resumeGameEv+0x17b0>
  39d574:	e5931004 	ldr	r1, [r3, #4]
  39d578:	e1a00006 	mov	r0, r6
  39d57c:	eb1c0a4c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d580:	e28d9e1b 	add	r9, sp, #432	; 0x1b0
  39d584:	e3a01000 	mov	r1, #0	; 0x0
  39d588:	e1a0b000 	mov	fp, r0
  39d58c:	e1a00009 	mov	r0, r9
  39d590:	eb1c01de 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d594:	e1a0000b 	mov	r0, fp
  39d598:	e1a01009 	mov	r1, r9
  39d59c:	eb1c05d9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d5a0:	e1a00009 	mov	r0, r9
  39d5a4:	eb1c0526 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d5a8:	e1550008 	cmp	r5, r8
  39d5ac:	0a000194 	beq	39dc04 <_ZN11Application10resumeGameEv+0x1e0c>
  39d5b0:	e5988000 	ldr	r8, [r8]
  39d5b4:	e1550008 	cmp	r5, r8
  39d5b8:	0a000191 	beq	39dc04 <_ZN11Application10resumeGameEv+0x1e0c>
  39d5bc:	e5983008 	ldr	r3, [r8, #8]
  39d5c0:	e3530000 	cmp	r3, #0	; 0x0
  39d5c4:	0a00000c 	beq	39d5fc <_ZN11Application10resumeGameEv+0x1804>
  39d5c8:	e5931004 	ldr	r1, [r3, #4]
  39d5cc:	e1a00006 	mov	r0, r6
  39d5d0:	eb1c0a37 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d5d4:	e28d9e1a 	add	r9, sp, #416	; 0x1a0
  39d5d8:	e3a01000 	mov	r1, #0	; 0x0
  39d5dc:	e1a0b000 	mov	fp, r0
  39d5e0:	e1a00009 	mov	r0, r9
  39d5e4:	eb1c01c9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d5e8:	e1a0000b 	mov	r0, fp
  39d5ec:	e1a01009 	mov	r1, r9
  39d5f0:	eb1c05c4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d5f4:	e1a00009 	mov	r0, r9
  39d5f8:	eb1c0511 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d5fc:	e1550008 	cmp	r5, r8
  39d600:	0a00017d 	beq	39dbfc <_ZN11Application10resumeGameEv+0x1e04>
  39d604:	e5988000 	ldr	r8, [r8]
  39d608:	e1550008 	cmp	r5, r8
  39d60c:	0a00017a 	beq	39dbfc <_ZN11Application10resumeGameEv+0x1e04>
  39d610:	e5983008 	ldr	r3, [r8, #8]
  39d614:	e3530000 	cmp	r3, #0	; 0x0
  39d618:	0a00000c 	beq	39d650 <_ZN11Application10resumeGameEv+0x1858>
  39d61c:	e5931004 	ldr	r1, [r3, #4]
  39d620:	e1a00006 	mov	r0, r6
  39d624:	eb1c0a22 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d628:	e28d9e19 	add	r9, sp, #400	; 0x190
  39d62c:	e3a01000 	mov	r1, #0	; 0x0
  39d630:	e1a0b000 	mov	fp, r0
  39d634:	e1a00009 	mov	r0, r9
  39d638:	eb1c01b4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d63c:	e1a0000b 	mov	r0, fp
  39d640:	e1a01009 	mov	r1, r9
  39d644:	eb1c05af 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d648:	e1a00009 	mov	r0, r9
  39d64c:	eb1c04fc 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d650:	e1550008 	cmp	r5, r8
  39d654:	0a000166 	beq	39dbf4 <_ZN11Application10resumeGameEv+0x1dfc>
  39d658:	e5988000 	ldr	r8, [r8]
  39d65c:	e1550008 	cmp	r5, r8
  39d660:	0a000163 	beq	39dbf4 <_ZN11Application10resumeGameEv+0x1dfc>
  39d664:	e5983008 	ldr	r3, [r8, #8]
  39d668:	e3530000 	cmp	r3, #0	; 0x0
  39d66c:	0a00000c 	beq	39d6a4 <_ZN11Application10resumeGameEv+0x18ac>
  39d670:	e5931004 	ldr	r1, [r3, #4]
  39d674:	e1a00006 	mov	r0, r6
  39d678:	eb1c0a0d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d67c:	e28d9d06 	add	r9, sp, #384	; 0x180
  39d680:	e3a01000 	mov	r1, #0	; 0x0
  39d684:	e1a0b000 	mov	fp, r0
  39d688:	e1a00009 	mov	r0, r9
  39d68c:	eb1c019f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d690:	e1a0000b 	mov	r0, fp
  39d694:	e1a01009 	mov	r1, r9
  39d698:	eb1c059a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d69c:	e1a00009 	mov	r0, r9
  39d6a0:	eb1c04e7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d6a4:	e1550008 	cmp	r5, r8
  39d6a8:	0a000012 	beq	39d6f8 <_ZN11Application10resumeGameEv+0x1900>
  39d6ac:	e5983000 	ldr	r3, [r8]
  39d6b0:	e1550003 	cmp	r5, r3
  39d6b4:	0a00000f 	beq	39d6f8 <_ZN11Application10resumeGameEv+0x1900>
  39d6b8:	e5933008 	ldr	r3, [r3, #8]
  39d6bc:	e3530000 	cmp	r3, #0	; 0x0
  39d6c0:	0a00000c 	beq	39d6f8 <_ZN11Application10resumeGameEv+0x1900>
  39d6c4:	e5931004 	ldr	r1, [r3, #4]
  39d6c8:	e1a00006 	mov	r0, r6
  39d6cc:	eb1c09f8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d6d0:	e28d5e17 	add	r5, sp, #368	; 0x170
  39d6d4:	e3a01000 	mov	r1, #0	; 0x0
  39d6d8:	e1a08000 	mov	r8, r0
  39d6dc:	e1a00005 	mov	r0, r5
  39d6e0:	eb1c018a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d6e4:	e1a00008 	mov	r0, r8
  39d6e8:	e1a01005 	mov	r1, r5
  39d6ec:	eb1c0585 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d6f0:	e1a00005 	mov	r0, r5
  39d6f4:	eb1c04d2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d6f8:	e51f1518 	ldr	r1, [pc, #-1304]	; 39d1e8 <_ZN11Application10resumeGameEv+0x13f0>
  39d6fc:	e1a0000a 	mov	r0, sl
  39d700:	e3a05000 	mov	r5, #0	; 0x0
  39d704:	e08f1001 	add	r1, pc, r1
  39d708:	eb1c09e9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d70c:	e1a01006 	mov	r1, r6
  39d710:	eb1c057c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d714:	e59d3008 	ldr	r3, [sp, #8]
  39d718:	e1a0100a 	mov	r1, sl
  39d71c:	e2830004 	add	r0, r3, #4	; 0x4
  39d720:	eb1c24cf 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39d724:	e3a0000c 	mov	r0, #12	; 0xc
  39d728:	ebffbbcb 	bl	38c65c <_Znwj>
  39d72c:	e51f2548 	ldr	r2, [pc, #-1352]	; 39d1ec <_ZN11Application10resumeGameEv+0x13f4>
  39d730:	e51f1548 	ldr	r1, [pc, #-1352]	; 39d1f0 <_ZN11Application10resumeGameEv+0x13f8>
  39d734:	e7942002 	ldr	r2, [r4, r2]
  39d738:	e08f1001 	add	r1, pc, r1
  39d73c:	e282200c 	add	r2, r2, #12	; 0xc
  39d740:	e1a03000 	mov	r3, r0
  39d744:	e59d0004 	ldr	r0, [sp, #4]
  39d748:	e5835000 	str	r5, [r3]
  39d74c:	e5835004 	str	r5, [r3, #4]
  39d750:	e5832008 	str	r2, [r3, #8]
  39d754:	e58d3548 	str	r3, [sp, #1352]
  39d758:	eb1b44f4 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  39d75c:	e51f1570 	ldr	r1, [pc, #-1392]	; 39d1f4 <_ZN11Application10resumeGameEv+0x13fc>
  39d760:	e08f1001 	add	r1, pc, r1
  39d764:	e5908004 	ldr	r8, [r0, #4]
  39d768:	e1a00008 	mov	r0, r8
  39d76c:	ebff4cb1 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39d770:	e1500005 	cmp	r0, r5
  39d774:	0a0000df 	beq	39daf8 <_ZN11Application10resumeGameEv+0x1d00>
  39d778:	e51f1588 	ldr	r1, [pc, #-1416]	; 39d1f8 <_ZN11Application10resumeGameEv+0x1400>
  39d77c:	e1a00008 	mov	r0, r8
  39d780:	e08f1001 	add	r1, pc, r1
  39d784:	ebff4cab 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39d788:	e1500005 	cmp	r0, r5
  39d78c:	0a0000d9 	beq	39daf8 <_ZN11Application10resumeGameEv+0x1d00>
  39d790:	e59d3548 	ldr	r3, [sp, #1352]
  39d794:	e5835004 	str	r5, [r3, #4]
  39d798:	e59d3548 	ldr	r3, [sp, #1352]
  39d79c:	e59d254c 	ldr	r2, [sp, #1356]
  39d7a0:	e5832000 	str	r2, [r3]
  39d7a4:	e59d3548 	ldr	r3, [sp, #1352]
  39d7a8:	e5933004 	ldr	r3, [r3, #4]
  39d7ac:	e3530002 	cmp	r3, #2	; 0x2
  39d7b0:	0a000127 	beq	39dc54 <_ZN11Application10resumeGameEv+0x1e5c>
  39d7b4:	e5d73120 	ldrb	r3, [r7, #288]
  39d7b8:	e3530000 	cmp	r3, #0	; 0x0
  39d7bc:	0a000072 	beq	39d98c <_ZN11Application10resumeGameEv+0x1b94>
  39d7c0:	e28d5e2f 	add	r5, sp, #752	; 0x2f0
  39d7c4:	e3a01000 	mov	r1, #0	; 0x0
  39d7c8:	e1a00005 	mov	r0, r5
  39d7cc:	e28d8f56 	add	r8, sp, #344	; 0x158
  39d7d0:	eb1c011a 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39d7d4:	e51f15e0 	ldr	r1, [pc, #-1504]	; 39d1fc <_ZN11Application10resumeGameEv+0x1404>
  39d7d8:	e1a00005 	mov	r0, r5
  39d7dc:	e2488008 	sub	r8, r8, #8	; 0x8
  39d7e0:	e08f1001 	add	r1, pc, r1
  39d7e4:	eb1c09b2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d7e8:	e59d3548 	ldr	r3, [sp, #1352]
  39d7ec:	e5931004 	ldr	r1, [r3, #4]
  39d7f0:	e1a09000 	mov	r9, r0
  39d7f4:	e1a00008 	mov	r0, r8
  39d7f8:	eb1c0144 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d7fc:	e1a01008 	mov	r1, r8
  39d800:	e1a00009 	mov	r0, r9
  39d804:	eb1c053f 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d808:	e1a00008 	mov	r0, r8
  39d80c:	eb1c048c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d810:	e51f1618 	ldr	r1, [pc, #-1560]	; 39d200 <_ZN11Application10resumeGameEv+0x1408>
  39d814:	e1a00005 	mov	r0, r5
  39d818:	e28d8f52 	add	r8, sp, #328	; 0x148
  39d81c:	e08f1001 	add	r1, pc, r1
  39d820:	e2488008 	sub	r8, r8, #8	; 0x8
  39d824:	eb1c09a2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d828:	e1a0100a 	mov	r1, sl
  39d82c:	eb1c0535 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d830:	e51f1634 	ldr	r1, [pc, #-1588]	; 39d204 <_ZN11Application10resumeGameEv+0x140c>
  39d834:	e1a00005 	mov	r0, r5
  39d838:	e08f1001 	add	r1, pc, r1
  39d83c:	eb1c099c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d840:	e51f3640 	ldr	r3, [pc, #-1600]	; 39d208 <_ZN11Application10resumeGameEv+0x1410>
  39d844:	e7943003 	ldr	r3, [r4, r3]
  39d848:	e28d4f4e 	add	r4, sp, #312	; 0x138
  39d84c:	e2444008 	sub	r4, r4, #8	; 0x8
  39d850:	e5931000 	ldr	r1, [r3]
  39d854:	e1a09000 	mov	r9, r0
  39d858:	e1a00008 	mov	r0, r8
  39d85c:	eb1c012b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d860:	e1a01008 	mov	r1, r8
  39d864:	e1a00009 	mov	r0, r9
  39d868:	eb1c0526 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d86c:	e1a00008 	mov	r0, r8
  39d870:	eb1c0473 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d874:	e51f1670 	ldr	r1, [pc, #-1648]	; 39d20c <_ZN11Application10resumeGameEv+0x1414>
  39d878:	e1a00005 	mov	r0, r5
  39d87c:	e08f1001 	add	r1, pc, r1
  39d880:	eb1c098b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d884:	e597108c 	ldr	r1, [r7, #140]
  39d888:	e1a08000 	mov	r8, r0
  39d88c:	e1a00004 	mov	r0, r4
  39d890:	eb1c011e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d894:	e1a01004 	mov	r1, r4
  39d898:	e1a00008 	mov	r0, r8
  39d89c:	eb1c0519 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d8a0:	e1a00004 	mov	r0, r4
  39d8a4:	eb1c0466 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d8a8:	e51f16a0 	ldr	r1, [pc, #-1696]	; 39d210 <_ZN11Application10resumeGameEv+0x1418>
  39d8ac:	e1a00005 	mov	r0, r5
  39d8b0:	e28d4f4a 	add	r4, sp, #296	; 0x128
  39d8b4:	e08f1001 	add	r1, pc, r1
  39d8b8:	e2444008 	sub	r4, r4, #8	; 0x8
  39d8bc:	eb1c097c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d8c0:	e1a08000 	mov	r8, r0
  39d8c4:	e2870008 	add	r0, r7, #8	; 0x8
  39d8c8:	eb019f11 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39d8cc:	e1a01000 	mov	r1, r0
  39d8d0:	e1a00004 	mov	r0, r4
  39d8d4:	eb1c010d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d8d8:	e1a01004 	mov	r1, r4
  39d8dc:	e1a00008 	mov	r0, r8
  39d8e0:	eb1c0508 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d8e4:	e1a00004 	mov	r0, r4
  39d8e8:	eb1c0455 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d8ec:	e51f16e0 	ldr	r1, [pc, #-1760]	; 39d214 <_ZN11Application10resumeGameEv+0x141c>
  39d8f0:	e1a00005 	mov	r0, r5
  39d8f4:	e28d4f46 	add	r4, sp, #280	; 0x118
  39d8f8:	e08f1001 	add	r1, pc, r1
  39d8fc:	e2444008 	sub	r4, r4, #8	; 0x8
  39d900:	eb1c096b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d904:	e1a08000 	mov	r8, r0
  39d908:	e2870014 	add	r0, r7, #20	; 0x14
  39d90c:	eb019f00 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39d910:	e1a01000 	mov	r1, r0
  39d914:	e1a00004 	mov	r0, r4
  39d918:	eb1c00fc 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d91c:	e1a01004 	mov	r1, r4
  39d920:	e1a00008 	mov	r0, r8
  39d924:	eb1c04f7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d928:	e1a00004 	mov	r0, r4
  39d92c:	eb1c0444 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d930:	e51f1720 	ldr	r1, [pc, #-1824]	; 39d218 <_ZN11Application10resumeGameEv+0x1420>
  39d934:	e1a00005 	mov	r0, r5
  39d938:	e28d4f42 	add	r4, sp, #264	; 0x108
  39d93c:	e08f1001 	add	r1, pc, r1
  39d940:	e2444008 	sub	r4, r4, #8	; 0x8
  39d944:	eb1c095a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39d948:	e1a08000 	mov	r8, r0
  39d94c:	e2870020 	add	r0, r7, #32	; 0x20
  39d950:	eb019ef4 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  39d954:	e1a01000 	mov	r1, r0
  39d958:	e1a00004 	mov	r0, r4
  39d95c:	eb1c00eb 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39d960:	e1a01004 	mov	r1, r4
  39d964:	e1a00008 	mov	r0, r8
  39d968:	eb1c04e6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39d96c:	e1a00004 	mov	r0, r4
  39d970:	eb1c0433 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d974:	e1a00007 	mov	r0, r7
  39d978:	e1a01005 	mov	r1, r5
  39d97c:	e3a02001 	mov	r2, #1	; 0x1
  39d980:	eb224cbd 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  39d984:	e1a00005 	mov	r0, r5
  39d988:	eb1c042d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39d98c:	e59d3008 	ldr	r3, [sp, #8]
  39d990:	e28d0d15 	add	r0, sp, #1344	; 0x540
  39d994:	e59d5548 	ldr	r5, [sp, #1352]
  39d998:	e2874048 	add	r4, r7, #72	; 0x48
  39d99c:	e2831008 	add	r1, r3, #8	; 0x8
  39d9a0:	eb2335dc 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  39d9a4:	e59d8540 	ldr	r8, [sp, #1344]
  39d9a8:	e2855008 	add	r5, r5, #8	; 0x8
  39d9ac:	e1a00008 	mov	r0, r8
  39d9b0:	ebff4aeb 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  39d9b4:	e1a01008 	mov	r1, r8
  39d9b8:	e1a02000 	mov	r2, r0
  39d9bc:	e1a00005 	mov	r0, r5
  39d9c0:	eb2348f0 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  39d9c4:	e59d0540 	ldr	r0, [sp, #1344]
  39d9c8:	e28d1e55 	add	r1, sp, #1360	; 0x550
  39d9cc:	e2811008 	add	r1, r1, #8	; 0x8
  39d9d0:	e240000c 	sub	r0, r0, #12	; 0xc
  39d9d4:	eb234167 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  39d9d8:	e1a00004 	mov	r0, r4
  39d9dc:	eb1563ea 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  39d9e0:	e5972040 	ldr	r2, [r7, #64]
  39d9e4:	e5973038 	ldr	r3, [r7, #56]
  39d9e8:	e2422004 	sub	r2, r2, #4	; 0x4
  39d9ec:	e1530002 	cmp	r3, r2
  39d9f0:	0a0000c3 	beq	39dd04 <_ZN11Application10resumeGameEv+0x1f0c>
  39d9f4:	e3530000 	cmp	r3, #0	; 0x0
  39d9f8:	159d2548 	ldrne	r2, [sp, #1352]
  39d9fc:	15832000 	strne	r2, [r3]
  39da00:	15973038 	ldrne	r3, [r7, #56]
  39da04:	e2833004 	add	r3, r3, #4	; 0x4
  39da08:	e5873038 	str	r3, [r7, #56]
  39da0c:	e1a00004 	mov	r0, r4
  39da10:	eb1563e1 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  39da14:	e1a00006 	mov	r0, r6
  39da18:	eb1c0409 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39da1c:	e1a0000a 	mov	r0, sl
  39da20:	eb1c0407 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39da24:	e59d0014 	ldr	r0, [sp, #20]
  39da28:	eb232f8c 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39da2c:	eafff901 	b	39be38 <_ZN11Application10resumeGameEv+0x40>
  39da30:	e59d354c 	ldr	r3, [sp, #1356]
  39da34:	e3a02002 	mov	r2, #2	; 0x2
  39da38:	e5832004 	str	r2, [r3, #4]
  39da3c:	eafffc08 	b	39ca64 <_ZN11Application10resumeGameEv+0xc6c>
  39da40:	e1a08005 	mov	r8, r5
  39da44:	eafffd9d 	b	39d0c0 <_ZN11Application10resumeGameEv+0x12c8>
  39da48:	e1a08005 	mov	r8, r5
  39da4c:	eafffaa0 	b	39c4d4 <_ZN11Application10resumeGameEv+0x6dc>
  39da50:	e1a08005 	mov	r8, r5
  39da54:	eafffa89 	b	39c480 <_ZN11Application10resumeGameEv+0x688>
  39da58:	e1a08005 	mov	r8, r5
  39da5c:	eafffa52 	b	39c3ac <_ZN11Application10resumeGameEv+0x5b4>
  39da60:	e1a08005 	mov	r8, r5
  39da64:	eafffb42 	b	39c774 <_ZN11Application10resumeGameEv+0x97c>
  39da68:	e1a08005 	mov	r8, r5
  39da6c:	eafffb2b 	b	39c720 <_ZN11Application10resumeGameEv+0x928>
  39da70:	e1a08005 	mov	r8, r5
  39da74:	eafffb14 	b	39c6cc <_ZN11Application10resumeGameEv+0x8d4>
  39da78:	e1a08005 	mov	r8, r5
  39da7c:	eafffafd 	b	39c678 <_ZN11Application10resumeGameEv+0x880>
  39da80:	e1a08005 	mov	r8, r5
  39da84:	eafffae6 	b	39c624 <_ZN11Application10resumeGameEv+0x82c>
  39da88:	e1a08005 	mov	r8, r5
  39da8c:	eafffacf 	b	39c5d0 <_ZN11Application10resumeGameEv+0x7d8>
  39da90:	e1a08005 	mov	r8, r5
  39da94:	eafffab8 	b	39c57c <_ZN11Application10resumeGameEv+0x784>
  39da98:	e1a08005 	mov	r8, r5
  39da9c:	eafffaa1 	b	39c528 <_ZN11Application10resumeGameEv+0x730>
  39daa0:	e1a08005 	mov	r8, r5
  39daa4:	eafffbb0 	b	39c96c <_ZN11Application10resumeGameEv+0xb74>
  39daa8:	e1a08005 	mov	r8, r5
  39daac:	eafffb99 	b	39c918 <_ZN11Application10resumeGameEv+0xb20>
  39dab0:	e1a08005 	mov	r8, r5
  39dab4:	eafffb82 	b	39c8c4 <_ZN11Application10resumeGameEv+0xacc>
  39dab8:	e1a08005 	mov	r8, r5
  39dabc:	eafffb6b 	b	39c870 <_ZN11Application10resumeGameEv+0xa78>
  39dac0:	e1a08005 	mov	r8, r5
  39dac4:	eafffb54 	b	39c81c <_ZN11Application10resumeGameEv+0xa24>
  39dac8:	e1a08005 	mov	r8, r5
  39dacc:	eafffb3d 	b	39c7c8 <_ZN11Application10resumeGameEv+0x9d0>
  39dad0:	e59d0014 	ldr	r0, [sp, #20]
  39dad4:	eb232f61 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39dad8:	eafffc84 	b	39ccf0 <_ZN11Application10resumeGameEv+0xef8>
  39dadc:	e51f08c8 	ldr	r0, [pc, #-2248]	; 39d21c <_ZN11Application10resumeGameEv+0x1424>
  39dae0:	e08f0000 	add	r0, pc, r0
  39dae4:	ebff4b37 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  39dae8:	e1a00005 	mov	r0, r5
  39daec:	e1a01006 	mov	r1, r6
  39daf0:	ebff5f51 	bl	37583c <_ZN3glf3App14ConnectDisplayEi>
  39daf4:	eafff941 	b	39c000 <_ZN11Application10resumeGameEv+0x208>
  39daf8:	e59d3548 	ldr	r3, [sp, #1352]
  39dafc:	e3a02002 	mov	r2, #2	; 0x2
  39db00:	e5832004 	str	r2, [r3, #4]
  39db04:	eaffff23 	b	39d798 <_ZN11Application10resumeGameEv+0x19a0>
  39db08:	e51f18f0 	ldr	r1, [pc, #-2288]	; 39d220 <_ZN11Application10resumeGameEv+0x1428>
  39db0c:	e1a00006 	mov	r0, r6
  39db10:	e28d8d0e 	add	r8, sp, #896	; 0x380
  39db14:	e28d5e55 	add	r5, sp, #1360	; 0x550
  39db18:	e08f1001 	add	r1, pc, r1
  39db1c:	e2855004 	add	r5, r5, #4	; 0x4
  39db20:	eb1c08e3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39db24:	e3a01000 	mov	r1, #0	; 0x0
  39db28:	e1a09000 	mov	r9, r0
  39db2c:	e1a00008 	mov	r0, r8
  39db30:	eb1c0076 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39db34:	e1a01008 	mov	r1, r8
  39db38:	e1a00009 	mov	r0, r9
  39db3c:	eb1c0471 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39db40:	e1a00008 	mov	r0, r8
  39db44:	eb1c03be 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39db48:	e51f192c 	ldr	r1, [pc, #-2348]	; 39d224 <_ZN11Application10resumeGameEv+0x142c>
  39db4c:	e1a0000a 	mov	r0, sl
  39db50:	e08f1001 	add	r1, pc, r1
  39db54:	eb1c08d6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39db58:	e1a01006 	mov	r1, r6
  39db5c:	eb1c0469 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39db60:	e51f1940 	ldr	r1, [pc, #-2368]	; 39d228 <_ZN11Application10resumeGameEv+0x1430>
  39db64:	e28d2e56 	add	r2, sp, #1376	; 0x560
  39db68:	e1a00005 	mov	r0, r5
  39db6c:	e2822004 	add	r2, r2, #4	; 0x4
  39db70:	e08f1001 	add	r1, pc, r1
  39db74:	eb234368 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  39db78:	e59d2008 	ldr	r2, [sp, #8]
  39db7c:	e1a01005 	mov	r1, r5
  39db80:	e2820008 	add	r0, r2, #8	; 0x8
  39db84:	eb232564 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  39db88:	e1a00005 	mov	r0, r5
  39db8c:	eb234438 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  39db90:	e59d3008 	ldr	r3, [sp, #8]
  39db94:	e3a01000 	mov	r1, #0	; 0x0
  39db98:	e2830030 	add	r0, r3, #48	; 0x30
  39db9c:	eb22aafc 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  39dba0:	e59d2008 	ldr	r2, [sp, #8]
  39dba4:	e1a0100a 	mov	r1, sl
  39dba8:	e2820004 	add	r0, r2, #4	; 0x4
  39dbac:	eb1c23ac 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39dbb0:	eafffbb2 	b	39ca80 <_ZN11Application10resumeGameEv+0xc88>
  39dbb4:	e1a08005 	mov	r8, r5
  39dbb8:	eafffe65 	b	39d554 <_ZN11Application10resumeGameEv+0x175c>
  39dbbc:	e1a08005 	mov	r8, r5
  39dbc0:	eafffe4e 	b	39d500 <_ZN11Application10resumeGameEv+0x1708>
  39dbc4:	e1a08005 	mov	r8, r5
  39dbc8:	eafffe37 	b	39d4ac <_ZN11Application10resumeGameEv+0x16b4>
  39dbcc:	e1a08005 	mov	r8, r5
  39dbd0:	eafffe20 	b	39d458 <_ZN11Application10resumeGameEv+0x1660>
  39dbd4:	e1a08005 	mov	r8, r5
  39dbd8:	eafffe09 	b	39d404 <_ZN11Application10resumeGameEv+0x160c>
  39dbdc:	e1a08005 	mov	r8, r5
  39dbe0:	eafffdf2 	b	39d3b0 <_ZN11Application10resumeGameEv+0x15b8>
  39dbe4:	e1a08005 	mov	r8, r5
  39dbe8:	eafffddb 	b	39d35c <_ZN11Application10resumeGameEv+0x1564>
  39dbec:	e1a08005 	mov	r8, r5
  39dbf0:	eafffdc4 	b	39d308 <_ZN11Application10resumeGameEv+0x1510>
  39dbf4:	e1a08005 	mov	r8, r5
  39dbf8:	eafffea9 	b	39d6a4 <_ZN11Application10resumeGameEv+0x18ac>
  39dbfc:	e1a08005 	mov	r8, r5
  39dc00:	eafffe92 	b	39d650 <_ZN11Application10resumeGameEv+0x1858>
  39dc04:	e1a08005 	mov	r8, r5
  39dc08:	eafffe7b 	b	39d5fc <_ZN11Application10resumeGameEv+0x1804>
  39dc0c:	e1a08005 	mov	r8, r5
  39dc10:	eafffe64 	b	39d5a8 <_ZN11Application10resumeGameEv+0x17b0>
  39dc14:	e1a08005 	mov	r8, r5
  39dc18:	eafffda5 	b	39d2b4 <_ZN11Application10resumeGameEv+0x14bc>
  39dc1c:	e1a08005 	mov	r8, r5
  39dc20:	eafffd8e 	b	39d260 <_ZN11Application10resumeGameEv+0x1468>
  39dc24:	e1a08005 	mov	r8, r5
  39dc28:	eafffd4e 	b	39d168 <_ZN11Application10resumeGameEv+0x1370>
  39dc2c:	e1a08005 	mov	r8, r5
  39dc30:	eafffd37 	b	39d114 <_ZN11Application10resumeGameEv+0x131c>
  39dc34:	e59d0014 	ldr	r0, [sp, #20]
  39dc38:	eb232f08 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39dc3c:	eafff87d 	b	39be38 <_ZN11Application10resumeGameEv+0x40>
  39dc40:	e28d1d15 	add	r1, sp, #1344	; 0x540
  39dc44:	e2870020 	add	r0, r7, #32	; 0x20
  39dc48:	e281100c 	add	r1, r1, #12	; 0xc
  39dc4c:	eb01c8ae 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  39dc50:	eafffc1e 	b	39ccd0 <_ZN11Application10resumeGameEv+0xed8>
  39dc54:	e51f1a30 	ldr	r1, [pc, #-2608]	; 39d22c <_ZN11Application10resumeGameEv+0x1434>
  39dc58:	e1a00006 	mov	r0, r6
  39dc5c:	e28d8f5a 	add	r8, sp, #360	; 0x168
  39dc60:	e28d5d15 	add	r5, sp, #1344	; 0x540
  39dc64:	e08f1001 	add	r1, pc, r1
  39dc68:	e2488008 	sub	r8, r8, #8	; 0x8
  39dc6c:	eb1c0890 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39dc70:	e3a01000 	mov	r1, #0	; 0x0
  39dc74:	e2855004 	add	r5, r5, #4	; 0x4
  39dc78:	e1a09000 	mov	r9, r0
  39dc7c:	e1a00008 	mov	r0, r8
  39dc80:	eb1c0022 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39dc84:	e1a01008 	mov	r1, r8
  39dc88:	e1a00009 	mov	r0, r9
  39dc8c:	eb1c041d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39dc90:	e1a00008 	mov	r0, r8
  39dc94:	eb1c036a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39dc98:	e51f1a70 	ldr	r1, [pc, #-2672]	; 39d230 <_ZN11Application10resumeGameEv+0x1438>
  39dc9c:	e1a0000a 	mov	r0, sl
  39dca0:	e08f1001 	add	r1, pc, r1
  39dca4:	eb1c0882 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39dca8:	e1a01006 	mov	r1, r6
  39dcac:	eb1c0415 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39dcb0:	e51f1a84 	ldr	r1, [pc, #-2692]	; 39d234 <_ZN11Application10resumeGameEv+0x143c>
  39dcb4:	e28d2e55 	add	r2, sp, #1360	; 0x550
  39dcb8:	e1a00005 	mov	r0, r5
  39dcbc:	e282200c 	add	r2, r2, #12	; 0xc
  39dcc0:	e08f1001 	add	r1, pc, r1
  39dcc4:	eb234314 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  39dcc8:	e59d2008 	ldr	r2, [sp, #8]
  39dccc:	e1a01005 	mov	r1, r5
  39dcd0:	e2820008 	add	r0, r2, #8	; 0x8
  39dcd4:	eb232510 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  39dcd8:	e1a00005 	mov	r0, r5
  39dcdc:	eb2343e4 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  39dce0:	e59d3008 	ldr	r3, [sp, #8]
  39dce4:	e3a01000 	mov	r1, #0	; 0x0
  39dce8:	e2830030 	add	r0, r3, #48	; 0x30
  39dcec:	eb22aaa8 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  39dcf0:	e59d2008 	ldr	r2, [sp, #8]
  39dcf4:	e1a0100a 	mov	r1, sl
  39dcf8:	e2820004 	add	r0, r2, #4	; 0x4
  39dcfc:	eb1c2358 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39dd00:	eafffeab 	b	39d7b4 <_ZN11Application10resumeGameEv+0x19bc>
  39dd04:	e28d1d15 	add	r1, sp, #1344	; 0x540
  39dd08:	e2870020 	add	r0, r7, #32	; 0x20
  39dd0c:	e2811008 	add	r1, r1, #8	; 0x8
  39dd10:	eb01c87d 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  39dd14:	eaffff3c 	b	39da0c <_ZN11Application10resumeGameEv+0x1c14>
  39dd18:	ebffcc6f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39dd1c:	ebffcc68 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39dd20:	e2503000 	subs	r3, r0, #0	; 0x0
  39dd24:	0a00000f 	beq	39dd68 <_ZN11Application10resumeGameEv+0x1f70>
  39dd28:	e5933000 	ldr	r3, [r3]
  39dd2c:	e1a0e00f 	mov	lr, pc
  39dd30:	e593f008 	ldr	pc, [r3, #8]
  39dd34:	e3500000 	cmp	r0, #0	; 0x0
  39dd38:	0a00000a 	beq	39dd68 <_ZN11Application10resumeGameEv+0x1f70>
  39dd3c:	e51f2b0c 	ldr	r2, [pc, #-2828]	; 39d238 <_ZN11Application10resumeGameEv+0x1440>
  39dd40:	e7943002 	ldr	r3, [r4, r2]
  39dd44:	e1500003 	cmp	r0, r3
  39dd48:	1a000003 	bne	39dd5c <_ZN11Application10resumeGameEv+0x1f64>
  39dd4c:	eafff893 	b	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39dd50:	e7943002 	ldr	r3, [r4, r2]
  39dd54:	e1500003 	cmp	r0, r3
  39dd58:	0afff890 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39dd5c:	e5900004 	ldr	r0, [r0, #4]
  39dd60:	e3500000 	cmp	r0, #0	; 0x0
  39dd64:	1afffff9 	bne	39dd50 <_ZN11Application10resumeGameEv+0x1f58>
  39dd68:	ebffcc5b 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39dd6c:	ebffcc54 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39dd70:	e2503000 	subs	r3, r0, #0	; 0x0
  39dd74:	0a00000a 	beq	39dda4 <_ZN11Application10resumeGameEv+0x1fac>
  39dd78:	e5933000 	ldr	r3, [r3]
  39dd7c:	e1a0e00f 	mov	lr, pc
  39dd80:	e593f008 	ldr	pc, [r3, #8]
  39dd84:	e51f3b50 	ldr	r3, [pc, #-2896]	; 39d23c <_ZN11Application10resumeGameEv+0x1444>
  39dd88:	ea000003 	b	39dd9c <_ZN11Application10resumeGameEv+0x1fa4>
  39dd8c:	e7942003 	ldr	r2, [r4, r3]
  39dd90:	e1500002 	cmp	r0, r2
  39dd94:	0afff881 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39dd98:	e5900004 	ldr	r0, [r0, #4]
  39dd9c:	e3500000 	cmp	r0, #0	; 0x0
  39dda0:	1afffff9 	bne	39dd8c <_ZN11Application10resumeGameEv+0x1f94>
  39dda4:	ebffcc4c 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39dda8:	ebffcc45 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39ddac:	e2503000 	subs	r3, r0, #0	; 0x0
  39ddb0:	0a00000a 	beq	39dde0 <_ZN11Application10resumeGameEv+0x1fe8>
  39ddb4:	e5933000 	ldr	r3, [r3]
  39ddb8:	e1a0e00f 	mov	lr, pc
  39ddbc:	e593f008 	ldr	pc, [r3, #8]
  39ddc0:	e51f3b88 	ldr	r3, [pc, #-2952]	; 39d240 <_ZN11Application10resumeGameEv+0x1448>
  39ddc4:	e3500000 	cmp	r0, #0	; 0x0
  39ddc8:	0a000004 	beq	39dde0 <_ZN11Application10resumeGameEv+0x1fe8>
  39ddcc:	e7942003 	ldr	r2, [r4, r3]
  39ddd0:	e1500002 	cmp	r0, r2
  39ddd4:	0afff871 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39ddd8:	e5900004 	ldr	r0, [r0, #4]
  39dddc:	eafffff8 	b	39ddc4 <_ZN11Application10resumeGameEv+0x1fcc>
  39dde0:	ebffcc3d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39dde4:	ebffcc36 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39dde8:	e2503000 	subs	r3, r0, #0	; 0x0
  39ddec:	0a00000a 	beq	39de1c <_ZN11Application10resumeGameEv+0x2024>
  39ddf0:	e5933000 	ldr	r3, [r3]
  39ddf4:	e1a0e00f 	mov	lr, pc
  39ddf8:	e593f008 	ldr	pc, [r3, #8]
  39ddfc:	e51f3bc0 	ldr	r3, [pc, #-3008]	; 39d244 <_ZN11Application10resumeGameEv+0x144c>
  39de00:	e3500000 	cmp	r0, #0	; 0x0
  39de04:	0a000004 	beq	39de1c <_ZN11Application10resumeGameEv+0x2024>
  39de08:	e7942003 	ldr	r2, [r4, r3]
  39de0c:	e1500002 	cmp	r0, r2
  39de10:	0afff862 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39de14:	e5900004 	ldr	r0, [r0, #4]
  39de18:	eafffff8 	b	39de00 <_ZN11Application10resumeGameEv+0x2008>
  39de1c:	ebffcc2e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39de20:	ebffcc27 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39de24:	e2503000 	subs	r3, r0, #0	; 0x0
  39de28:	0a00000a 	beq	39de58 <_ZN11Application10resumeGameEv+0x2060>
  39de2c:	e5933000 	ldr	r3, [r3]
  39de30:	e1a0e00f 	mov	lr, pc
  39de34:	e593f008 	ldr	pc, [r3, #8]
  39de38:	e51f3bf8 	ldr	r3, [pc, #-3064]	; 39d248 <_ZN11Application10resumeGameEv+0x1450>
  39de3c:	e3500000 	cmp	r0, #0	; 0x0
  39de40:	0a000004 	beq	39de58 <_ZN11Application10resumeGameEv+0x2060>
  39de44:	e7942003 	ldr	r2, [r4, r3]
  39de48:	e1500002 	cmp	r0, r2
  39de4c:	0afff853 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39de50:	e5900004 	ldr	r0, [r0, #4]
  39de54:	eafffff8 	b	39de3c <_ZN11Application10resumeGameEv+0x2044>
  39de58:	ebffcc1f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39de5c:	ebffcc18 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39de60:	e2503000 	subs	r3, r0, #0	; 0x0
  39de64:	0a00000a 	beq	39de94 <_ZN11Application10resumeGameEv+0x209c>
  39de68:	e5933000 	ldr	r3, [r3]
  39de6c:	e1a0e00f 	mov	lr, pc
  39de70:	e593f008 	ldr	pc, [r3, #8]
  39de74:	e51f3c30 	ldr	r3, [pc, #-3120]	; 39d24c <_ZN11Application10resumeGameEv+0x1454>
  39de78:	e3500000 	cmp	r0, #0	; 0x0
  39de7c:	0a000004 	beq	39de94 <_ZN11Application10resumeGameEv+0x209c>
  39de80:	e7942003 	ldr	r2, [r4, r3]
  39de84:	e1500002 	cmp	r0, r2
  39de88:	0afff844 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39de8c:	e5900004 	ldr	r0, [r0, #4]
  39de90:	eafffff8 	b	39de78 <_ZN11Application10resumeGameEv+0x2080>
  39de94:	ebffcadc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39de98:	e5903004 	ldr	r3, [r0, #4]
  39de9c:	e3530000 	cmp	r3, #0	; 0x0
  39dea0:	0a000004 	beq	39deb8 <_ZN11Application10resumeGameEv+0x20c0>
  39dea4:	e3570000 	cmp	r7, #0	; 0x0
  39dea8:	0a000005 	beq	39dec4 <_ZN11Application10resumeGameEv+0x20cc>
  39deac:	ebffcb9f 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  39deb0:	eb068d44 	bl	5413c8 <_ZN12SoundManager15resumeAllSoundsEv>
  39deb4:	eafff839 	b	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39deb8:	e3570000 	cmp	r7, #0	; 0x0
  39debc:	0afff837 	beq	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39dec0:	eafffff9 	b	39deac <_ZN11Application10resumeGameEv+0x20b4>
  39dec4:	ebffcc04 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39dec8:	ebffcbfd 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  39decc:	eb019da6 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  39ded0:	e3500000 	cmp	r0, #0	; 0x0
  39ded4:	1afff831 	bne	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39ded8:	eb006db7 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  39dedc:	e51f3c94 	ldr	r3, [pc, #-3220]	; 39d250 <_ZN11Application10resumeGameEv+0x1458>
  39dee0:	e7943003 	ldr	r3, [r4, r3]
  39dee4:	e5d33000 	ldrb	r3, [r3]
  39dee8:	e3530000 	cmp	r3, #0	; 0x0
  39deec:	1a00000b 	bne	39df20 <_ZN11Application10resumeGameEv+0x2128>
  39def0:	e51f3ca4 	ldr	r3, [pc, #-3236]	; 39d254 <_ZN11Application10resumeGameEv+0x145c>
  39def4:	e7943003 	ldr	r3, [r4, r3]
  39def8:	e5d33000 	ldrb	r3, [r3]
  39defc:	e3530000 	cmp	r3, #0	; 0x0
  39df00:	1a000006 	bne	39df20 <_ZN11Application10resumeGameEv+0x2128>
  39df04:	e51f3cb4 	ldr	r3, [pc, #-3252]	; 39d258 <_ZN11Application10resumeGameEv+0x1460>
  39df08:	e7943003 	ldr	r3, [r4, r3]
  39df0c:	e5d33000 	ldrb	r3, [r3]
  39df10:	e3530000 	cmp	r3, #0	; 0x0
  39df14:	1a000001 	bne	39df20 <_ZN11Application10resumeGameEv+0x2128>
  39df18:	e3500000 	cmp	r0, #0	; 0x0
  39df1c:	1a000002 	bne	39df2c <_ZN11Application10resumeGameEv+0x2134>
  39df20:	ebffcbed 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  39df24:	eb002201 	bl	3a6730 <_ZN12StateMachine18wakeupCurrentStateEv>
  39df28:	eafff81c 	b	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
  39df2c:	ebffcb3b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39df30:	e51f1cdc 	ldr	r1, [pc, #-3292]	; 39d25c <_ZN11Application10resumeGameEv+0x1464>
  39df34:	e1a02007 	mov	r2, r7
  39df38:	e08f1001 	add	r1, pc, r1
  39df3c:	eb06e1fc 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  39df40:	ebffcb2f 	bl	390c04 <_ZN6Script6runNowEv>
  39df44:	eafff815 	b	39bfa0 <_ZN11Application10resumeGameEv+0x1a8>
