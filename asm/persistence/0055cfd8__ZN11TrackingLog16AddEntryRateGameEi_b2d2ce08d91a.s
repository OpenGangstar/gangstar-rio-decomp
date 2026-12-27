/* _ZN11TrackingLog16AddEntryRateGameEi
 * TrackingLog::AddEntryRateGame(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7632
 * Address: 0x0055cfd8  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 7632
 * Status: analysis listing
 */

0055cfd8 <_ZN11TrackingLog16AddEntryRateGameEi>:
  55cfd8:	e59f308c 	ldr	r3, [pc, #140]	; 55d06c <_ZN11TrackingLog16AddEntryRateGameEi+0x94>
  55cfdc:	e30521f0 	movw	r2, #20976	; 0x51f0
  55cfe0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55cfe4:	e59f5084 	ldr	r5, [pc, #132]	; 55d070 <_ZN11TrackingLog16AddEntryRateGameEi+0x98>
  55cfe8:	e08f3003 	add	r3, pc, r3
  55cfec:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55cff0:	e3e04000 	mvn	r4, #0	; 0x0
  55cff4:	e3a07000 	mov	r7, #0	; 0x0
  55cff8:	e7935005 	ldr	r5, [r3, r5]
  55cffc:	e58d1010 	str	r1, [sp, #16]
  55d000:	e28d1004 	add	r1, sp, #4	; 0x4
  55d004:	e285300c 	add	r3, r5, #12	; 0xc
  55d008:	e58d2004 	str	r2, [sp, #4]
  55d00c:	e58d4014 	str	r4, [sp, #20]
  55d010:	e58d700c 	str	r7, [sp, #12]
  55d014:	e58d3034 	str	r3, [sp, #52]
  55d018:	e58d4018 	str	r4, [sp, #24]
  55d01c:	e58d401c 	str	r4, [sp, #28]
  55d020:	e58d4020 	str	r4, [sp, #32]
  55d024:	e58d4024 	str	r4, [sp, #36]
  55d028:	e58d4028 	str	r4, [sp, #40]
  55d02c:	ebfffc27 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55d030:	e59d6034 	ldr	r6, [sp, #52]
  55d034:	e246600c 	sub	r6, r6, #12	; 0xc
  55d038:	e1560005 	cmp	r6, r5
  55d03c:	1a000001 	bne	55d048 <_ZN11TrackingLog16AddEntryRateGameEi+0x70>
  55d040:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55d044:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55d048:	e1a01004 	mov	r1, r4
  55d04c:	e2860008 	add	r0, r6, #8	; 0x8
  55d050:	eb1c9ba2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55d054:	e1500007 	cmp	r0, r7
  55d058:	cafffff8 	bgt	55d040 <_ZN11TrackingLog16AddEntryRateGameEi+0x68>
  55d05c:	e1a00006 	mov	r0, r6
  55d060:	e1a01007 	mov	r1, r7
  55d064:	ebf8bcc5 	bl	38c380 <_Z10CustomFreePvi>
  55d068:	eafffff4 	b	55d040 <_ZN11TrackingLog16AddEntryRateGameEi+0x68>
  55d06c:	009284bc 	.word	0x009284bc
  55d070:	000041b8 	.word	0x000041b8
