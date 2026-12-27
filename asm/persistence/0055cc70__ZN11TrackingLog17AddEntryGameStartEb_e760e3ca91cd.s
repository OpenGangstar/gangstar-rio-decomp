/* _ZN11TrackingLog17AddEntryGameStartEb
 * TrackingLog::AddEntryGameStart(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33270
 * Address: 0x0055cc70  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 33270
 * Status: analysis listing
 */

0055cc70 <_ZN11TrackingLog17AddEntryGameStartEb>:
  55cc70:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55cc74:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55cc78:	e3510000 	cmp	r1, #0	; 0x0
  55cc7c:	e302c2eb 	movw	ip, #8939	; 0x22eb
  55cc80:	e59f308c 	ldr	r3, [pc, #140]	; 55cd14 <_ZN11TrackingLog17AddEntryGameStartEb+0xa4>
  55cc84:	e30222ec 	movw	r2, #8940	; 0x22ec
  55cc88:	11a0200c 	movne	r2, ip
  55cc8c:	e58d2010 	str	r2, [sp, #16]
  55cc90:	e59f2080 	ldr	r2, [pc, #128]	; 55cd18 <_ZN11TrackingLog17AddEntryGameStartEb+0xa8>
  55cc94:	e08f3003 	add	r3, pc, r3
  55cc98:	e28d1004 	add	r1, sp, #4	; 0x4
  55cc9c:	e3e04000 	mvn	r4, #0	; 0x0
  55cca0:	e58d4014 	str	r4, [sp, #20]
  55cca4:	e3a07000 	mov	r7, #0	; 0x0
  55cca8:	e7935002 	ldr	r5, [r3, r2]
  55ccac:	e30233d6 	movw	r3, #9174	; 0x23d6
  55ccb0:	e58d4018 	str	r4, [sp, #24]
  55ccb4:	e58d3004 	str	r3, [sp, #4]
  55ccb8:	e285300c 	add	r3, r5, #12	; 0xc
  55ccbc:	e58d700c 	str	r7, [sp, #12]
  55ccc0:	e58d3034 	str	r3, [sp, #52]
  55ccc4:	e58d401c 	str	r4, [sp, #28]
  55ccc8:	e58d4020 	str	r4, [sp, #32]
  55cccc:	e58d4024 	str	r4, [sp, #36]
  55ccd0:	e58d4028 	str	r4, [sp, #40]
  55ccd4:	ebfffcfd 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55ccd8:	e59d6034 	ldr	r6, [sp, #52]
  55ccdc:	e246600c 	sub	r6, r6, #12	; 0xc
  55cce0:	e1560005 	cmp	r6, r5
  55cce4:	1a000001 	bne	55ccf0 <_ZN11TrackingLog17AddEntryGameStartEb+0x80>
  55cce8:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55ccec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55ccf0:	e1a01004 	mov	r1, r4
  55ccf4:	e2860008 	add	r0, r6, #8	; 0x8
  55ccf8:	eb1c9c78 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55ccfc:	e1500007 	cmp	r0, r7
  55cd00:	cafffff8 	bgt	55cce8 <_ZN11TrackingLog17AddEntryGameStartEb+0x78>
  55cd04:	e1a00006 	mov	r0, r6
  55cd08:	e1a01007 	mov	r1, r7
  55cd0c:	ebf8bd9b 	bl	38c380 <_Z10CustomFreePvi>
  55cd10:	eafffff4 	b	55cce8 <_ZN11TrackingLog17AddEntryGameStartEb+0x78>
  55cd14:	00928810 	.word	0x00928810
  55cd18:	000041b8 	.word	0x000041b8
