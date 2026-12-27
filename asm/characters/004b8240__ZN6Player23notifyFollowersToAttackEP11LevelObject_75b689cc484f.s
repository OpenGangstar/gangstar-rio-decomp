/* _ZN6Player23notifyFollowersToAttackEP11LevelObject
 * Player::notifyFollowersToAttack(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19510
 * Address: 0x004b8240  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 19510
 * Status: analysis listing
 */

004b8240 <_ZN6Player23notifyFollowersToAttackEP11LevelObject>:
  4b8240:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b8244:	e2804ec9 	add	r4, r0, #3216	; 0xc90
  4b8248:	e1a05001 	mov	r5, r1
  4b824c:	e284400c 	add	r4, r4, #12	; 0xc
  4b8250:	e3a09000 	mov	r9, #0	; 0x0
  4b8254:	e3a0a002 	mov	sl, #2	; 0x2
  4b8258:	e3a0b000 	mov	fp, #0	; 0x0
  4b825c:	e5143004 	ldr	r3, [r4, #-4]
  4b8260:	e5942000 	ldr	r2, [r4]
  4b8264:	e0632002 	rsb	r2, r3, r2
  4b8268:	e1b02122 	lsrs	r2, r2, #2
  4b826c:	13a07000 	movne	r7, #0	; 0x0
  4b8270:	11a06007 	movne	r6, r7
  4b8274:	1a000012 	bne	4b82c4 <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x84>
  4b8278:	ea000032 	b	4b8348 <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x108>
  4b827c:	e5143004 	ldr	r3, [r4, #-4]
  4b8280:	e7933008 	ldr	r3, [r3, r8]
  4b8284:	e5835960 	str	r5, [r3, #2400]
  4b8288:	e5143004 	ldr	r3, [r4, #-4]
  4b828c:	e3a02001 	mov	r2, #1	; 0x1
  4b8290:	e3a01092 	mov	r1, #146	; 0x92
  4b8294:	e0866002 	add	r6, r6, r2
  4b8298:	e1a07006 	mov	r7, r6
  4b829c:	e7933008 	ldr	r3, [r3, r8]
  4b82a0:	e1a00003 	mov	r0, r3
  4b82a4:	e5933000 	ldr	r3, [r3]
  4b82a8:	e1a0e00f 	mov	lr, pc
  4b82ac:	e593f028 	ldr	pc, [r3, #40]
  4b82b0:	e5143004 	ldr	r3, [r4, #-4]
  4b82b4:	e5942000 	ldr	r2, [r4]
  4b82b8:	e0632002 	rsb	r2, r3, r2
  4b82bc:	e1560142 	cmp	r6, r2, asr #2
  4b82c0:	2a000020 	bcs	4b8348 <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x108>
  4b82c4:	e7930107 	ldr	r0, [r3, r7, lsl #2]
  4b82c8:	e1a01005 	mov	r1, r5
  4b82cc:	e3a02001 	mov	r2, #1	; 0x1
  4b82d0:	e1a08107 	lsl	r8, r7, #2
  4b82d4:	eb030da3 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  4b82d8:	e3550000 	cmp	r5, #0	; 0x0
  4b82dc:	0a000015 	beq	4b8338 <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0xf8>
  4b82e0:	e595304c 	ldr	r3, [r5, #76]
  4b82e4:	e1c301d8 	ldrd	r0, [r3, #24]
  4b82e8:	e000200a 	and	r2, r0, sl
  4b82ec:	e001300b 	and	r3, r1, fp
  4b82f0:	e1921003 	orrs	r1, r2, r3
  4b82f4:	0affffe0 	beq	4b827c <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x3c>
  4b82f8:	e5953000 	ldr	r3, [r5]
  4b82fc:	e1a00005 	mov	r0, r5
  4b8300:	e1a0e00f 	mov	lr, pc
  4b8304:	e593f190 	ldr	pc, [r3, #400]
  4b8308:	e3500000 	cmp	r0, #0	; 0x0
  4b830c:	0affffdd 	beq	4b8288 <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x48>
  4b8310:	e5143004 	ldr	r3, [r4, #-4]
  4b8314:	e1a01005 	mov	r1, r5
  4b8318:	e7933008 	ldr	r3, [r3, r8]
  4b831c:	e1a00003 	mov	r0, r3
  4b8320:	e5933000 	ldr	r3, [r3]
  4b8324:	e1a0e00f 	mov	lr, pc
  4b8328:	e593f194 	ldr	pc, [r3, #404]
  4b832c:	e3500000 	cmp	r0, #0	; 0x0
  4b8330:	0affffd4 	beq	4b8288 <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x48>
  4b8334:	eaffffd0 	b	4b827c <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x3c>
  4b8338:	e5143004 	ldr	r3, [r4, #-4]
  4b833c:	e7933107 	ldr	r3, [r3, r7, lsl #2]
  4b8340:	e5835960 	str	r5, [r3, #2400]
  4b8344:	eaffffcf 	b	4b8288 <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x48>
  4b8348:	e2899001 	add	r9, r9, #1	; 0x1
  4b834c:	e284400c 	add	r4, r4, #12	; 0xc
  4b8350:	e3590003 	cmp	r9, #3	; 0x3
  4b8354:	1affffc0 	bne	4b825c <_ZN6Player23notifyFollowersToAttackEP11LevelObject+0x1c>
  4b8358:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
