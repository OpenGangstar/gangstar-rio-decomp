/* _ZN11TrackingLog27AddEntryInAppPurchaseSelectEPKcii
 * TrackingLog::AddEntryInAppPurchaseSelect(char const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20486
 * Address: 0x0055c9ec  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 20486
 * Status: analysis listing
 */

0055c9ec <_ZN11TrackingLog27AddEntryInAppPurchaseSelectEPKcii>:
  55c9ec:	e59f30a0 	ldr	r3, [pc, #160]	; 55ca94 <_ZN11TrackingLog27AddEntryInAppPurchaseSelectEPKcii+0xa8>
  55c9f0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  55c9f4:	e59f509c 	ldr	r5, [pc, #156]	; 55ca98 <_ZN11TrackingLog27AddEntryInAppPurchaseSelectEPKcii+0xac>
  55c9f8:	e08f3003 	add	r3, pc, r3
  55c9fc:	e24dd038 	sub	sp, sp, #56	; 0x38
  55ca00:	e28d6004 	add	r6, sp, #4	; 0x4
  55ca04:	e1a08000 	mov	r8, r0
  55ca08:	e7935005 	ldr	r5, [r3, r5]
  55ca0c:	e1a00006 	mov	r0, r6
  55ca10:	e3e04000 	mvn	r4, #0	; 0x0
  55ca14:	e58d4010 	str	r4, [sp, #16]
  55ca18:	e30531e2 	movw	r3, #20962	; 0x51e2
  55ca1c:	e3a07000 	mov	r7, #0	; 0x0
  55ca20:	e58d3004 	str	r3, [sp, #4]
  55ca24:	e285300c 	add	r3, r5, #12	; 0xc
  55ca28:	e58d4014 	str	r4, [sp, #20]
  55ca2c:	e58d3034 	str	r3, [sp, #52]
  55ca30:	e58d700c 	str	r7, [sp, #12]
  55ca34:	e58d4018 	str	r4, [sp, #24]
  55ca38:	e58d401c 	str	r4, [sp, #28]
  55ca3c:	e58d4020 	str	r4, [sp, #32]
  55ca40:	e58d4024 	str	r4, [sp, #36]
  55ca44:	e58d4028 	str	r4, [sp, #40]
  55ca48:	eb0001e6 	bl	55d1e8 <_ZN16TrackingLogEntry14setStringParamEPKc>
  55ca4c:	e1a01006 	mov	r1, r6
  55ca50:	e1a00008 	mov	r0, r8
  55ca54:	ebfffd9d 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55ca58:	e59d6034 	ldr	r6, [sp, #52]
  55ca5c:	e246600c 	sub	r6, r6, #12	; 0xc
  55ca60:	e1560005 	cmp	r6, r5
  55ca64:	1a000001 	bne	55ca70 <_ZN11TrackingLog27AddEntryInAppPurchaseSelectEPKcii+0x84>
  55ca68:	e28dd038 	add	sp, sp, #56	; 0x38
  55ca6c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  55ca70:	e1a01004 	mov	r1, r4
  55ca74:	e2860008 	add	r0, r6, #8	; 0x8
  55ca78:	eb1c9d18 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55ca7c:	e1500007 	cmp	r0, r7
  55ca80:	cafffff8 	bgt	55ca68 <_ZN11TrackingLog27AddEntryInAppPurchaseSelectEPKcii+0x7c>
  55ca84:	e1a00006 	mov	r0, r6
  55ca88:	e1a01007 	mov	r1, r7
  55ca8c:	ebf8be3b 	bl	38c380 <_Z10CustomFreePvi>
  55ca90:	eafffff4 	b	55ca68 <_ZN11TrackingLog27AddEntryInAppPurchaseSelectEPKcii+0x7c>
  55ca94:	00928aac 	.word	0x00928aac
  55ca98:	000041b8 	.word	0x000041b8
