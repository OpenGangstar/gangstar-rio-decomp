/* _ZN4Shop6unlockEv
 * Shop::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30025
 * Address: 0x0062fb6c  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30025
 * Status: analysis listing
 */

0062fb6c <_ZN4Shop6unlockEv>:
  62fb6c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62fb70:	e1a04000 	mov	r4, r0
  62fb74:	e24dd010 	sub	sp, sp, #16	; 0x10
  62fb78:	e1a01004 	mov	r1, r4
  62fb7c:	e5943000 	ldr	r3, [r4]
  62fb80:	e28d0004 	add	r0, sp, #4	; 0x4
  62fb84:	e1a0e00f 	mov	lr, pc
  62fb88:	e593f06c 	ldr	pc, [r3, #108]
  62fb8c:	e59f5130 	ldr	r5, [pc, #304]	; 62fcc4 <_ZN4Shop6unlockEv+0x158>
  62fb90:	ebfb4683 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  62fb94:	ebfb5107 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  62fb98:	e08f5005 	add	r5, pc, r5
  62fb9c:	e5903000 	ldr	r3, [r0]
  62fba0:	e1a0e00f 	mov	lr, pc
  62fba4:	e593f0a4 	ldr	pc, [r3, #164]
  62fba8:	ed9d6a02 	flds	s12, [sp, #8]
  62fbac:	edd07a01 	flds	s15, [r0, #4]
  62fbb0:	ee767a67 	fsubs	s15, s12, s15
  62fbb4:	edd06a00 	flds	s13, [r0]
  62fbb8:	ed9d6a01 	flds	s12, [sp, #4]
  62fbbc:	ed907a02 	flds	s14, [r0, #8]
  62fbc0:	ee677aa7 	fmuls	s15, s15, s15
  62fbc4:	ee766a66 	fsubs	s13, s12, s13
  62fbc8:	ee467aa6 	fmacs	s15, s13, s13
  62fbcc:	eddd6a03 	flds	s13, [sp, #12]
  62fbd0:	ee367ac7 	fsubs	s14, s13, s14
  62fbd4:	ee477a07 	fmacs	s15, s14, s14
  62fbd8:	ed9f7a38 	flds	s14, [pc, #224]
  62fbdc:	eef47ac7 	fcmpes	s15, s14
  62fbe0:	eef1fa10 	fmstat
  62fbe4:	da00001b 	ble	62fc58 <_ZN4Shop6unlockEv+0xec>
  62fbe8:	e594300c 	ldr	r3, [r4, #12]
  62fbec:	e1a01004 	mov	r1, r4
  62fbf0:	e5942008 	ldr	r2, [r4, #8]
  62fbf4:	e1a00003 	mov	r0, r3
  62fbf8:	e3822001 	orr	r2, r2, #1	; 0x1
  62fbfc:	e5842008 	str	r2, [r4, #8]
  62fc00:	e5933000 	ldr	r3, [r3]
  62fc04:	e1a0e00f 	mov	lr, pc
  62fc08:	e593f008 	ldr	pc, [r3, #8]
  62fc0c:	e594000c 	ldr	r0, [r4, #12]
  62fc10:	e1a01004 	mov	r1, r4
  62fc14:	e3a02001 	mov	r2, #1	; 0x1
  62fc18:	ebfeb80e 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  62fc1c:	e59f30a4 	ldr	r3, [pc, #164]	; 62fcc8 <_ZN4Shop6unlockEv+0x15c>
  62fc20:	e7957003 	ldr	r7, [r5, r3]
  62fc24:	e5973000 	ldr	r3, [r7]
  62fc28:	e3130001 	tst	r3, #1	; 0x1
  62fc2c:	0a000012 	beq	62fc7c <_ZN4Shop6unlockEv+0x110>
  62fc30:	e59f6094 	ldr	r6, [pc, #148]	; 62fccc <_ZN4Shop6unlockEv+0x160>
  62fc34:	e7953006 	ldr	r3, [r5, r6]
  62fc38:	e59300c8 	ldr	r0, [r3, #200]
  62fc3c:	e3500000 	cmp	r0, #0	; 0x0
  62fc40:	0a000002 	beq	62fc50 <_ZN4Shop6unlockEv+0xe4>
  62fc44:	e1a01004 	mov	r1, r4
  62fc48:	e3a02000 	mov	r2, #0	; 0x0
  62fc4c:	ebf81349 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  62fc50:	e28dd010 	add	sp, sp, #16	; 0x10
  62fc54:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62fc58:	e5943000 	ldr	r3, [r4]
  62fc5c:	e1a00004 	mov	r0, r4
  62fc60:	e1a0e00f 	mov	lr, pc
  62fc64:	e593f010 	ldr	pc, [r3, #16]
  62fc68:	e59f3058 	ldr	r3, [pc, #88]	; 62fcc8 <_ZN4Shop6unlockEv+0x15c>
  62fc6c:	e7957003 	ldr	r7, [r5, r3]
  62fc70:	e5973000 	ldr	r3, [r7]
  62fc74:	e3130001 	tst	r3, #1	; 0x1
  62fc78:	1affffec 	bne	62fc30 <_ZN4Shop6unlockEv+0xc4>
  62fc7c:	e1a00007 	mov	r0, r7
  62fc80:	ebf5048c 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  62fc84:	e3500000 	cmp	r0, #0	; 0x0
  62fc88:	0affffe8 	beq	62fc30 <_ZN4Shop6unlockEv+0xc4>
  62fc8c:	e59f6038 	ldr	r6, [pc, #56]	; 62fccc <_ZN4Shop6unlockEv+0x160>
  62fc90:	e7958006 	ldr	r8, [r5, r6]
  62fc94:	e1a00008 	mov	r0, r8
  62fc98:	ebf7c196 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  62fc9c:	e1a00007 	mov	r0, r7
  62fca0:	ebf50532 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  62fca4:	e59f3024 	ldr	r3, [pc, #36]	; 62fcd0 <_ZN4Shop6unlockEv+0x164>
  62fca8:	e1a00008 	mov	r0, r8
  62fcac:	e7951003 	ldr	r1, [r5, r3]
  62fcb0:	e59f301c 	ldr	r3, [pc, #28]	; 62fcd4 <_ZN4Shop6unlockEv+0x168>
  62fcb4:	e7952003 	ldr	r2, [r5, r3]
  62fcb8:	ebf50358 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  62fcbc:	eaffffdc 	b	62fc34 <_ZN4Shop6unlockEv+0xc8>
  62fcc0:	4dbebc20 	.word	0x4dbebc20
  62fcc4:	0085590c 	.word	0x0085590c
  62fcc8:	00002200 	.word	0x00002200
  62fccc:	00002558 	.word	0x00002558
  62fcd0:	00002714 	.word	0x00002714
  62fcd4:	00001838 	.word	0x00001838
