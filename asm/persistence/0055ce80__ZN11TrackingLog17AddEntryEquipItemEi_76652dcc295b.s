/* _ZN11TrackingLog17AddEntryEquipItemEi
 * TrackingLog::AddEntryEquipItem(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 656
 * Address: 0x0055ce80  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 656
 * Status: analysis listing
 */

0055ce80 <_ZN11TrackingLog17AddEntryEquipItemEi>:
  55ce80:	e59f308c 	ldr	r3, [pc, #140]	; 55cf14 <_ZN11TrackingLog17AddEntryEquipItemEi+0x94>
  55ce84:	e30521ef 	movw	r2, #20975	; 0x51ef
  55ce88:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55ce8c:	e59f5084 	ldr	r5, [pc, #132]	; 55cf18 <_ZN11TrackingLog17AddEntryEquipItemEi+0x98>
  55ce90:	e08f3003 	add	r3, pc, r3
  55ce94:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55ce98:	e3e04000 	mvn	r4, #0	; 0x0
  55ce9c:	e3a07000 	mov	r7, #0	; 0x0
  55cea0:	e7935005 	ldr	r5, [r3, r5]
  55cea4:	e58d1010 	str	r1, [sp, #16]
  55cea8:	e28d1004 	add	r1, sp, #4	; 0x4
  55ceac:	e285300c 	add	r3, r5, #12	; 0xc
  55ceb0:	e58d2004 	str	r2, [sp, #4]
  55ceb4:	e58d4014 	str	r4, [sp, #20]
  55ceb8:	e58d700c 	str	r7, [sp, #12]
  55cebc:	e58d3034 	str	r3, [sp, #52]
  55cec0:	e58d4018 	str	r4, [sp, #24]
  55cec4:	e58d401c 	str	r4, [sp, #28]
  55cec8:	e58d4020 	str	r4, [sp, #32]
  55cecc:	e58d4024 	str	r4, [sp, #36]
  55ced0:	e58d4028 	str	r4, [sp, #40]
  55ced4:	ebfffc7d 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55ced8:	e59d6034 	ldr	r6, [sp, #52]
  55cedc:	e246600c 	sub	r6, r6, #12	; 0xc
  55cee0:	e1560005 	cmp	r6, r5
  55cee4:	1a000001 	bne	55cef0 <_ZN11TrackingLog17AddEntryEquipItemEi+0x70>
  55cee8:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55ceec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55cef0:	e1a01004 	mov	r1, r4
  55cef4:	e2860008 	add	r0, r6, #8	; 0x8
  55cef8:	eb1c9bf8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55cefc:	e1500007 	cmp	r0, r7
  55cf00:	cafffff8 	bgt	55cee8 <_ZN11TrackingLog17AddEntryEquipItemEi+0x68>
  55cf04:	e1a00006 	mov	r0, r6
  55cf08:	e1a01007 	mov	r1, r7
  55cf0c:	ebf8bd1b 	bl	38c380 <_Z10CustomFreePvi>
  55cf10:	eafffff4 	b	55cee8 <_ZN11TrackingLog17AddEntryEquipItemEi+0x68>
  55cf14:	00928614 	.word	0x00928614
  55cf18:	000041b8 	.word	0x000041b8
