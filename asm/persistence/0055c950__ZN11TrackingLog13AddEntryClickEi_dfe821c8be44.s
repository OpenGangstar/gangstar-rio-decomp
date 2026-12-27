/* _ZN11TrackingLog13AddEntryClickEi
 * TrackingLog::AddEntryClick(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32684
 * Address: 0x0055c950  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 32684
 * Status: analysis listing
 */

0055c950 <_ZN11TrackingLog13AddEntryClickEi>:
  55c950:	e59f308c 	ldr	r3, [pc, #140]	; 55c9e4 <_ZN11TrackingLog13AddEntryClickEi+0x94>
  55c954:	e30223db 	movw	r2, #9179	; 0x23db
  55c958:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55c95c:	e59f5084 	ldr	r5, [pc, #132]	; 55c9e8 <_ZN11TrackingLog13AddEntryClickEi+0x98>
  55c960:	e08f3003 	add	r3, pc, r3
  55c964:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c968:	e3e04000 	mvn	r4, #0	; 0x0
  55c96c:	e3a07000 	mov	r7, #0	; 0x0
  55c970:	e7935005 	ldr	r5, [r3, r5]
  55c974:	e58d1010 	str	r1, [sp, #16]
  55c978:	e28d1004 	add	r1, sp, #4	; 0x4
  55c97c:	e285300c 	add	r3, r5, #12	; 0xc
  55c980:	e58d2004 	str	r2, [sp, #4]
  55c984:	e58d4014 	str	r4, [sp, #20]
  55c988:	e58d700c 	str	r7, [sp, #12]
  55c98c:	e58d3034 	str	r3, [sp, #52]
  55c990:	e58d4018 	str	r4, [sp, #24]
  55c994:	e58d401c 	str	r4, [sp, #28]
  55c998:	e58d4020 	str	r4, [sp, #32]
  55c99c:	e58d4024 	str	r4, [sp, #36]
  55c9a0:	e58d4028 	str	r4, [sp, #40]
  55c9a4:	ebfffdc9 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c9a8:	e59d6034 	ldr	r6, [sp, #52]
  55c9ac:	e246600c 	sub	r6, r6, #12	; 0xc
  55c9b0:	e1560005 	cmp	r6, r5
  55c9b4:	1a000001 	bne	55c9c0 <_ZN11TrackingLog13AddEntryClickEi+0x70>
  55c9b8:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c9bc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55c9c0:	e1a01004 	mov	r1, r4
  55c9c4:	e2860008 	add	r0, r6, #8	; 0x8
  55c9c8:	eb1c9d44 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c9cc:	e1500007 	cmp	r0, r7
  55c9d0:	cafffff8 	bgt	55c9b8 <_ZN11TrackingLog13AddEntryClickEi+0x68>
  55c9d4:	e1a00006 	mov	r0, r6
  55c9d8:	e1a01007 	mov	r1, r7
  55c9dc:	ebf8be67 	bl	38c380 <_Z10CustomFreePvi>
  55c9e0:	eafffff4 	b	55c9b8 <_ZN11TrackingLog13AddEntryClickEi+0x68>
  55c9e4:	00928b44 	.word	0x00928b44
  55c9e8:	000041b8 	.word	0x000041b8
