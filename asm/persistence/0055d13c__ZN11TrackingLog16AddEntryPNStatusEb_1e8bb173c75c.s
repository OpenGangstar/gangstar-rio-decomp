/* _ZN11TrackingLog16AddEntryPNStatusEb
 * TrackingLog::AddEntryPNStatus(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35359
 * Address: 0x0055d13c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 35359
 * Status: analysis listing
 */

0055d13c <_ZN11TrackingLog16AddEntryPNStatusEb>:
  55d13c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55d140:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55d144:	e3510000 	cmp	r1, #0	; 0x0
  55d148:	e306c3bc 	movw	ip, #25532	; 0x63bc
  55d14c:	e59f308c 	ldr	r3, [pc, #140]	; 55d1e0 <_ZN11TrackingLog16AddEntryPNStatusEb+0xa4>
  55d150:	e30623bd 	movw	r2, #25533	; 0x63bd
  55d154:	11a0200c 	movne	r2, ip
  55d158:	e58d2010 	str	r2, [sp, #16]
  55d15c:	e59f2080 	ldr	r2, [pc, #128]	; 55d1e4 <_ZN11TrackingLog16AddEntryPNStatusEb+0xa8>
  55d160:	e08f3003 	add	r3, pc, r3
  55d164:	e28d1004 	add	r1, sp, #4	; 0x4
  55d168:	e3e04000 	mvn	r4, #0	; 0x0
  55d16c:	e58d4014 	str	r4, [sp, #20]
  55d170:	e3a07000 	mov	r7, #0	; 0x0
  55d174:	e7935002 	ldr	r5, [r3, r2]
  55d178:	e30531eb 	movw	r3, #20971	; 0x51eb
  55d17c:	e58d4018 	str	r4, [sp, #24]
  55d180:	e58d3004 	str	r3, [sp, #4]
  55d184:	e285300c 	add	r3, r5, #12	; 0xc
  55d188:	e58d700c 	str	r7, [sp, #12]
  55d18c:	e58d3034 	str	r3, [sp, #52]
  55d190:	e58d401c 	str	r4, [sp, #28]
  55d194:	e58d4020 	str	r4, [sp, #32]
  55d198:	e58d4024 	str	r4, [sp, #36]
  55d19c:	e58d4028 	str	r4, [sp, #40]
  55d1a0:	ebfffbca 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55d1a4:	e59d6034 	ldr	r6, [sp, #52]
  55d1a8:	e246600c 	sub	r6, r6, #12	; 0xc
  55d1ac:	e1560005 	cmp	r6, r5
  55d1b0:	1a000001 	bne	55d1bc <_ZN11TrackingLog16AddEntryPNStatusEb+0x80>
  55d1b4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55d1b8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55d1bc:	e1a01004 	mov	r1, r4
  55d1c0:	e2860008 	add	r0, r6, #8	; 0x8
  55d1c4:	eb1c9b45 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55d1c8:	e1500007 	cmp	r0, r7
  55d1cc:	cafffff8 	bgt	55d1b4 <_ZN11TrackingLog16AddEntryPNStatusEb+0x78>
  55d1d0:	e1a00006 	mov	r0, r6
  55d1d4:	e1a01007 	mov	r1, r7
  55d1d8:	ebf8bc68 	bl	38c380 <_Z10CustomFreePvi>
  55d1dc:	eafffff4 	b	55d1b4 <_ZN11TrackingLog16AddEntryPNStatusEb+0x78>
  55d1e0:	00928344 	.word	0x00928344
  55d1e4:	000041b8 	.word	0x000041b8
