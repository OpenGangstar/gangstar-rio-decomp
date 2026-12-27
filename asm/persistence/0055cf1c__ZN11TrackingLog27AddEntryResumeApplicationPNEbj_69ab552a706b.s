/* _ZN11TrackingLog27AddEntryResumeApplicationPNEbj
 * TrackingLog::AddEntryResumeApplicationPN(bool, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21746
 * Address: 0x0055cf1c  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 21746
 * Status: analysis listing
 */

0055cf1c <_ZN11TrackingLog27AddEntryResumeApplicationPNEbj>:
  55cf1c:	e304cdd3 	movw	ip, #19923	; 0x4dd3
  55cf20:	e59f30a8 	ldr	r3, [pc, #168]	; 55cfd0 <_ZN11TrackingLog27AddEntryResumeApplicationPNEbj+0xb4>
  55cf24:	e341c062 	movt	ip, #4194	; 0x1062
  55cf28:	e3510000 	cmp	r1, #0	; 0x0
  55cf2c:	e92d4070 	push	{r4, r5, r6, lr}
  55cf30:	e08f3003 	add	r3, pc, r3
  55cf34:	e08ce29c 	umull	lr, ip, ip, r2
  55cf38:	e24dd038 	sub	sp, sp, #56	; 0x38
  55cf3c:	e59f2090 	ldr	r2, [pc, #144]	; 55cfd4 <_ZN11TrackingLog27AddEntryResumeApplicationPNEbj+0xb8>
  55cf40:	e28d1004 	add	r1, sp, #4	; 0x4
  55cf44:	e3e04000 	mvn	r4, #0	; 0x0
  55cf48:	e58d4010 	str	r4, [sp, #16]
  55cf4c:	e58d4014 	str	r4, [sp, #20]
  55cf50:	e7935002 	ldr	r5, [r3, r2]
  55cf54:	e30223eb 	movw	r2, #9195	; 0x23eb
  55cf58:	e305318c 	movw	r3, #20876	; 0x518c
  55cf5c:	e1a0c32c 	lsr	ip, ip, #6
  55cf60:	11a03002 	movne	r3, r2
  55cf64:	e58dc00c 	str	ip, [sp, #12]
  55cf68:	e58d302c 	str	r3, [sp, #44]
  55cf6c:	e30531ec 	movw	r3, #20972	; 0x51ec
  55cf70:	e58d4018 	str	r4, [sp, #24]
  55cf74:	e58d3004 	str	r3, [sp, #4]
  55cf78:	e285300c 	add	r3, r5, #12	; 0xc
  55cf7c:	e58d401c 	str	r4, [sp, #28]
  55cf80:	e58d3034 	str	r3, [sp, #52]
  55cf84:	e58d4020 	str	r4, [sp, #32]
  55cf88:	e58d4024 	str	r4, [sp, #36]
  55cf8c:	e58d4028 	str	r4, [sp, #40]
  55cf90:	ebfffc4e 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55cf94:	e59d6034 	ldr	r6, [sp, #52]
  55cf98:	e246600c 	sub	r6, r6, #12	; 0xc
  55cf9c:	e1560005 	cmp	r6, r5
  55cfa0:	1a000001 	bne	55cfac <_ZN11TrackingLog27AddEntryResumeApplicationPNEbj+0x90>
  55cfa4:	e28dd038 	add	sp, sp, #56	; 0x38
  55cfa8:	e8bd8070 	pop	{r4, r5, r6, pc}
  55cfac:	e1a01004 	mov	r1, r4
  55cfb0:	e2860008 	add	r0, r6, #8	; 0x8
  55cfb4:	eb1c9bc9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55cfb8:	e3500000 	cmp	r0, #0	; 0x0
  55cfbc:	cafffff8 	bgt	55cfa4 <_ZN11TrackingLog27AddEntryResumeApplicationPNEbj+0x88>
  55cfc0:	e1a00006 	mov	r0, r6
  55cfc4:	e3a01000 	mov	r1, #0	; 0x0
  55cfc8:	ebf8bcec 	bl	38c380 <_Z10CustomFreePvi>
  55cfcc:	eafffff4 	b	55cfa4 <_ZN11TrackingLog27AddEntryResumeApplicationPNEbj+0x88>
  55cfd0:	00928574 	.word	0x00928574
  55cfd4:	000041b8 	.word	0x000041b8
