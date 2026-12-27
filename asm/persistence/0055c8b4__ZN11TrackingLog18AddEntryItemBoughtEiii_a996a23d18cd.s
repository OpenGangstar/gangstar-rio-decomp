/* _ZN11TrackingLog18AddEntryItemBoughtEiii
 * TrackingLog::AddEntryItemBought(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30291
 * Address: 0x0055c8b4  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 30291
 * Status: analysis listing
 */

0055c8b4 <_ZN11TrackingLog18AddEntryItemBoughtEiii>:
  55c8b4:	e59fc08c 	ldr	ip, [pc, #140]	; 55c948 <_ZN11TrackingLog18AddEntryItemBoughtEiii+0x94>
  55c8b8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55c8bc:	e59f5088 	ldr	r5, [pc, #136]	; 55c94c <_ZN11TrackingLog18AddEntryItemBoughtEiii+0x98>
  55c8c0:	e08fc00c 	add	ip, pc, ip
  55c8c4:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c8c8:	e3e04000 	mvn	r4, #0	; 0x0
  55c8cc:	e302e3d7 	movw	lr, #9175	; 0x23d7
  55c8d0:	e79c5005 	ldr	r5, [ip, r5]
  55c8d4:	e3a06000 	mov	r6, #0	; 0x0
  55c8d8:	e58d1010 	str	r1, [sp, #16]
  55c8dc:	e28d1004 	add	r1, sp, #4	; 0x4
  55c8e0:	e58d3028 	str	r3, [sp, #40]
  55c8e4:	e285300c 	add	r3, r5, #12	; 0xc
  55c8e8:	e58de004 	str	lr, [sp, #4]
  55c8ec:	e58d2014 	str	r2, [sp, #20]
  55c8f0:	e58d3034 	str	r3, [sp, #52]
  55c8f4:	e58d600c 	str	r6, [sp, #12]
  55c8f8:	e58d4018 	str	r4, [sp, #24]
  55c8fc:	e58d401c 	str	r4, [sp, #28]
  55c900:	e58d4020 	str	r4, [sp, #32]
  55c904:	e58d4024 	str	r4, [sp, #36]
  55c908:	ebfffdf0 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c90c:	e59d7034 	ldr	r7, [sp, #52]
  55c910:	e247700c 	sub	r7, r7, #12	; 0xc
  55c914:	e1570005 	cmp	r7, r5
  55c918:	1a000001 	bne	55c924 <_ZN11TrackingLog18AddEntryItemBoughtEiii+0x70>
  55c91c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c920:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55c924:	e1a01004 	mov	r1, r4
  55c928:	e2870008 	add	r0, r7, #8	; 0x8
  55c92c:	eb1c9d6b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c930:	e1500006 	cmp	r0, r6
  55c934:	cafffff8 	bgt	55c91c <_ZN11TrackingLog18AddEntryItemBoughtEiii+0x68>
  55c938:	e1a00007 	mov	r0, r7
  55c93c:	e1a01006 	mov	r1, r6
  55c940:	ebf8be8e 	bl	38c380 <_Z10CustomFreePvi>
  55c944:	eafffff4 	b	55c91c <_ZN11TrackingLog18AddEntryItemBoughtEiii+0x68>
  55c948:	00928be4 	.word	0x00928be4
  55c94c:	000041b8 	.word	0x000041b8
