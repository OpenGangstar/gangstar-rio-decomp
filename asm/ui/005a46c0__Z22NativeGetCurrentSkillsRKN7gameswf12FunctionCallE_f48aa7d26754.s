/* _Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE
 * NativeGetCurrentSkills(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17565
 * Address: 0x005a46c0  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17565
 * Status: analysis listing
 */

005a46c0 <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE>:
  5a46c0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5a46c4:	e5903014 	ldr	r3, [r0, #20]
  5a46c8:	e590200c 	ldr	r2, [r0, #12]
  5a46cc:	e24dd020 	sub	sp, sp, #32	; 0x20
  5a46d0:	e1a0500d 	mov	r5, sp
  5a46d4:	e3a09002 	mov	r9, #2	; 0x2
  5a46d8:	e0833083 	add	r3, r3, r3, lsl #1
  5a46dc:	e3a0a000 	mov	sl, #0	; 0x0
  5a46e0:	e5922000 	ldr	r2, [r2]
  5a46e4:	e28d7004 	add	r7, sp, #4	; 0x4
  5a46e8:	e1a03103 	lsl	r3, r3, #2
  5a46ec:	e28d6018 	add	r6, sp, #24	; 0x18
  5a46f0:	e0821003 	add	r1, r2, r3
  5a46f4:	e19230d3 	ldrsb	r3, [r2, r3]
  5a46f8:	e3530005 	cmp	r3, #5	; 0x5
  5a46fc:	e3a03000 	mov	r3, #0	; 0x0
  5a4700:	13a08000 	movne	r8, #0	; 0x0
  5a4704:	05918004 	ldreq	r8, [r1, #4]
  5a4708:	e28d100c 	add	r1, sp, #12	; 0xc
  5a470c:	e58d3014 	str	r3, [sp, #20]
  5a4710:	e58d300c 	str	r3, [sp, #12]
  5a4714:	e58d3010 	str	r3, [sp, #16]
  5a4718:	e59f30b4 	ldr	r3, [pc, #180]	; 5a47d4 <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE+0x114>
  5a471c:	e79f3003 	ldr	r3, [pc, r3]
  5a4720:	e5930000 	ldr	r0, [r3]
  5a4724:	e3500000 	cmp	r0, #0	; 0x0
  5a4728:	12800eb1 	addne	r0, r0, #2832	; 0xb10
  5a472c:	ebfc953a 	bl	4c9c1c <_ZNK6Skills14GetSkillsLevelERSt6vectorIi13GameAllocatorIiEE>
  5a4730:	e1a00008 	mov	r0, r8
  5a4734:	ebffd2d1 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  5a4738:	e59d400c 	ldr	r4, [sp, #12]
  5a473c:	ea00000b 	b	5a4770 <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE+0xb0>
  5a4740:	ecb47a01 	fldmias	r4!, {s14}
  5a4744:	eeb87bc7 	fsitod	d7, s14
  5a4748:	e5cd9000 	strb	r9, [sp]
  5a474c:	e5cda001 	strb	sl, [sp, #1]
  5a4750:	ed8d7b06 	vstr	d7, [sp, #24]
  5a4754:	e8960003 	ldm	r6, {r0, r1}
  5a4758:	e8870003 	stm	r7, {r0, r1}
  5a475c:	e1a00008 	mov	r0, r8
  5a4760:	e1a0100d 	mov	r1, sp
  5a4764:	eb0f6a81 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a4768:	e1a0000d 	mov	r0, sp
  5a476c:	eb11d055 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a4770:	e59d3010 	ldr	r3, [sp, #16]
  5a4774:	e1530004 	cmp	r3, r4
  5a4778:	1afffff0 	bne	5a4740 <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE+0x80>
  5a477c:	e59f3054 	ldr	r3, [pc, #84]	; 5a47d8 <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE+0x118>
  5a4780:	e79f4003 	ldr	r4, [pc, r3]
  5a4784:	e5d43000 	ldrb	r3, [r4]
  5a4788:	e3530000 	cmp	r3, #0	; 0x0
  5a478c:	13a03000 	movne	r3, #0	; 0x0
  5a4790:	15c43000 	strbne	r3, [r4]
  5a4794:	0a000006 	beq	5a47b4 <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE+0xf4>
  5a4798:	e59d000c 	ldr	r0, [sp, #12]
  5a479c:	e3500000 	cmp	r0, #0	; 0x0
  5a47a0:	0a000001 	beq	5a47ac <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE+0xec>
  5a47a4:	e3a01000 	mov	r1, #0	; 0x0
  5a47a8:	ebf79ef4 	bl	38c380 <_Z10CustomFreePvi>
  5a47ac:	e28dd020 	add	sp, sp, #32	; 0x20
  5a47b0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5a47b4:	ebfedd49 	bl	55bce0 <_ZN11TrackingLog11GetInstanceEv>
  5a47b8:	e30213ca 	movw	r1, #9162	; 0x23ca
  5a47bc:	ebfee063 	bl	55c950 <_ZN11TrackingLog13AddEntryClickEi>
  5a47c0:	ebfedd46 	bl	55bce0 <_ZN11TrackingLog11GetInstanceEv>
  5a47c4:	ebfee75a 	bl	55e534 <_ZN11TrackingLog8SendDataEv>
  5a47c8:	e3a03001 	mov	r3, #1	; 0x1
  5a47cc:	e5c43000 	strb	r3, [r4]
  5a47d0:	eafffff0 	b	5a4798 <_Z22NativeGetCurrentSkillsRKN7gameswf12FunctionCallE+0xd8>
  5a47d4:	008e44d0 	.word	0x008e44d0
  5a47d8:	008e2c7c 	.word	0x008e2c7c
