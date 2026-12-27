/* _ZN11TrackingLog15AddEntryAirplayEid
 * TrackingLog::AddEntryAirplay(int, double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31682
 * Address: 0x0055d074  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 31682
 * Status: analysis listing
 */

0055d074 <_ZN11TrackingLog15AddEntryAirplayEid>:
  55d074:	e92d4070 	push	{r4, r5, r6, lr}
  55d078:	e59f40b4 	ldr	r4, [pc, #180]	; 55d134 <_ZN11TrackingLog15AddEntryAirplayEid+0xc0>
  55d07c:	e59f50b4 	ldr	r5, [pc, #180]	; 55d138 <_ZN11TrackingLog15AddEntryAirplayEid+0xc4>
  55d080:	e305c1f3 	movw	ip, #20979	; 0x51f3
  55d084:	e08f4004 	add	r4, pc, r4
  55d088:	e24dd038 	sub	sp, sp, #56	; 0x38
  55d08c:	e151000c 	cmp	r1, ip
  55d090:	e1a06000 	mov	r6, r0
  55d094:	e7940005 	ldr	r0, [r4, r5]
  55d098:	e305c1f1 	movw	ip, #20977	; 0x51f1
  55d09c:	e58d1010 	str	r1, [sp, #16]
  55d0a0:	e3e01000 	mvn	r1, #0	; 0x0
  55d0a4:	e280000c 	add	r0, r0, #12	; 0xc
  55d0a8:	e58d1028 	str	r1, [sp, #40]
  55d0ac:	e58d0034 	str	r0, [sp, #52]
  55d0b0:	e3a00000 	mov	r0, #0	; 0x0
  55d0b4:	e58dc004 	str	ip, [sp, #4]
  55d0b8:	e58d000c 	str	r0, [sp, #12]
  55d0bc:	e58d1014 	str	r1, [sp, #20]
  55d0c0:	e58d1018 	str	r1, [sp, #24]
  55d0c4:	e58d101c 	str	r1, [sp, #28]
  55d0c8:	e58d1020 	str	r1, [sp, #32]
  55d0cc:	e58d1024 	str	r1, [sp, #36]
  55d0d0:	0a000009 	beq	55d0fc <_ZN11TrackingLog15AddEntryAirplayEid+0x88>
  55d0d4:	e1a00006 	mov	r0, r6
  55d0d8:	e28d1004 	add	r1, sp, #4	; 0x4
  55d0dc:	ebfffbfb 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55d0e0:	e7943005 	ldr	r3, [r4, r5]
  55d0e4:	e59d4034 	ldr	r4, [sp, #52]
  55d0e8:	e244400c 	sub	r4, r4, #12	; 0xc
  55d0ec:	e1540003 	cmp	r4, r3
  55d0f0:	1a000006 	bne	55d110 <_ZN11TrackingLog15AddEntryAirplayEid+0x9c>
  55d0f4:	e28dd038 	add	sp, sp, #56	; 0x38
  55d0f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  55d0fc:	e1a00002 	mov	r0, r2
  55d100:	e1a01003 	mov	r1, r3
  55d104:	ebfffae5 	bl	55bca0 <_Z5mstosd>
  55d108:	e58d0014 	str	r0, [sp, #20]
  55d10c:	eafffff0 	b	55d0d4 <_ZN11TrackingLog15AddEntryAirplayEid+0x60>
  55d110:	e2840008 	add	r0, r4, #8	; 0x8
  55d114:	e3e01000 	mvn	r1, #0	; 0x0
  55d118:	eb1c9b70 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55d11c:	e3500000 	cmp	r0, #0	; 0x0
  55d120:	cafffff3 	bgt	55d0f4 <_ZN11TrackingLog15AddEntryAirplayEid+0x80>
  55d124:	e1a00004 	mov	r0, r4
  55d128:	e3a01000 	mov	r1, #0	; 0x0
  55d12c:	ebf8bc93 	bl	38c380 <_Z10CustomFreePvi>
  55d130:	eaffffef 	b	55d0f4 <_ZN11TrackingLog15AddEntryAirplayEid+0x80>
  55d134:	00928420 	.word	0x00928420
  55d138:	000041b8 	.word	0x000041b8
