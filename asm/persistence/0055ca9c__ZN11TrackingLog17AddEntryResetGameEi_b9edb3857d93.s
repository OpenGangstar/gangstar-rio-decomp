/* _ZN11TrackingLog17AddEntryResetGameEi
 * TrackingLog::AddEntryResetGame(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17765
 * Address: 0x0055ca9c  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 17765
 * Status: analysis listing
 */

0055ca9c <_ZN11TrackingLog17AddEntryResetGameEi>:
  55ca9c:	e59f308c 	ldr	r3, [pc, #140]	; 55cb30 <_ZN11TrackingLog17AddEntryResetGameEi+0x94>
  55caa0:	e30521ed 	movw	r2, #20973	; 0x51ed
  55caa4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55caa8:	e59f5084 	ldr	r5, [pc, #132]	; 55cb34 <_ZN11TrackingLog17AddEntryResetGameEi+0x98>
  55caac:	e08f3003 	add	r3, pc, r3
  55cab0:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55cab4:	e3e04000 	mvn	r4, #0	; 0x0
  55cab8:	e3a07000 	mov	r7, #0	; 0x0
  55cabc:	e7935005 	ldr	r5, [r3, r5]
  55cac0:	e58d1010 	str	r1, [sp, #16]
  55cac4:	e28d1004 	add	r1, sp, #4	; 0x4
  55cac8:	e285300c 	add	r3, r5, #12	; 0xc
  55cacc:	e58d2004 	str	r2, [sp, #4]
  55cad0:	e58d4014 	str	r4, [sp, #20]
  55cad4:	e58d700c 	str	r7, [sp, #12]
  55cad8:	e58d3034 	str	r3, [sp, #52]
  55cadc:	e58d4018 	str	r4, [sp, #24]
  55cae0:	e58d401c 	str	r4, [sp, #28]
  55cae4:	e58d4020 	str	r4, [sp, #32]
  55cae8:	e58d4024 	str	r4, [sp, #36]
  55caec:	e58d4028 	str	r4, [sp, #40]
  55caf0:	ebfffd76 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55caf4:	e59d6034 	ldr	r6, [sp, #52]
  55caf8:	e246600c 	sub	r6, r6, #12	; 0xc
  55cafc:	e1560005 	cmp	r6, r5
  55cb00:	1a000001 	bne	55cb0c <_ZN11TrackingLog17AddEntryResetGameEi+0x70>
  55cb04:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55cb08:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55cb0c:	e1a01004 	mov	r1, r4
  55cb10:	e2860008 	add	r0, r6, #8	; 0x8
  55cb14:	eb1c9cf1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55cb18:	e1500007 	cmp	r0, r7
  55cb1c:	cafffff8 	bgt	55cb04 <_ZN11TrackingLog17AddEntryResetGameEi+0x68>
  55cb20:	e1a00006 	mov	r0, r6
  55cb24:	e1a01007 	mov	r1, r7
  55cb28:	ebf8be14 	bl	38c380 <_Z10CustomFreePvi>
  55cb2c:	eafffff4 	b	55cb04 <_ZN11TrackingLog17AddEntryResetGameEi+0x68>
  55cb30:	009289f8 	.word	0x009289f8
  55cb34:	000041b8 	.word	0x000041b8
