/* _ZN11TrackingLog22AddEntryGameResumeByPNEbdd
 * TrackingLog::AddEntryGameResumeByPN(bool, double, double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31288
 * Address: 0x0055c70c  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 31288
 * Status: analysis listing
 */

0055c70c <_ZN11TrackingLog22AddEntryGameResumeByPNEbdd>:
  55c70c:	e59fc0cc 	ldr	ip, [pc, #204]	; 55c7e0 <_ZN11TrackingLog22AddEntryGameResumeByPNEbdd+0xd4>
  55c710:	e1a01003 	mov	r1, r3
  55c714:	e59f30c8 	ldr	r3, [pc, #200]	; 55c7e4 <_ZN11TrackingLog22AddEntryGameResumeByPNEbdd+0xd8>
  55c718:	e08fc00c 	add	ip, pc, ip
  55c71c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55c720:	e79c3003 	ldr	r3, [ip, r3]
  55c724:	e1a04000 	mov	r4, r0
  55c728:	e1a00002 	mov	r0, r2
  55c72c:	e59f20b4 	ldr	r2, [pc, #180]	; 55c7e8 <_ZN11TrackingLog22AddEntryGameResumeByPNEbdd+0xdc>
  55c730:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c734:	e5d3e000 	ldrb	lr, [r3]
  55c738:	e3a07000 	mov	r7, #0	; 0x0
  55c73c:	e3e05000 	mvn	r5, #0	; 0x0
  55c740:	e30531ec 	movw	r3, #20972	; 0x51ec
  55c744:	e79c6002 	ldr	r6, [ip, r2]
  55c748:	e15e0007 	cmp	lr, r7
  55c74c:	e305c18c 	movw	ip, #20876	; 0x518c
  55c750:	e58d3004 	str	r3, [sp, #4]
  55c754:	e286200c 	add	r2, r6, #12	; 0xc
  55c758:	e30233eb 	movw	r3, #9195	; 0x23eb
  55c75c:	e58d2034 	str	r2, [sp, #52]
  55c760:	01a0300c 	moveq	r3, ip
  55c764:	e58d5014 	str	r5, [sp, #20]
  55c768:	e58d3010 	str	r3, [sp, #16]
  55c76c:	e58d700c 	str	r7, [sp, #12]
  55c770:	e58d5018 	str	r5, [sp, #24]
  55c774:	e58d501c 	str	r5, [sp, #28]
  55c778:	e58d5020 	str	r5, [sp, #32]
  55c77c:	e58d5024 	str	r5, [sp, #36]
  55c780:	e58d5028 	str	r5, [sp, #40]
  55c784:	ebfffd45 	bl	55bca0 <_Z5mstosd>
  55c788:	e58d0014 	str	r0, [sp, #20]
  55c78c:	e1cd05d0 	ldrd	r0, [sp, #80]
  55c790:	ebfffd1e 	bl	55bc10 <_Z5mstomd>
  55c794:	e28d1004 	add	r1, sp, #4	; 0x4
  55c798:	e58d0018 	str	r0, [sp, #24]
  55c79c:	e1a00004 	mov	r0, r4
  55c7a0:	ebfffe4a 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c7a4:	e59d4034 	ldr	r4, [sp, #52]
  55c7a8:	e244400c 	sub	r4, r4, #12	; 0xc
  55c7ac:	e1540006 	cmp	r4, r6
  55c7b0:	1a000001 	bne	55c7bc <_ZN11TrackingLog22AddEntryGameResumeByPNEbdd+0xb0>
  55c7b4:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c7b8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55c7bc:	e1a01005 	mov	r1, r5
  55c7c0:	e2840008 	add	r0, r4, #8	; 0x8
  55c7c4:	eb1c9dc5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c7c8:	e1500007 	cmp	r0, r7
  55c7cc:	cafffff8 	bgt	55c7b4 <_ZN11TrackingLog22AddEntryGameResumeByPNEbdd+0xa8>
  55c7d0:	e1a00004 	mov	r0, r4
  55c7d4:	e1a01007 	mov	r1, r7
  55c7d8:	ebf8bee8 	bl	38c380 <_Z10CustomFreePvi>
  55c7dc:	eafffff4 	b	55c7b4 <_ZN11TrackingLog22AddEntryGameResumeByPNEbdd+0xa8>
  55c7e0:	00928d8c 	.word	0x00928d8c
  55c7e4:	00002918 	.word	0x00002918
  55c7e8:	000041b8 	.word	0x000041b8
