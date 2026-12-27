/* _Z16NativeTeleportToRKN7gameswf12FunctionCallE
 * NativeTeleportTo(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31063
 * Address: 0x005a56d0  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31063
 * Status: analysis listing
 */

005a56d0 <_Z16NativeTeleportToRKN7gameswf12FunctionCallE>:
  5a56d0:	e92d4030 	push	{r4, r5, lr}
  5a56d4:	ed2d8b02 	vstmdb	sp!, {d8}
  5a56d8:	e59f4100 	ldr	r4, [pc, #256]	; 5a57e0 <_Z16NativeTeleportToRKN7gameswf12FunctionCallE+0x110>
  5a56dc:	e59f3100 	ldr	r3, [pc, #256]	; 5a57e4 <_Z16NativeTeleportToRKN7gameswf12FunctionCallE+0x114>
  5a56e0:	e24dd024 	sub	sp, sp, #36	; 0x24
  5a56e4:	e08f4004 	add	r4, pc, r4
  5a56e8:	e1a05000 	mov	r5, r0
  5a56ec:	e7943003 	ldr	r3, [r4, r3]
  5a56f0:	e5d33000 	ldrb	r3, [r3]
  5a56f4:	e3530000 	cmp	r3, #0	; 0x0
  5a56f8:	0a000034 	beq	5a57d0 <_Z16NativeTeleportToRKN7gameswf12FunctionCallE+0x100>
  5a56fc:	e590200c 	ldr	r2, [r0, #12]
  5a5700:	e5903014 	ldr	r3, [r0, #20]
  5a5704:	e5922000 	ldr	r2, [r2]
  5a5708:	e0833083 	add	r3, r3, r3, lsl #1
  5a570c:	e0820103 	add	r0, r2, r3, lsl #2
  5a5710:	eb11cae8 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a5714:	e5953014 	ldr	r3, [r5, #20]
  5a5718:	e595200c 	ldr	r2, [r5, #12]
  5a571c:	e2433001 	sub	r3, r3, #1	; 0x1
  5a5720:	e5922000 	ldr	r2, [r2]
  5a5724:	e0833083 	add	r3, r3, r3, lsl #1
  5a5728:	ec410b18 	vmov	d8, r0, r1
  5a572c:	e0820103 	add	r0, r2, r3, lsl #2
  5a5730:	eb11cae0 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a5734:	eebd8bc8 	ftosizd	s16, d8
  5a5738:	e59f30a8 	ldr	r3, [pc, #168]	; 5a57e8 <_Z16NativeTeleportToRKN7gameswf12FunctionCallE+0x118>
  5a573c:	e28d2018 	add	r2, sp, #24	; 0x18
  5a5740:	e7943003 	ldr	r3, [r4, r3]
  5a5744:	ed8d8a06 	fsts	s16, [sp, #24]
  5a5748:	ec410b16 	vmov	d6, r0, r1
  5a574c:	eefd7bc6 	ftosizd	s15, d6
  5a5750:	e5931000 	ldr	r1, [r3]
  5a5754:	e28d0010 	add	r0, sp, #16	; 0x10
  5a5758:	edcd7a07 	fsts	s15, [sp, #28]
  5a575c:	ebfa39cd 	bl	433e98 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE>
  5a5760:	e59f3084 	ldr	r3, [pc, #132]	; 5a57ec <_Z16NativeTeleportToRKN7gameswf12FunctionCallE+0x11c>
  5a5764:	ed9d7a05 	flds	s14, [sp, #20]
  5a5768:	eddd7a04 	flds	s15, [sp, #16]
  5a576c:	eeb87ac7 	fsitos	s14, s14
  5a5770:	e28d1004 	add	r1, sp, #4	; 0x4
  5a5774:	e7943003 	ldr	r3, [r4, r3]
  5a5778:	e5933000 	ldr	r3, [r3]
  5a577c:	eef87ae7 	fsitos	s15, s15
  5a5780:	e1a00003 	mov	r0, r3
  5a5784:	e5933000 	ldr	r3, [r3]
  5a5788:	e593307c 	ldr	r3, [r3, #124]
  5a578c:	ed8d7a02 	fsts	s14, [sp, #8]
  5a5790:	ed9f7a11 	flds	s14, [pc, #68]
  5a5794:	ed8d7a03 	fsts	s14, [sp, #12]
  5a5798:	edcd7a01 	fsts	s15, [sp, #4]
  5a579c:	e12fff33 	blx	r3
  5a57a0:	e59f3048 	ldr	r3, [pc, #72]	; 5a57f0 <_Z16NativeTeleportToRKN7gameswf12FunctionCallE+0x120>
  5a57a4:	e3a01001 	mov	r1, #1	; 0x1
  5a57a8:	e7943003 	ldr	r3, [r4, r3]
  5a57ac:	e5930000 	ldr	r0, [r3]
  5a57b0:	ebf7cde8 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  5a57b4:	ebf7ac94 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a57b8:	e3a03001 	mov	r3, #1	; 0x1
  5a57bc:	e5c030dd 	strb	r3, [r0, #221]
  5a57c0:	ebf7adc5 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a57c4:	ebf7adbe 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  5a57c8:	ebf97f67 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a57cc:	ebf873d7 	bl	3c2730 <_ZN12GSInGameMenu13askForClosingEv>
  5a57d0:	e28dd024 	add	sp, sp, #36	; 0x24
  5a57d4:	ecbd8b02 	vldmia	sp!, {d8}
  5a57d8:	e8bd8030 	pop	{r4, r5, pc}
  5a57dc:	00000000 	.word	0x00000000
  5a57e0:	008dfdc0 	.word	0x008dfdc0
  5a57e4:	00003ba0 	.word	0x00003ba0
  5a57e8:	00003544 	.word	0x00003544
  5a57ec:	00003748 	.word	0x00003748
  5a57f0:	000047e0 	.word	0x000047e0
