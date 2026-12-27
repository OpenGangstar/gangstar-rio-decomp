/* _ZN11TrackingLog15AddEntryLevelUpEii
 * TrackingLog::AddEntryLevelUp(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20149
 * Address: 0x0055cb38  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 20149
 * Status: analysis listing
 */

0055cb38 <_ZN11TrackingLog15AddEntryLevelUpEii>:
  55cb38:	e59f308c 	ldr	r3, [pc, #140]	; 55cbcc <_ZN11TrackingLog15AddEntryLevelUpEii+0x94>
  55cb3c:	e305c1ee 	movw	ip, #20974	; 0x51ee
  55cb40:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55cb44:	e59f5084 	ldr	r5, [pc, #132]	; 55cbd0 <_ZN11TrackingLog15AddEntryLevelUpEii+0x98>
  55cb48:	e08f3003 	add	r3, pc, r3
  55cb4c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55cb50:	e3e04000 	mvn	r4, #0	; 0x0
  55cb54:	e3a06000 	mov	r6, #0	; 0x0
  55cb58:	e7935005 	ldr	r5, [r3, r5]
  55cb5c:	e58d1010 	str	r1, [sp, #16]
  55cb60:	e28d1004 	add	r1, sp, #4	; 0x4
  55cb64:	e285300c 	add	r3, r5, #12	; 0xc
  55cb68:	e58dc004 	str	ip, [sp, #4]
  55cb6c:	e58d2014 	str	r2, [sp, #20]
  55cb70:	e58d600c 	str	r6, [sp, #12]
  55cb74:	e58d3034 	str	r3, [sp, #52]
  55cb78:	e58d4018 	str	r4, [sp, #24]
  55cb7c:	e58d401c 	str	r4, [sp, #28]
  55cb80:	e58d4020 	str	r4, [sp, #32]
  55cb84:	e58d4024 	str	r4, [sp, #36]
  55cb88:	e58d4028 	str	r4, [sp, #40]
  55cb8c:	ebfffd4f 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55cb90:	e59d7034 	ldr	r7, [sp, #52]
  55cb94:	e247700c 	sub	r7, r7, #12	; 0xc
  55cb98:	e1570005 	cmp	r7, r5
  55cb9c:	1a000001 	bne	55cba8 <_ZN11TrackingLog15AddEntryLevelUpEii+0x70>
  55cba0:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55cba4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55cba8:	e1a01004 	mov	r1, r4
  55cbac:	e2870008 	add	r0, r7, #8	; 0x8
  55cbb0:	eb1c9cca 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55cbb4:	e1500006 	cmp	r0, r6
  55cbb8:	cafffff8 	bgt	55cba0 <_ZN11TrackingLog15AddEntryLevelUpEii+0x68>
  55cbbc:	e1a00007 	mov	r0, r7
  55cbc0:	e1a01006 	mov	r1, r6
  55cbc4:	ebf8bded 	bl	38c380 <_Z10CustomFreePvi>
  55cbc8:	eafffff4 	b	55cba0 <_ZN11TrackingLog15AddEntryLevelUpEii+0x68>
  55cbcc:	0092895c 	.word	0x0092895c
  55cbd0:	000041b8 	.word	0x000041b8
