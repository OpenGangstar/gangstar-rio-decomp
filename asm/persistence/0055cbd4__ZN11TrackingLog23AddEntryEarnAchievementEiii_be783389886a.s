/* _ZN11TrackingLog23AddEntryEarnAchievementEiii
 * TrackingLog::AddEntryEarnAchievement(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2143
 * Address: 0x0055cbd4  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 2143
 * Status: analysis listing
 */

0055cbd4 <_ZN11TrackingLog23AddEntryEarnAchievementEiii>:
  55cbd4:	e59fc08c 	ldr	ip, [pc, #140]	; 55cc68 <_ZN11TrackingLog23AddEntryEarnAchievementEiii+0x94>
  55cbd8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55cbdc:	e59f5088 	ldr	r5, [pc, #136]	; 55cc6c <_ZN11TrackingLog23AddEntryEarnAchievementEiii+0x98>
  55cbe0:	e08fc00c 	add	ip, pc, ip
  55cbe4:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55cbe8:	e3e04000 	mvn	r4, #0	; 0x0
  55cbec:	e302e3da 	movw	lr, #9178	; 0x23da
  55cbf0:	e79c5005 	ldr	r5, [ip, r5]
  55cbf4:	e3a06000 	mov	r6, #0	; 0x0
  55cbf8:	e58d1010 	str	r1, [sp, #16]
  55cbfc:	e28d1004 	add	r1, sp, #4	; 0x4
  55cc00:	e58d3018 	str	r3, [sp, #24]
  55cc04:	e285300c 	add	r3, r5, #12	; 0xc
  55cc08:	e58de004 	str	lr, [sp, #4]
  55cc0c:	e58d2014 	str	r2, [sp, #20]
  55cc10:	e58d3034 	str	r3, [sp, #52]
  55cc14:	e58d600c 	str	r6, [sp, #12]
  55cc18:	e58d401c 	str	r4, [sp, #28]
  55cc1c:	e58d4020 	str	r4, [sp, #32]
  55cc20:	e58d4024 	str	r4, [sp, #36]
  55cc24:	e58d4028 	str	r4, [sp, #40]
  55cc28:	ebfffd28 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55cc2c:	e59d7034 	ldr	r7, [sp, #52]
  55cc30:	e247700c 	sub	r7, r7, #12	; 0xc
  55cc34:	e1570005 	cmp	r7, r5
  55cc38:	1a000001 	bne	55cc44 <_ZN11TrackingLog23AddEntryEarnAchievementEiii+0x70>
  55cc3c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55cc40:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55cc44:	e1a01004 	mov	r1, r4
  55cc48:	e2870008 	add	r0, r7, #8	; 0x8
  55cc4c:	eb1c9ca3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55cc50:	e1500006 	cmp	r0, r6
  55cc54:	cafffff8 	bgt	55cc3c <_ZN11TrackingLog23AddEntryEarnAchievementEiii+0x68>
  55cc58:	e1a00007 	mov	r0, r7
  55cc5c:	e1a01006 	mov	r1, r6
  55cc60:	ebf8bdc6 	bl	38c380 <_Z10CustomFreePvi>
  55cc64:	eafffff4 	b	55cc3c <_ZN11TrackingLog23AddEntryEarnAchievementEiii+0x68>
  55cc68:	009288c4 	.word	0x009288c4
  55cc6c:	000041b8 	.word	0x000041b8
