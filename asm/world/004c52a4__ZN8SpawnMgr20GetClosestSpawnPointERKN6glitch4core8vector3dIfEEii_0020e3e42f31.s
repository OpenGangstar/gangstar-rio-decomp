/* _ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii
 * SpawnMgr::GetClosestSpawnPoint(glitch::core::vector3d<float> const&, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21486
 * Address: 0x004c52a4  Size: 0x228
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21486
 * Status: analysis listing
 */

004c52a4 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii>:
  4c52a4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c52a8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c52ac:	e1a04000 	mov	r4, r0
  4c52b0:	e1a05002 	mov	r5, r2
  4c52b4:	e30e00ac 	movw	r0, #57516	; 0xe0ac
  4c52b8:	e30e20b0 	movw	r2, #57520	; 0xe0b0
  4c52bc:	e1a0c001 	mov	ip, r1
  4c52c0:	e7941000 	ldr	r1, [r4, r0]
  4c52c4:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4c52c8:	e7947002 	ldr	r7, [r4, r2]
  4c52cc:	e1a0b003 	mov	fp, r3
  4c52d0:	e0617007 	rsb	r7, r1, r7
  4c52d4:	e1b07147 	asrs	r7, r7, #2
  4c52d8:	01a0a007 	moveq	sl, r7
  4c52dc:	0a000040 	beq	4c53e4 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x140>
  4c52e0:	e3730001 	cmn	r3, #1	; 0x1
  4c52e4:	0a000042 	beq	4c53f4 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x150>
  4c52e8:	e3a06000 	mov	r6, #0	; 0x0
  4c52ec:	ed9f8a75 	flds	s16, [pc, #468]
  4c52f0:	e1a08000 	mov	r8, r0
  4c52f4:	e1a0a006 	mov	sl, r6
  4c52f8:	e28d200c 	add	r2, sp, #12	; 0xc
  4c52fc:	eef08a48 	fcpys	s17, s16
  4c5300:	eeb09a48 	fcpys	s18, s16
  4c5304:	ea000009 	b	4c5330 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x8c>
  4c5308:	eef06a48 	fcpys	s13, s16
  4c530c:	e2866001 	add	r6, r6, #1	; 0x1
  4c5310:	e1570006 	cmp	r7, r6
  4c5314:	eef07a49 	fcpys	s15, s18
  4c5318:	eeb07a68 	fcpys	s14, s17
  4c531c:	eeb08a66 	fcpys	s16, s13
  4c5320:	eef08a47 	fcpys	s17, s14
  4c5324:	eeb09a67 	fcpys	s18, s15
  4c5328:	0a00002d 	beq	4c53e4 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x140>
  4c532c:	e7941008 	ldr	r1, [r4, r8]
  4c5330:	e7913106 	ldr	r3, [r1, r6, lsl #2]
  4c5334:	e1a09106 	lsl	r9, r6, #2
  4c5338:	e5931088 	ldr	r1, [r3, #136]
  4c533c:	e1510005 	cmp	r1, r5
  4c5340:	1afffff0 	bne	4c5308 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x64>
  4c5344:	e593108c 	ldr	r1, [r3, #140]
  4c5348:	e151000b 	cmp	r1, fp
  4c534c:	1affffed 	bne	4c5308 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x64>
  4c5350:	e1a01003 	mov	r1, r3
  4c5354:	e1a00002 	mov	r0, r2
  4c5358:	e5933000 	ldr	r3, [r3]
  4c535c:	e58d2004 	str	r2, [sp, #4]
  4c5360:	e58dc000 	str	ip, [sp]
  4c5364:	e1a0e00f 	mov	lr, pc
  4c5368:	e593f06c 	ldr	pc, [r3, #108]
  4c536c:	e35a0000 	cmp	sl, #0	; 0x0
  4c5370:	e59dc000 	ldr	ip, [sp]
  4c5374:	ed9d6a04 	flds	s12, [sp, #16]
  4c5378:	eddc7a00 	flds	s15, [ip]
  4c537c:	eddd6a03 	flds	s13, [sp, #12]
  4c5380:	ed9c7a02 	flds	s14, [ip, #8]
  4c5384:	ee766ae7 	fsubs	s13, s13, s15
  4c5388:	e59d2004 	ldr	r2, [sp, #4]
  4c538c:	eddc7a01 	flds	s15, [ip, #4]
  4c5390:	ee767a67 	fsubs	s15, s12, s15
  4c5394:	ed9d6a05 	flds	s12, [sp, #20]
  4c5398:	ee367a47 	fsubs	s14, s12, s14
  4c539c:	0a000008 	beq	4c53c4 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x120>
  4c53a0:	ee276aa7 	fmuls	s12, s15, s15
  4c53a4:	ee695a09 	fmuls	s11, s18, s18
  4c53a8:	ee066aa6 	fmacs	s12, s13, s13
  4c53ac:	ee485a08 	fmacs	s11, s16, s16
  4c53b0:	ee076a07 	fmacs	s12, s14, s14
  4c53b4:	ee485aa8 	fmacs	s11, s17, s17
  4c53b8:	eef45ac6 	fcmpes	s11, s12
  4c53bc:	eef1fa10 	fmstat
  4c53c0:	daffffd0 	ble	4c5308 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x64>
  4c53c4:	e7943008 	ldr	r3, [r4, r8]
  4c53c8:	e2866001 	add	r6, r6, #1	; 0x1
  4c53cc:	e1570006 	cmp	r7, r6
  4c53d0:	eeb08a66 	fcpys	s16, s13
  4c53d4:	e793a009 	ldr	sl, [r3, r9]
  4c53d8:	eef08a47 	fcpys	s17, s14
  4c53dc:	eeb09a67 	fcpys	s18, s15
  4c53e0:	1affffd1 	bne	4c532c <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x88>
  4c53e4:	e1a0000a 	mov	r0, sl
  4c53e8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4c53ec:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c53f0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c53f4:	e3a06000 	mov	r6, #0	; 0x0
  4c53f8:	ed9f8a32 	flds	s16, [pc, #200]
  4c53fc:	e1a08000 	mov	r8, r0
  4c5400:	e1a0a006 	mov	sl, r6
  4c5404:	e28db00c 	add	fp, sp, #12	; 0xc
  4c5408:	eef08a48 	fcpys	s17, s16
  4c540c:	eeb09a48 	fcpys	s18, s16
  4c5410:	ea000009 	b	4c543c <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x198>
  4c5414:	eef06a48 	fcpys	s13, s16
  4c5418:	eef07a49 	fcpys	s15, s18
  4c541c:	eeb07a68 	fcpys	s14, s17
  4c5420:	e2866001 	add	r6, r6, #1	; 0x1
  4c5424:	eeb08a66 	fcpys	s16, s13
  4c5428:	e1560007 	cmp	r6, r7
  4c542c:	eef08a47 	fcpys	s17, s14
  4c5430:	eeb09a67 	fcpys	s18, s15
  4c5434:	0affffea 	beq	4c53e4 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x140>
  4c5438:	e7941008 	ldr	r1, [r4, r8]
  4c543c:	e7913106 	ldr	r3, [r1, r6, lsl #2]
  4c5440:	e1a09106 	lsl	r9, r6, #2
  4c5444:	e5932088 	ldr	r2, [r3, #136]
  4c5448:	e1520005 	cmp	r2, r5
  4c544c:	1afffff0 	bne	4c5414 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x170>
  4c5450:	e1a01003 	mov	r1, r3
  4c5454:	e1a0000b 	mov	r0, fp
  4c5458:	e5933000 	ldr	r3, [r3]
  4c545c:	e58dc000 	str	ip, [sp]
  4c5460:	e1a0e00f 	mov	lr, pc
  4c5464:	e593f06c 	ldr	pc, [r3, #108]
  4c5468:	e35a0000 	cmp	sl, #0	; 0x0
  4c546c:	e59dc000 	ldr	ip, [sp]
  4c5470:	ed9d6a04 	flds	s12, [sp, #16]
  4c5474:	eddc7a00 	flds	s15, [ip]
  4c5478:	eddd6a03 	flds	s13, [sp, #12]
  4c547c:	ed9c7a02 	flds	s14, [ip, #8]
  4c5480:	ee766ae7 	fsubs	s13, s13, s15
  4c5484:	eddc7a01 	flds	s15, [ip, #4]
  4c5488:	ee767a67 	fsubs	s15, s12, s15
  4c548c:	ed9d6a05 	flds	s12, [sp, #20]
  4c5490:	ee367a47 	fsubs	s14, s12, s14
  4c5494:	0a000008 	beq	4c54bc <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x218>
  4c5498:	ee695a09 	fmuls	s11, s18, s18
  4c549c:	ee276aa7 	fmuls	s12, s15, s15
  4c54a0:	ee485a08 	fmacs	s11, s16, s16
  4c54a4:	ee066aa6 	fmacs	s12, s13, s13
  4c54a8:	ee485aa8 	fmacs	s11, s17, s17
  4c54ac:	ee076a07 	fmacs	s12, s14, s14
  4c54b0:	eef45ac6 	fcmpes	s11, s12
  4c54b4:	eef1fa10 	fmstat
  4c54b8:	daffffd5 	ble	4c5414 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x170>
  4c54bc:	e7943008 	ldr	r3, [r4, r8]
  4c54c0:	e793a009 	ldr	sl, [r3, r9]
  4c54c4:	eaffffd5 	b	4c5420 <_ZN8SpawnMgr20GetClosestSpawnPointERKN6glitch4core8vector3dIfEEii+0x17c>
  4c54c8:	00000000 	.word	0x00000000
