/* _ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject
 * SpawnPoint::releaseSpawnObject(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35973
 * Address: 0x004c2464  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 35973
 * Status: analysis listing
 */

004c2464 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject>:
  4c2464:	e92d4030 	push	{r4, r5, lr}
  4c2468:	e2503000 	subs	r3, r0, #0	; 0x0
  4c246c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4c2470:	e58d0004 	str	r0, [sp, #4]
  4c2474:	0a000012 	beq	4c24c4 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x60>
  4c2478:	e5932008 	ldr	r2, [r3, #8]
  4c247c:	e3120c01 	tst	r2, #256	; 0x100
  4c2480:	0a00000f 	beq	4c24c4 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x60>
  4c2484:	e5932050 	ldr	r2, [r3, #80]
  4c2488:	e59f105c 	ldr	r1, [pc, #92]	; 4c24ec <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x88>
  4c248c:	e1a04302 	lsl	r4, r2, #6
  4c2490:	e79f5001 	ldr	r5, [pc, r1]
  4c2494:	e0444182 	sub	r4, r4, r2, lsl #3
  4c2498:	e0852004 	add	r2, r5, r4
  4c249c:	e59220cc 	ldr	r2, [r2, #204]
  4c24a0:	e3520000 	cmp	r2, #0	; 0x0
  4c24a4:	da000008 	ble	4c24cc <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x68>
  4c24a8:	e5933000 	ldr	r3, [r3]
  4c24ac:	e1a0e00f 	mov	lr, pc
  4c24b0:	e593f0cc 	ldr	pc, [r3, #204]
  4c24b4:	e28400a8 	add	r0, r4, #168	; 0xa8
  4c24b8:	e0850000 	add	r0, r5, r0
  4c24bc:	e28d1004 	add	r1, sp, #4	; 0x4
  4c24c0:	ebff29e7 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  4c24c4:	e28dd00c 	add	sp, sp, #12	; 0xc
  4c24c8:	e8bd8030 	pop	{r4, r5, pc}
  4c24cc:	e5933000 	ldr	r3, [r3]
  4c24d0:	e1a0e00f 	mov	lr, pc
  4c24d4:	e593f044 	ldr	pc, [r3, #68]
  4c24d8:	e59f3010 	ldr	r3, [pc, #16]	; 4c24f0 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x8c>
  4c24dc:	e28d1004 	add	r1, sp, #4	; 0x4
  4c24e0:	e79f0003 	ldr	r0, [pc, r3]
  4c24e4:	ebff29de 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  4c24e8:	eafffff5 	b	4c24c4 <_ZN10SpawnPoint18releaseSpawnObjectEP11LevelObject+0x60>
  4c24ec:	009c5a08 	.word	0x009c5a08
  4c24f0:	009c41b8 	.word	0x009c41b8
