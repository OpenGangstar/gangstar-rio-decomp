/* _ZN6Weapon12playDrySoundEP9Character
 * Weapon::playDrySound(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21720
 * Address: 0x0044725c  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21720
 * Status: analysis listing
 */

0044725c <_ZN6Weapon12playDrySoundEP9Character>:
  44725c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  447260:	e24dd074 	sub	sp, sp, #116	; 0x74
  447264:	e1a05001 	mov	r5, r1
  447268:	e1a06000 	mov	r6, r0
  44726c:	eb000aaa 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  447270:	e59f4200 	ldr	r4, [pc, #512]	; 447478 <_ZN6Weapon12playDrySoundEP9Character+0x21c>
  447274:	e08f4004 	add	r4, pc, r4
  447278:	e3500012 	cmp	r0, #18	; 0x12
  44727c:	0a00003a 	beq	44736c <_ZN6Weapon12playDrySoundEP9Character+0x110>
  447280:	e3550000 	cmp	r5, #0	; 0x0
  447284:	eddf7a7a 	flds	s15, [pc, #488]
  447288:	edcd7a1b 	fsts	s15, [sp, #108]
  44728c:	edcd7a19 	fsts	s15, [sp, #100]
  447290:	edcd7a1a 	fsts	s15, [sp, #104]
  447294:	0a00000a 	beq	4472c4 <_ZN6Weapon12playDrySoundEP9Character+0x68>
  447298:	e5953884 	ldr	r3, [r5, #2180]
  44729c:	e3530000 	cmp	r3, #0	; 0x0
  4472a0:	0a000007 	beq	4472c4 <_ZN6Weapon12playDrySoundEP9Character+0x68>
  4472a4:	e30038b8 	movw	r3, #2232	; 0x8b8
  4472a8:	e3a00c01 	mov	r0, #256	; 0x100
  4472ac:	e3a01000 	mov	r1, #0	; 0x0
  4472b0:	e18580d3 	ldrd	r8, [r5, r3]
  4472b4:	e0082000 	and	r2, r8, r0
  4472b8:	e0093001 	and	r3, r9, r1
  4472bc:	e3520c01 	cmp	r2, #256	; 0x100
  4472c0:	0a00003c 	beq	4473b8 <_ZN6Weapon12playDrySoundEP9Character+0x15c>
  4472c4:	e5963000 	ldr	r3, [r6]
  4472c8:	e28d004c 	add	r0, sp, #76	; 0x4c
  4472cc:	e1a01006 	mov	r1, r6
  4472d0:	e1a0e00f 	mov	lr, pc
  4472d4:	e593f06c 	ldr	pc, [r3, #108]
  4472d8:	eddd7a13 	flds	s15, [sp, #76]
  4472dc:	edcd7a19 	fsts	s15, [sp, #100]
  4472e0:	eddd7a14 	flds	s15, [sp, #80]
  4472e4:	edcd7a1a 	fsts	s15, [sp, #104]
  4472e8:	eddd7a15 	flds	s15, [sp, #84]
  4472ec:	edcd7a1b 	fsts	s15, [sp, #108]
  4472f0:	e5d6314c 	ldrb	r3, [r6, #332]
  4472f4:	e3530000 	cmp	r3, #0	; 0x0
  4472f8:	1a00001d 	bne	447374 <_ZN6Weapon12playDrySoundEP9Character+0x118>
  4472fc:	e59f3178 	ldr	r3, [pc, #376]	; 44747c <_ZN6Weapon12playDrySoundEP9Character+0x220>
  447300:	e7946003 	ldr	r6, [r4, r3]
  447304:	e5965000 	ldr	r5, [r6]
  447308:	e3550000 	cmp	r5, #0	; 0x0
  44730c:	0a00004b 	beq	447440 <_ZN6Weapon12playDrySoundEP9Character+0x1e4>
  447310:	eb03ecf0 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  447314:	e2506000 	subs	r6, r0, #0	; 0x0
  447318:	1a000039 	bne	447404 <_ZN6Weapon12playDrySoundEP9Character+0x1a8>
  44731c:	eef77a00 	fconsts	s15, #112
  447320:	e59f2158 	ldr	r2, [pc, #344]	; 447480 <_ZN6Weapon12playDrySoundEP9Character+0x224>
  447324:	e28d7018 	add	r7, sp, #24	; 0x18
  447328:	e3a0c001 	mov	ip, #1	; 0x1
  44732c:	e08f2002 	add	r2, pc, r2
  447330:	e5c5c13c 	strb	ip, [r5, #316]
  447334:	e1a00007 	mov	r0, r7
  447338:	e1a01005 	mov	r1, r5
  44733c:	e28d3064 	add	r3, sp, #100	; 0x64
  447340:	ed9f7a4b 	flds	s14, [pc, #300]
  447344:	e58dc00c 	str	ip, [sp, #12]
  447348:	ed8d7a02 	fsts	s14, [sp, #8]
  44734c:	e58d6000 	str	r6, [sp]
  447350:	e58d6014 	str	r6, [sp, #20]
  447354:	edcd7a04 	fsts	s15, [sp, #16]
  447358:	edcd7a01 	fsts	s15, [sp, #4]
  44735c:	eb03e736 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  447360:	e5c5613c 	strb	r6, [r5, #316]
  447364:	e1a00007 	mov	r0, r7
  447368:	eb134522 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  44736c:	e28dd074 	add	sp, sp, #116	; 0x74
  447370:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  447374:	ebfd266d 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  447378:	e2851ea7 	add	r1, r5, #2672	; 0xa70
  44737c:	e2811008 	add	r1, r1, #8	; 0x8
  447380:	eb03ec16 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  447384:	e3500000 	cmp	r0, #0	; 0x0
  447388:	0affffdb 	beq	4472fc <_ZN6Weapon12playDrySoundEP9Character+0xa0>
  44738c:	e1a00006 	mov	r0, r6
  447390:	e1a02005 	mov	r2, r5
  447394:	e28d1040 	add	r1, sp, #64	; 0x40
  447398:	eddd7a19 	flds	s15, [sp, #100]
  44739c:	edcd7a10 	fsts	s15, [sp, #64]
  4473a0:	eddd7a1a 	flds	s15, [sp, #104]
  4473a4:	edcd7a11 	fsts	s15, [sp, #68]
  4473a8:	eddd7a1b 	flds	s15, [sp, #108]
  4473ac:	edcd7a12 	fsts	s15, [sp, #72]
  4473b0:	ebfffe57 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  4473b4:	eaffffd0 	b	4472fc <_ZN6Weapon12playDrySoundEP9Character+0xa0>
  4473b8:	e3530000 	cmp	r3, #0	; 0x0
  4473bc:	1affffc0 	bne	4472c4 <_ZN6Weapon12playDrySoundEP9Character+0x68>
  4473c0:	e5953000 	ldr	r3, [r5]
  4473c4:	e1a00005 	mov	r0, r5
  4473c8:	e1a0e00f 	mov	lr, pc
  4473cc:	e593f140 	ldr	pc, [r3, #320]
  4473d0:	e1a03000 	mov	r3, r0
  4473d4:	e1a01000 	mov	r1, r0
  4473d8:	e28d0058 	add	r0, sp, #88	; 0x58
  4473dc:	e5933000 	ldr	r3, [r3]
  4473e0:	e1a0e00f 	mov	lr, pc
  4473e4:	e593f06c 	ldr	pc, [r3, #108]
  4473e8:	eddd7a16 	flds	s15, [sp, #88]
  4473ec:	edcd7a19 	fsts	s15, [sp, #100]
  4473f0:	eddd7a17 	flds	s15, [sp, #92]
  4473f4:	edcd7a1a 	fsts	s15, [sp, #104]
  4473f8:	eddd7a18 	flds	s15, [sp, #96]
  4473fc:	edcd7a1b 	fsts	s15, [sp, #108]
  447400:	eaffffba 	b	4472f0 <_ZN6Weapon12playDrySoundEP9Character+0x94>
  447404:	e59f2078 	ldr	r2, [pc, #120]	; 447484 <_ZN6Weapon12playDrySoundEP9Character+0x228>
  447408:	e28d7070 	add	r7, sp, #112	; 0x70
  44740c:	e3a03000 	mov	r3, #0	; 0x0
  447410:	e3e00000 	mvn	r0, #0	; 0x0
  447414:	e3e01000 	mvn	r1, #0	; 0x0
  447418:	e58d3038 	str	r3, [sp, #56]
  44741c:	e7942002 	ldr	r2, [r4, r2]
  447420:	e58d3028 	str	r3, [sp, #40]
  447424:	e2822008 	add	r2, r2, #8	; 0x8
  447428:	e1cd02f0 	strd	r0, [sp, #32]
  44742c:	e5272058 	str	r2, [r7, #-88]!
  447430:	e58d302c 	str	r3, [sp, #44]
  447434:	e58d3030 	str	r3, [sp, #48]
  447438:	e58d3034 	str	r3, [sp, #52]
  44743c:	eaffffc8 	b	447364 <_ZN6Weapon12playDrySoundEP9Character+0x108>
  447440:	eb1324a4 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  447444:	e59f103c 	ldr	r1, [pc, #60]	; 447488 <_ZN6Weapon12playDrySoundEP9Character+0x22c>
  447448:	e30021df 	movw	r2, #479	; 0x1df
  44744c:	e3a03001 	mov	r3, #1	; 0x1
  447450:	e08f1001 	add	r1, pc, r1
  447454:	e1a07000 	mov	r7, r0
  447458:	e3a00f56 	mov	r0, #344	; 0x158
  44745c:	ebfd1392 	bl	38c2ac <_Z11CustomAllocjPKcii>
  447460:	e1a01007 	mov	r1, r7
  447464:	e1a05000 	mov	r5, r0
  447468:	eb03e468 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  44746c:	e5865000 	str	r5, [r6]
  447470:	eaffffa6 	b	447310 <_ZN6Weapon12playDrySoundEP9Character+0xb4>
  447474:	00000000 	.word	0x00000000
  447478:	00a3e230 	.word	0x00a3e230
  44747c:	00001ad4 	.word	0x00001ad4
  447480:	008ef6c0 	.word	0x008ef6c0
  447484:	00002e28 	.word	0x00002e28
  447488:	008e2ae8 	.word	0x008e2ae8
