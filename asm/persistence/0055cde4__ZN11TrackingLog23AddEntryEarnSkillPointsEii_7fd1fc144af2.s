/* _ZN11TrackingLog23AddEntryEarnSkillPointsEii
 * TrackingLog::AddEntryEarnSkillPoints(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24054
 * Address: 0x0055cde4  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 24054
 * Status: analysis listing
 */

0055cde4 <_ZN11TrackingLog23AddEntryEarnSkillPointsEii>:
  55cde4:	e59f308c 	ldr	r3, [pc, #140]	; 55ce78 <_ZN11TrackingLog23AddEntryEarnSkillPointsEii+0x94>
  55cde8:	e302c3d9 	movw	ip, #9177	; 0x23d9
  55cdec:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55cdf0:	e59f5084 	ldr	r5, [pc, #132]	; 55ce7c <_ZN11TrackingLog23AddEntryEarnSkillPointsEii+0x98>
  55cdf4:	e08f3003 	add	r3, pc, r3
  55cdf8:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55cdfc:	e3e04000 	mvn	r4, #0	; 0x0
  55ce00:	e3a06000 	mov	r6, #0	; 0x0
  55ce04:	e7935005 	ldr	r5, [r3, r5]
  55ce08:	e58d1010 	str	r1, [sp, #16]
  55ce0c:	e28d1004 	add	r1, sp, #4	; 0x4
  55ce10:	e285300c 	add	r3, r5, #12	; 0xc
  55ce14:	e58dc004 	str	ip, [sp, #4]
  55ce18:	e58d2014 	str	r2, [sp, #20]
  55ce1c:	e58d600c 	str	r6, [sp, #12]
  55ce20:	e58d3034 	str	r3, [sp, #52]
  55ce24:	e58d4018 	str	r4, [sp, #24]
  55ce28:	e58d401c 	str	r4, [sp, #28]
  55ce2c:	e58d4020 	str	r4, [sp, #32]
  55ce30:	e58d4024 	str	r4, [sp, #36]
  55ce34:	e58d4028 	str	r4, [sp, #40]
  55ce38:	ebfffca4 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55ce3c:	e59d7034 	ldr	r7, [sp, #52]
  55ce40:	e247700c 	sub	r7, r7, #12	; 0xc
  55ce44:	e1570005 	cmp	r7, r5
  55ce48:	1a000001 	bne	55ce54 <_ZN11TrackingLog23AddEntryEarnSkillPointsEii+0x70>
  55ce4c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55ce50:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55ce54:	e1a01004 	mov	r1, r4
  55ce58:	e2870008 	add	r0, r7, #8	; 0x8
  55ce5c:	eb1c9c1f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55ce60:	e1500006 	cmp	r0, r6
  55ce64:	cafffff8 	bgt	55ce4c <_ZN11TrackingLog23AddEntryEarnSkillPointsEii+0x68>
  55ce68:	e1a00007 	mov	r0, r7
  55ce6c:	e1a01006 	mov	r1, r6
  55ce70:	ebf8bd42 	bl	38c380 <_Z10CustomFreePvi>
  55ce74:	eafffff4 	b	55ce4c <_ZN11TrackingLog23AddEntryEarnSkillPointsEii+0x68>
  55ce78:	009286b0 	.word	0x009286b0
  55ce7c:	000041b8 	.word	0x000041b8
