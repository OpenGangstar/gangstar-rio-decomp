/* _Z16NativeGetCreditsRKN7gameswf12FunctionCallE
 * NativeGetCredits(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25305
 * Address: 0x005ad80c  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25305
 * Status: analysis listing
 */

005ad80c <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE>:
  5ad80c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ad810:	e59f22a8 	ldr	r2, [pc, #680]	; 5adac0 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2b4>
  5ad814:	e24dde4e 	sub	sp, sp, #1248	; 0x4e0
  5ad818:	e59f12a4 	ldr	r1, [pc, #676]	; 5adac4 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2b8>
  5ad81c:	e24dd004 	sub	sp, sp, #4	; 0x4
  5ad820:	e08f1001 	add	r1, pc, r1
  5ad824:	e28d4020 	add	r4, sp, #32	; 0x20
  5ad828:	e58d2018 	str	r2, [sp, #24]
  5ad82c:	e59dc018 	ldr	ip, [sp, #24]
  5ad830:	e58d100c 	str	r1, [sp, #12]
  5ad834:	e5903014 	ldr	r3, [r0, #20]
  5ad838:	e791100c 	ldr	r1, [r1, ip]
  5ad83c:	e590200c 	ldr	r2, [r0, #12]
  5ad840:	e0833083 	add	r3, r3, r3, lsl #1
  5ad844:	e5911000 	ldr	r1, [r1]
  5ad848:	e1a03103 	lsl	r3, r3, #2
  5ad84c:	e58d14dc 	str	r1, [sp, #1244]
  5ad850:	e5922000 	ldr	r2, [r2]
  5ad854:	e0821003 	add	r1, r2, r3
  5ad858:	e19230d3 	ldrsb	r3, [r2, r3]
  5ad85c:	e3530005 	cmp	r3, #5	; 0x5
  5ad860:	13a0e000 	movne	lr, #0	; 0x0
  5ad864:	158de01c 	strne	lr, [sp, #28]
  5ad868:	05911004 	ldreq	r1, [r1, #4]
  5ad86c:	058d101c 	streq	r1, [sp, #28]
  5ad870:	ebffae4a 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5ad874:	e3a01000 	mov	r1, #0	; 0x0
  5ad878:	e1a05000 	mov	r5, r0
  5ad87c:	e3a00060 	mov	r0, #96	; 0x60
  5ad880:	eb0f64f6 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5ad884:	e1a01005 	mov	r1, r5
  5ad888:	e1a06000 	mov	r6, r0
  5ad88c:	eb0f447b 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5ad890:	e1a00006 	mov	r0, r6
  5ad894:	ebffae79 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  5ad898:	e28d3050 	add	r3, sp, #80	; 0x50
  5ad89c:	e59f1224 	ldr	r1, [pc, #548]	; 5adac8 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2bc>
  5ad8a0:	e2433008 	sub	r3, r3, #8	; 0x8
  5ad8a4:	e1a00003 	mov	r0, r3
  5ad8a8:	e3a02001 	mov	r2, #1	; 0x1
  5ad8ac:	e08f1001 	add	r1, pc, r1
  5ad8b0:	e58d3014 	str	r3, [sp, #20]
  5ad8b4:	ebfe225f 	bl	536238 <_ZN9ResStreamC1EPKci>
  5ad8b8:	e1a00004 	mov	r0, r4
  5ad8bc:	e59d1014 	ldr	r1, [sp, #20]
  5ad8c0:	e3a02000 	mov	r2, #0	; 0x0
  5ad8c4:	ebfe1e68 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5ad8c8:	e5dd3024 	ldrb	r3, [sp, #36]
  5ad8cc:	e3530000 	cmp	r3, #0	; 0x0
  5ad8d0:	1a000043 	bne	5ad9e4 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x1d8>
  5ad8d4:	e59d000c 	ldr	r0, [sp, #12]
  5ad8d8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5ad8dc:	e59f21e8 	ldr	r2, [pc, #488]	; 5adacc <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2c0>
  5ad8e0:	e3403001 	movt	r3, #1	; 0x1
  5ad8e4:	e3a01000 	mov	r1, #0	; 0x0
  5ad8e8:	e28d5040 	add	r5, sp, #64	; 0x40
  5ad8ec:	e1a04001 	mov	r4, r1
  5ad8f0:	e1a08001 	mov	r8, r1
  5ad8f4:	e7902002 	ldr	r2, [r0, r2]
  5ad8f8:	e28dae46 	add	sl, sp, #1120	; 0x460
  5ad8fc:	e28d9e4a 	add	r9, sp, #1184	; 0x4a0
  5ad900:	e2455004 	sub	r5, r5, #4	; 0x4
  5ad904:	e28aa008 	add	sl, sl, #8	; 0x8
  5ad908:	e2899008 	add	r9, r9, #8	; 0x8
  5ad90c:	e5922000 	ldr	r2, [r2]
  5ad910:	e7927003 	ldr	r7, [r2, r3]
  5ad914:	e1a00007 	mov	r0, r7
  5ad918:	ebfddb0a 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ad91c:	e59f31ac 	ldr	r3, [pc, #428]	; 5adad0 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2c4>
  5ad920:	e08f3003 	add	r3, pc, r3
  5ad924:	e58d3008 	str	r3, [sp, #8]
  5ad928:	e59f31a4 	ldr	r3, [pc, #420]	; 5adad4 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2c8>
  5ad92c:	e08f3003 	add	r3, pc, r3
  5ad930:	e58d3004 	str	r3, [sp, #4]
  5ad934:	e59f319c 	ldr	r3, [pc, #412]	; 5adad8 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2cc>
  5ad938:	e08f3003 	add	r3, pc, r3
  5ad93c:	e58d3010 	str	r3, [sp, #16]
  5ad940:	e1a01000 	mov	r1, r0
  5ad944:	e1a00005 	mov	r0, r5
  5ad948:	e5cd803c 	strb	r8, [sp, #60]
  5ad94c:	e3a0b000 	mov	fp, #0	; 0x0
  5ad950:	e5cdb03d 	strb	fp, [sp, #61]
  5ad954:	eb11ae54 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5ad958:	e1a00006 	mov	r0, r6
  5ad95c:	e1a01005 	mov	r1, r5
  5ad960:	e2844001 	add	r4, r4, #1	; 0x1
  5ad964:	eb0f4601 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5ad968:	e1a00005 	mov	r0, r5
  5ad96c:	eb11abd5 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ad970:	e3003262 	movw	r3, #610	; 0x262
  5ad974:	e1540003 	cmp	r4, r3
  5ad978:	0a00001e 	beq	5ad9f8 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x1ec>
  5ad97c:	e1a01004 	mov	r1, r4
  5ad980:	e1a00007 	mov	r0, r7
  5ad984:	ebfddaef 	bl	524548 <_ZNK13StringManager9getStringEi>
  5ad988:	e3540008 	cmp	r4, #8	; 0x8
  5ad98c:	e1a01000 	mov	r1, r0
  5ad990:	1affffeb 	bne	5ad944 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x138>
  5ad994:	e1a0000a 	mov	r0, sl
  5ad998:	ebf70caa 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5ad99c:	e59d1008 	ldr	r1, [sp, #8]
  5ad9a0:	e1a0000a 	mov	r0, sl
  5ad9a4:	ebf70e54 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5ad9a8:	e250b000 	subs	fp, r0, #0	; 0x0
  5ad9ac:	059d1010 	ldreq	r1, [sp, #16]
  5ad9b0:	0affffe3 	beq	5ad944 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x138>
  5ad9b4:	e1a00009 	mov	r0, r9
  5ad9b8:	ebfe6537 	bl	546e9c <_Z17androidGetVersionPc>
  5ad9bc:	e3a03073 	mov	r3, #115	; 0x73
  5ad9c0:	e5cb3001 	strb	r3, [fp, #1]
  5ad9c4:	e1a0100a 	mov	r1, sl
  5ad9c8:	e59d0004 	ldr	r0, [sp, #4]
  5ad9cc:	e1a02009 	mov	r2, r9
  5ad9d0:	ebf70e0d 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5ad9d4:	e59d1004 	ldr	r1, [sp, #4]
  5ad9d8:	eaffffd9 	b	5ad944 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x138>
  5ad9dc:	e1a00004 	mov	r0, r4
  5ad9e0:	ebfe1e62 	bl	535370 <_ZN10DataStream8ReadByteEv>
  5ad9e4:	e59d3458 	ldr	r3, [sp, #1112]
  5ad9e8:	e59d2460 	ldr	r2, [sp, #1120]
  5ad9ec:	e1520003 	cmp	r2, r3
  5ad9f0:	1afffff9 	bne	5ad9dc <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x1d0>
  5ad9f4:	eaffffb6 	b	5ad8d4 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0xc8>
  5ad9f8:	e59dc01c 	ldr	ip, [sp, #28]
  5ad9fc:	e28d7d13 	add	r7, sp, #1216	; 0x4c0
  5ada00:	e59f10d4 	ldr	r1, [pc, #212]	; 5adadc <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2d0>
  5ada04:	e2877008 	add	r7, r7, #8	; 0x8
  5ada08:	e1a00007 	mov	r0, r7
  5ada0c:	e59c3000 	ldr	r3, [ip]
  5ada10:	e08f1001 	add	r1, pc, r1
  5ada14:	e593401c 	ldr	r4, [r3, #28]
  5ada18:	ebffadc2 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5ada1c:	e156000b 	cmp	r6, fp
  5ada20:	e3a03005 	mov	r3, #5	; 0x5
  5ada24:	e5cdb031 	strb	fp, [sp, #49]
  5ada28:	e5cd3030 	strb	r3, [sp, #48]
  5ada2c:	e58d6034 	str	r6, [sp, #52]
  5ada30:	0a000001 	beq	5ada3c <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x230>
  5ada34:	e1a00006 	mov	r0, r6
  5ada38:	eb0f7096 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5ada3c:	e28d5030 	add	r5, sp, #48	; 0x30
  5ada40:	e1a01007 	mov	r1, r7
  5ada44:	e1a02005 	mov	r2, r5
  5ada48:	e59d001c 	ldr	r0, [sp, #28]
  5ada4c:	e12fff34 	blx	r4
  5ada50:	e1a00005 	mov	r0, r5
  5ada54:	eb11ab9b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ada58:	e5dde4c8 	ldrb	lr, [sp, #1224]
  5ada5c:	e6af307e 	sxtb	r3, lr
  5ada60:	e3730001 	cmn	r3, #1	; 0x1
  5ada64:	0a000010 	beq	5adaac <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2a0>
  5ada68:	e59d100c 	ldr	r1, [sp, #12]
  5ada6c:	e59f306c 	ldr	r3, [pc, #108]	; 5adae0 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2d4>
  5ada70:	e59d0014 	ldr	r0, [sp, #20]
  5ada74:	e7913003 	ldr	r3, [r1, r3]
  5ada78:	e2833008 	add	r3, r3, #8	; 0x8
  5ada7c:	e58d3020 	str	r3, [sp, #32]
  5ada80:	ebfe221f 	bl	536304 <_ZN9ResStreamD1Ev>
  5ada84:	e59d2018 	ldr	r2, [sp, #24]
  5ada88:	e59dc00c 	ldr	ip, [sp, #12]
  5ada8c:	e79c3002 	ldr	r3, [ip, r2]
  5ada90:	e59d24dc 	ldr	r2, [sp, #1244]
  5ada94:	e5933000 	ldr	r3, [r3]
  5ada98:	e1520003 	cmp	r2, r3
  5ada9c:	1a000006 	bne	5adabc <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x2b0>
  5adaa0:	e28dd0e4 	add	sp, sp, #228	; 0xe4
  5adaa4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5adaa8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5adaac:	e59d04d4 	ldr	r0, [sp, #1236]
  5adab0:	e59d14d0 	ldr	r1, [sp, #1232]
  5adab4:	eb0f6442 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5adab8:	eaffffea 	b	5ada68 <_Z16NativeGetCreditsRKN7gameswf12FunctionCallE+0x25c>
  5adabc:	ebf70bda 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5adac0:	00004038 	.word	0x00004038
  5adac4:	008d7c84 	.word	0x008d7c84
  5adac8:	0077ca60 	.word	0x0077ca60
  5adacc:	000047e0 	.word	0x000047e0
  5adad0:	007a28a0 	.word	0x007a28a0
  5adad4:	00a82cac 	.word	0x00a82cac
  5adad8:	00a82ca0 	.word	0x00a82ca0
  5adadc:	007a27b4 	.word	0x007a27b4
  5adae0:	00003058 	.word	0x00003058
