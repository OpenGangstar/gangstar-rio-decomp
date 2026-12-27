/* _Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE
 * NativeGetCurrentCash(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21163
 * Address: 0x005ac548  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21163
 * Status: analysis listing
 */

005ac548 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE>:
  5ac548:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ac54c:	e59f42ac 	ldr	r4, [pc, #684]	; 5ac800 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2b8>
  5ac550:	e59f62ac 	ldr	r6, [pc, #684]	; 5ac804 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2bc>
  5ac554:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  5ac558:	e08f4004 	add	r4, pc, r4
  5ac55c:	e5902014 	ldr	r2, [r0, #20]
  5ac560:	e590100c 	ldr	r1, [r0, #12]
  5ac564:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5ac568:	e7940006 	ldr	r0, [r4, r6]
  5ac56c:	e3403001 	movt	r3, #1	; 0x1
  5ac570:	e59fc290 	ldr	ip, [pc, #656]	; 5ac808 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2c0>
  5ac574:	e0822082 	add	r2, r2, r2, lsl #1
  5ac578:	e590e000 	ldr	lr, [r0]
  5ac57c:	e1a02102 	lsl	r2, r2, #2
  5ac580:	e794c00c 	ldr	ip, [r4, ip]
  5ac584:	e59f0280 	ldr	r0, [pc, #640]	; 5ac80c <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2c4>
  5ac588:	e58de094 	str	lr, [sp, #148]
  5ac58c:	e5911000 	ldr	r1, [r1]
  5ac590:	e59ca000 	ldr	sl, [ip]
  5ac594:	e7940000 	ldr	r0, [r4, r0]
  5ac598:	e081c002 	add	ip, r1, r2
  5ac59c:	e19120d2 	ldrsb	r2, [r1, r2]
  5ac5a0:	e5dabc0c 	ldrb	fp, [sl, #3084]
  5ac5a4:	e3520005 	cmp	r2, #5	; 0x5
  5ac5a8:	e5900000 	ldr	r0, [r0]
  5ac5ac:	13a05000 	movne	r5, #0	; 0x0
  5ac5b0:	059c5004 	ldreq	r5, [ip, #4]
  5ac5b4:	e35b0000 	cmp	fp, #0	; 0x0
  5ac5b8:	e7908003 	ldr	r8, [r0, r3]
  5ac5bc:	1a000043 	bne	5ac6d0 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x188>
  5ac5c0:	e5953000 	ldr	r3, [r5]
  5ac5c4:	e28d9080 	add	r9, sp, #128	; 0x80
  5ac5c8:	e59f1240 	ldr	r1, [pc, #576]	; 5ac810 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2c8>
  5ac5cc:	e1a00009 	mov	r0, r9
  5ac5d0:	e28d702c 	add	r7, sp, #44	; 0x2c
  5ac5d4:	e593301c 	ldr	r3, [r3, #28]
  5ac5d8:	e08f1001 	add	r1, pc, r1
  5ac5dc:	e58d3004 	str	r3, [sp, #4]
  5ac5e0:	ebffb2d0 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ac5e4:	e1a0000a 	mov	r0, sl
  5ac5e8:	ebfc2351 	bl	4b5334 <_ZN6Player7getCashEv>
  5ac5ec:	e28d1038 	add	r1, sp, #56	; 0x38
  5ac5f0:	e3a0c002 	mov	ip, #2	; 0x2
  5ac5f4:	e5cdb02d 	strb	fp, [sp, #45]
  5ac5f8:	e5cdc02c 	strb	ip, [sp, #44]
  5ac5fc:	e2873004 	add	r3, r7, #4	; 0x4
  5ac600:	e1a02007 	mov	r2, r7
  5ac604:	ee060a90 	fmsr	s13, r0
  5ac608:	eeb87be6 	fsitod	d7, s13
  5ac60c:	ed8d7b0e 	vstr	d7, [sp, #56]
  5ac610:	e8910003 	ldm	r1, {r0, r1}
  5ac614:	e8830003 	stm	r3, {r0, r1}
  5ac618:	e1a01009 	mov	r1, r9
  5ac61c:	e59d3004 	ldr	r3, [sp, #4]
  5ac620:	e1a00005 	mov	r0, r5
  5ac624:	e12fff33 	blx	r3
  5ac628:	e1a00007 	mov	r0, r7
  5ac62c:	eb11b0a5 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ac630:	e1dd38d0 	ldrsb	r3, [sp, #128]
  5ac634:	e3730001 	cmn	r3, #1	; 0x1
  5ac638:	0a000060 	beq	5ac7c0 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x278>
  5ac63c:	e5953000 	ldr	r3, [r5]
  5ac640:	e28d906c 	add	r9, sp, #108	; 0x6c
  5ac644:	e59f11c8 	ldr	r1, [pc, #456]	; 5ac814 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2cc>
  5ac648:	e1a00009 	mov	r0, r9
  5ac64c:	e28d7020 	add	r7, sp, #32	; 0x20
  5ac650:	e08f1001 	add	r1, pc, r1
  5ac654:	e593b01c 	ldr	fp, [r3, #28]
  5ac658:	ebffb2b2 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ac65c:	e1a0000a 	mov	r0, sl
  5ac660:	ebfc2333 	bl	4b5334 <_ZN6Player7getCashEv>
  5ac664:	e3a02000 	mov	r2, #0	; 0x0
  5ac668:	e3a03001 	mov	r3, #1	; 0x1
  5ac66c:	e1a01000 	mov	r1, r0
  5ac670:	e1a00008 	mov	r0, r8
  5ac674:	ebfde062 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  5ac678:	e3a03000 	mov	r3, #0	; 0x0
  5ac67c:	e5cd3021 	strb	r3, [sp, #33]
  5ac680:	e5cd3020 	strb	r3, [sp, #32]
  5ac684:	e1a01000 	mov	r1, r0
  5ac688:	e1a00007 	mov	r0, r7
  5ac68c:	eb11b306 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ac690:	e1a01009 	mov	r1, r9
  5ac694:	e1a02007 	mov	r2, r7
  5ac698:	e1a00005 	mov	r0, r5
  5ac69c:	e12fff3b 	blx	fp
  5ac6a0:	e1a00007 	mov	r0, r7
  5ac6a4:	eb11b087 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ac6a8:	e1dd36dc 	ldrsb	r3, [sp, #108]
  5ac6ac:	e3730001 	cmn	r3, #1	; 0x1
  5ac6b0:	0a000046 	beq	5ac7d0 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x288>
  5ac6b4:	e7943006 	ldr	r3, [r4, r6]
  5ac6b8:	e59d2094 	ldr	r2, [sp, #148]
  5ac6bc:	e5933000 	ldr	r3, [r3]
  5ac6c0:	e1520003 	cmp	r2, r3
  5ac6c4:	1a000049 	bne	5ac7f0 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2a8>
  5ac6c8:	e28dd09c 	add	sp, sp, #156	; 0x9c
  5ac6cc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ac6d0:	e5953000 	ldr	r3, [r5]
  5ac6d4:	e28da058 	add	sl, sp, #88	; 0x58
  5ac6d8:	e59f1138 	ldr	r1, [pc, #312]	; 5ac818 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2d0>
  5ac6dc:	e1a0000a 	mov	r0, sl
  5ac6e0:	e28d7014 	add	r7, sp, #20	; 0x14
  5ac6e4:	e08f1001 	add	r1, pc, r1
  5ac6e8:	e593901c 	ldr	r9, [r3, #28]
  5ac6ec:	ebffb28d 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ac6f0:	ed9f7b40 	vldr	d7, [pc, #256]	; 5ac7f8 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2b0>
  5ac6f4:	e28d3038 	add	r3, sp, #56	; 0x38
  5ac6f8:	e3a0c002 	mov	ip, #2	; 0x2
  5ac6fc:	e1a02007 	mov	r2, r7
  5ac700:	ed8d7b0e 	vstr	d7, [sp, #56]
  5ac704:	e8930003 	ldm	r3, {r0, r1}
  5ac708:	e2873004 	add	r3, r7, #4	; 0x4
  5ac70c:	e5cdc014 	strb	ip, [sp, #20]
  5ac710:	e8830003 	stm	r3, {r0, r1}
  5ac714:	e3a03000 	mov	r3, #0	; 0x0
  5ac718:	e1a0100a 	mov	r1, sl
  5ac71c:	e5cd3015 	strb	r3, [sp, #21]
  5ac720:	e1a00005 	mov	r0, r5
  5ac724:	e12fff39 	blx	r9
  5ac728:	e1a00007 	mov	r0, r7
  5ac72c:	eb11b065 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ac730:	e1dd35d8 	ldrsb	r3, [sp, #88]
  5ac734:	e3730001 	cmn	r3, #1	; 0x1
  5ac738:	0a000028 	beq	5ac7e0 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x298>
  5ac73c:	e5953000 	ldr	r3, [r5]
  5ac740:	e28da044 	add	sl, sp, #68	; 0x44
  5ac744:	e59f10d0 	ldr	r1, [pc, #208]	; 5ac81c <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x2d4>
  5ac748:	e1a0000a 	mov	r0, sl
  5ac74c:	e28d7008 	add	r7, sp, #8	; 0x8
  5ac750:	e08f1001 	add	r1, pc, r1
  5ac754:	e593901c 	ldr	r9, [r3, #28]
  5ac758:	ebffb272 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ac75c:	e30e10ff 	movw	r1, #57599	; 0xe0ff
  5ac760:	e3a02000 	mov	r2, #0	; 0x0
  5ac764:	e3a03001 	mov	r3, #1	; 0x1
  5ac768:	e34015f5 	movt	r1, #1525	; 0x5f5
  5ac76c:	e1a00008 	mov	r0, r8
  5ac770:	ebfde023 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  5ac774:	e3a03000 	mov	r3, #0	; 0x0
  5ac778:	e5cd3009 	strb	r3, [sp, #9]
  5ac77c:	e5cd3008 	strb	r3, [sp, #8]
  5ac780:	e1a01000 	mov	r1, r0
  5ac784:	e1a00007 	mov	r0, r7
  5ac788:	eb11b2c7 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ac78c:	e1a0100a 	mov	r1, sl
  5ac790:	e1a02007 	mov	r2, r7
  5ac794:	e1a00005 	mov	r0, r5
  5ac798:	e12fff39 	blx	r9
  5ac79c:	e1a00007 	mov	r0, r7
  5ac7a0:	eb11b048 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ac7a4:	e1dd34d4 	ldrsb	r3, [sp, #68]
  5ac7a8:	e3730001 	cmn	r3, #1	; 0x1
  5ac7ac:	1affffc0 	bne	5ac6b4 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x16c>
  5ac7b0:	e59d0050 	ldr	r0, [sp, #80]
  5ac7b4:	e59d104c 	ldr	r1, [sp, #76]
  5ac7b8:	eb0f6901 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ac7bc:	eaffffbc 	b	5ac6b4 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x16c>
  5ac7c0:	e59d008c 	ldr	r0, [sp, #140]
  5ac7c4:	e59d1088 	ldr	r1, [sp, #136]
  5ac7c8:	eb0f68fd 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ac7cc:	eaffff9a 	b	5ac63c <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0xf4>
  5ac7d0:	e59d0078 	ldr	r0, [sp, #120]
  5ac7d4:	e59d1074 	ldr	r1, [sp, #116]
  5ac7d8:	eb0f68f9 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ac7dc:	eaffffb4 	b	5ac6b4 <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x16c>
  5ac7e0:	e59d0064 	ldr	r0, [sp, #100]
  5ac7e4:	e59d1060 	ldr	r1, [sp, #96]
  5ac7e8:	eb0f68f5 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5ac7ec:	eaffffd2 	b	5ac73c <_Z20NativeGetCurrentCashRKN7gameswf12FunctionCallE+0x1f4>
  5ac7f0:	ebf7108d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5ac7f4:	e320f000 	nop	{0}
  5ac7f8:	fc000000 	.word	0xfc000000
  5ac7fc:	4197d783 	.word	0x4197d783
  5ac800:	008d8f4c 	.word	0x008d8f4c
  5ac804:	00004038 	.word	0x00004038
  5ac808:	00003748 	.word	0x00003748
  5ac80c:	000047e0 	.word	0x000047e0
  5ac810:	007a3afc 	.word	0x007a3afc
  5ac814:	007a3a90 	.word	0x007a3a90
  5ac818:	007a39f0 	.word	0x007a39f0
  5ac81c:	007a3990 	.word	0x007a3990
