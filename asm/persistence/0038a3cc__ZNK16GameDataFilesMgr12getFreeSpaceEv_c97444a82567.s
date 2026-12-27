/* _ZNK16GameDataFilesMgr12getFreeSpaceEv
 * GameDataFilesMgr::getFreeSpace() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35974
 * Address: 0x0038a3cc  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 35974
 * Status: analysis listing
 */

0038a3cc <_ZNK16GameDataFilesMgr12getFreeSpaceEv>:
  38a3cc:	e59f3084 	ldr	r3, [pc, #132]	; 38a458 <_ZNK16GameDataFilesMgr12getFreeSpaceEv+0x8c>
  38a3d0:	e92d4030 	push	{r4, r5, lr}
  38a3d4:	e79f4003 	ldr	r4, [pc, r3]
  38a3d8:	e24dde46 	sub	sp, sp, #1120	; 0x460
  38a3dc:	e5943000 	ldr	r3, [r4]
  38a3e0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  38a3e4:	e28d5068 	add	r5, sp, #104	; 0x68
  38a3e8:	e2455004 	sub	r5, r5, #4	; 0x4
  38a3ec:	e58d3464 	str	r3, [sp, #1124]
  38a3f0:	eb1608c2 	bl	90c700 <_ZN3glf2fs10GetHomeDirEv>
  38a3f4:	e59fc060 	ldr	ip, [pc, #96]	; 38a45c <_ZNK16GameDataFilesMgr12getFreeSpaceEv+0x90>
  38a3f8:	e3a02002 	mov	r2, #2	; 0x2
  38a3fc:	e3a01b01 	mov	r1, #1024	; 0x400
  38a400:	e08fc00c 	add	ip, pc, ip
  38a404:	e58dc000 	str	ip, [sp]
  38a408:	e1a03000 	mov	r3, r0
  38a40c:	e1a00005 	mov	r0, r5
  38a410:	eb1606a8 	bl	90beb8 <_ZN3glf9VJoinPathEPcjjz>
  38a414:	e28d1008 	add	r1, sp, #8	; 0x8
  38a418:	e1a00005 	mov	r0, r5
  38a41c:	ebff9be6 	bl	3713bc <_ZN3glf11GlobalsBaseD1Ev-0x18c>
  38a420:	e59d100c 	ldr	r1, [sp, #12]
  38a424:	e59d2020 	ldr	r2, [sp, #32]
  38a428:	e59dc464 	ldr	ip, [sp, #1124]
  38a42c:	e5940000 	ldr	r0, [r4]
  38a430:	e0832192 	umull	r2, r3, r2, r1
  38a434:	e15c0000 	cmp	ip, r0
  38a438:	e59d0024 	ldr	r0, [sp, #36]
  38a43c:	e0213091 	mla	r1, r1, r0, r3
  38a440:	e1a00002 	mov	r0, r2
  38a444:	1a000002 	bne	38a454 <_ZNK16GameDataFilesMgr12getFreeSpaceEv+0x88>
  38a448:	e28dd06c 	add	sp, sp, #108	; 0x6c
  38a44c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  38a450:	e8bd8030 	pop	{r4, r5, pc}
  38a454:	ebff9974 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  38a458:	00aff108 	.word	0x00aff108
  38a45c:	009da8c8 	.word	0x009da8c8
