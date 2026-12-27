/* _ZN18AchievementManager11recordStuntEv
 * AchievementManager::recordStunt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16262
 * Address: 0x00460424  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16262
 * Status: analysis listing
 */

00460424 <_ZN18AchievementManager11recordStuntEv>:
  460424:	e59f3054 	ldr	r3, [pc, #84]	; 460480 <_ZN18AchievementManager11recordStuntEv+0x5c>
  460428:	e59f1054 	ldr	r1, [pc, #84]	; 460484 <_ZN18AchievementManager11recordStuntEv+0x60>
  46042c:	e79f2003 	ldr	r2, [pc, r3]
  460430:	e79f1001 	ldr	r1, [pc, r1]
  460434:	edd17a00 	flds	s15, [r1]
  460438:	e5923000 	ldr	r3, [r2]
  46043c:	eef87ae7 	fsitos	s15, s15
  460440:	e59f1040 	ldr	r1, [pc, #64]	; 460488 <_ZN18AchievementManager11recordStuntEv+0x64>
  460444:	e2833001 	add	r3, r3, #1	; 0x1
  460448:	ee073a10 	fmsr	s14, r3
  46044c:	e79f1001 	ldr	r1, [pc, r1]
  460450:	e5823000 	str	r3, [r2]
  460454:	e5910000 	ldr	r0, [r1]
  460458:	eef86ac7 	fsitos	s13, s14
  46045c:	ed9f7a06 	flds	s14, [pc, #24]
  460460:	e2800d2e 	add	r0, r0, #2944	; 0xb80
  460464:	e2800008 	add	r0, r0, #8	; 0x8
  460468:	ee267a87 	fmuls	s14, s13, s14
  46046c:	eec77a27 	fdivs	s15, s14, s15
  460470:	eefd7ae7 	ftosizs	s15, s15
  460474:	ee171a90 	fmrs	r1, s15
  460478:	eafff55b 	b	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  46047c:	42c80000 	.word	0x42c80000
  460480:	00a26478 	.word	0x00a26478
  460484:	00a279c0 	.word	0x00a279c0
  460488:	00a2755c 	.word	0x00a2755c
