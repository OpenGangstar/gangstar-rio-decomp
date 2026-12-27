/* _ZN11TrackingLog18AddEntryResumeGameEjii
 * TrackingLog::AddEntryResumeGame(unsigned int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14291
 * Address: 0x0055c448  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 14291
 * Status: analysis listing
 */

0055c448 <_ZN11TrackingLog18AddEntryResumeGameEjii>:
  55c448:	e59fc0b0 	ldr	ip, [pc, #176]	; 55c500 <_ZN11TrackingLog18AddEntryResumeGameEjii+0xb8>
  55c44c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  55c450:	e59f40ac 	ldr	r4, [pc, #172]	; 55c504 <_ZN11TrackingLog18AddEntryResumeGameEjii+0xbc>
  55c454:	e08fc00c 	add	ip, pc, ip
  55c458:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c45c:	e1a05000 	mov	r5, r0
  55c460:	e1a00001 	mov	r0, r1
  55c464:	e79c4004 	ldr	r4, [ip, r4]
  55c468:	e3e07000 	mvn	r7, #0	; 0x0
  55c46c:	e1a06002 	mov	r6, r2
  55c470:	e1a0a003 	mov	sl, r3
  55c474:	e30233d5 	movw	r3, #9173	; 0x23d5
  55c478:	e3a08000 	mov	r8, #0	; 0x0
  55c47c:	e58d3004 	str	r3, [sp, #4]
  55c480:	e284300c 	add	r3, r4, #12	; 0xc
  55c484:	e58d7010 	str	r7, [sp, #16]
  55c488:	e58d3034 	str	r3, [sp, #52]
  55c48c:	e58d800c 	str	r8, [sp, #12]
  55c490:	e58d7014 	str	r7, [sp, #20]
  55c494:	e58d7018 	str	r7, [sp, #24]
  55c498:	e58d701c 	str	r7, [sp, #28]
  55c49c:	e58d7020 	str	r7, [sp, #32]
  55c4a0:	e58d7024 	str	r7, [sp, #36]
  55c4a4:	e58d7028 	str	r7, [sp, #40]
  55c4a8:	ebfffdf2 	bl	55bc78 <_Z5mstosj>
  55c4ac:	e28d1004 	add	r1, sp, #4	; 0x4
  55c4b0:	e58d6014 	str	r6, [sp, #20]
  55c4b4:	e58da018 	str	sl, [sp, #24]
  55c4b8:	e58d0010 	str	r0, [sp, #16]
  55c4bc:	e1a00005 	mov	r0, r5
  55c4c0:	ebffff02 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c4c4:	e59d5034 	ldr	r5, [sp, #52]
  55c4c8:	e245500c 	sub	r5, r5, #12	; 0xc
  55c4cc:	e1550004 	cmp	r5, r4
  55c4d0:	1a000001 	bne	55c4dc <_ZN11TrackingLog18AddEntryResumeGameEjii+0x94>
  55c4d4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c4d8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  55c4dc:	e1a01007 	mov	r1, r7
  55c4e0:	e2850008 	add	r0, r5, #8	; 0x8
  55c4e4:	eb1c9e7d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c4e8:	e1500008 	cmp	r0, r8
  55c4ec:	cafffff8 	bgt	55c4d4 <_ZN11TrackingLog18AddEntryResumeGameEjii+0x8c>
  55c4f0:	e1a00005 	mov	r0, r5
  55c4f4:	e1a01008 	mov	r1, r8
  55c4f8:	ebf8bfa0 	bl	38c380 <_Z10CustomFreePvi>
  55c4fc:	eafffff4 	b	55c4d4 <_ZN11TrackingLog18AddEntryResumeGameEjii+0x8c>
  55c500:	00929050 	.word	0x00929050
  55c504:	000041b8 	.word	0x000041b8
