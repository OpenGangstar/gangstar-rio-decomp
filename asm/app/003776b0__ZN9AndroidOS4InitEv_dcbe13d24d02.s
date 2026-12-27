/* _ZN9AndroidOS4InitEv
 * AndroidOS::Init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35382
 * Address: 0x003776b0  Size: 0x3b4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidOS
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35382
 * Status: analysis listing
 */

003776b0 <_ZN9AndroidOS4InitEv>:
  3776b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3776b4:	e59f4348 	ldr	r4, [pc, #840]	; 377a04 <_ZN9AndroidOS4InitEv+0x354>
  3776b8:	e59f3348 	ldr	r3, [pc, #840]	; 377a08 <_ZN9AndroidOS4InitEv+0x358>
  3776bc:	e24ddf45 	sub	sp, sp, #276	; 0x114
  3776c0:	e08f4004 	add	r4, pc, r4
  3776c4:	e59f5340 	ldr	r5, [pc, #832]	; 377a0c <_ZN9AndroidOS4InitEv+0x35c>
  3776c8:	e7947003 	ldr	r7, [r4, r3]
  3776cc:	e7943005 	ldr	r3, [r4, r5]
  3776d0:	e5978000 	ldr	r8, [r7]
  3776d4:	e5933000 	ldr	r3, [r3]
  3776d8:	e3580000 	cmp	r8, #0	; 0x0
  3776dc:	e58d310c 	str	r3, [sp, #268]
  3776e0:	0a000006 	beq	377700 <_ZN9AndroidOS4InitEv+0x50>
  3776e4:	e7943005 	ldr	r3, [r4, r5]
  3776e8:	e59d210c 	ldr	r2, [sp, #268]
  3776ec:	e5933000 	ldr	r3, [r3]
  3776f0:	e1520003 	cmp	r2, r3
  3776f4:	1a0000c0 	bne	3779fc <_ZN9AndroidOS4InitEv+0x34c>
  3776f8:	e28ddf45 	add	sp, sp, #276	; 0x114
  3776fc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  377700:	ebffffa5 	bl	37759c <AndroidOS_GetEnv>
  377704:	e59f3304 	ldr	r3, [pc, #772]	; 377a10 <_ZN9AndroidOS4InitEv+0x360>
  377708:	e1a01008 	mov	r1, r8
  37770c:	e3a02c01 	mov	r2, #256	; 0x100
  377710:	e28da00c 	add	sl, sp, #12	; 0xc
  377714:	e58d3004 	str	r3, [sp, #4]
  377718:	e59f32f4 	ldr	r3, [pc, #756]	; 377a14 <_ZN9AndroidOS4InitEv+0x364>
  37771c:	e1a06000 	mov	r6, r0
  377720:	e7940003 	ldr	r0, [r4, r3]
  377724:	e59d3004 	ldr	r3, [sp, #4]
  377728:	e08f3003 	add	r3, pc, r3
  37772c:	e58d3004 	str	r3, [sp, #4]
  377730:	ebffe50e 	bl	370b70 <memset@plt>
  377734:	e59f32dc 	ldr	r3, [pc, #732]	; 377a18 <_ZN9AndroidOS4InitEv+0x368>
  377738:	e1a01008 	mov	r1, r8
  37773c:	e3a02c01 	mov	r2, #256	; 0x100
  377740:	e7940003 	ldr	r0, [r4, r3]
  377744:	ebffe509 	bl	370b70 <memset@plt>
  377748:	e1a01008 	mov	r1, r8
  37774c:	e3a02c01 	mov	r2, #256	; 0x100
  377750:	e1a0000a 	mov	r0, sl
  377754:	ebffe505 	bl	370b70 <memset@plt>
  377758:	e59d9004 	ldr	r9, [sp, #4]
  37775c:	e1a0c00a 	mov	ip, sl
  377760:	e8b9000f 	ldm	r9!, {r0, r1, r2, r3}
  377764:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  377768:	e8b9000f 	ldm	r9!, {r0, r1, r2, r3}
  37776c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  377770:	e5993000 	ldr	r3, [r9]
  377774:	e1a0000a 	mov	r0, sl
  377778:	e58c3000 	str	r3, [ip]
  37777c:	ebffe378 	bl	370564 <strlen@plt>
  377780:	e59f1294 	ldr	r1, [pc, #660]	; 377a1c <_ZN9AndroidOS4InitEv+0x36c>
  377784:	e3a02010 	mov	r2, #16	; 0x10
  377788:	e08f1001 	add	r1, pc, r1
  37778c:	e08a0000 	add	r0, sl, r0
  377790:	ebffe607 	bl	370fb4 <memcpy@plt>
  377794:	e1a0000a 	mov	r0, sl
  377798:	e3a0102e 	mov	r1, #46	; 0x2e
  37779c:	e3a0202f 	mov	r2, #47	; 0x2f
  3777a0:	eb00014a 	bl	377cd0 <_ZN9AndroidOS12replaceCharsEPccc>
  3777a4:	e1a0100a 	mov	r1, sl
  3777a8:	e5963000 	ldr	r3, [r6]
  3777ac:	e1a00006 	mov	r0, r6
  3777b0:	e1a0e00f 	mov	lr, pc
  3777b4:	e593f018 	ldr	pc, [r3, #24]
  3777b8:	e3500000 	cmp	r0, #0	; 0x0
  3777bc:	e1a01000 	mov	r1, r0
  3777c0:	e5870000 	str	r0, [r7]
  3777c4:	0a00008d 	beq	377a00 <_ZN9AndroidOS4InitEv+0x350>
  3777c8:	e5963000 	ldr	r3, [r6]
  3777cc:	e1a00006 	mov	r0, r6
  3777d0:	e1a0e00f 	mov	lr, pc
  3777d4:	e593f054 	ldr	pc, [r3, #84]
  3777d8:	e59f2240 	ldr	r2, [pc, #576]	; 377a20 <_ZN9AndroidOS4InitEv+0x370>
  3777dc:	e59fb240 	ldr	fp, [pc, #576]	; 377a24 <_ZN9AndroidOS4InitEv+0x374>
  3777e0:	e08f2002 	add	r2, pc, r2
  3777e4:	e08fb00b 	add	fp, pc, fp
  3777e8:	e1a03000 	mov	r3, r0
  3777ec:	e5873000 	str	r3, [r7]
  3777f0:	e59f3230 	ldr	r3, [pc, #560]	; 377a28 <_ZN9AndroidOS4InitEv+0x378>
  3777f4:	e1a01000 	mov	r1, r0
  3777f8:	e596c000 	ldr	ip, [r6]
  3777fc:	e1a00006 	mov	r0, r6
  377800:	e08f3003 	add	r3, pc, r3
  377804:	e1a0e00f 	mov	lr, pc
  377808:	e59cf1c4 	ldr	pc, [ip, #452]
  37780c:	e59f2218 	ldr	r2, [pc, #536]	; 377a2c <_ZN9AndroidOS4InitEv+0x37c>
  377810:	e5971000 	ldr	r1, [r7]
  377814:	e1a0300b 	mov	r3, fp
  377818:	e794c002 	ldr	ip, [r4, r2]
  37781c:	e59f220c 	ldr	r2, [pc, #524]	; 377a30 <_ZN9AndroidOS4InitEv+0x380>
  377820:	e08f2002 	add	r2, pc, r2
  377824:	e58c0000 	str	r0, [ip]
  377828:	e1a00006 	mov	r0, r6
  37782c:	e596c000 	ldr	ip, [r6]
  377830:	e1a0e00f 	mov	lr, pc
  377834:	e59cf1c4 	ldr	pc, [ip, #452]
  377838:	e59f21f4 	ldr	r2, [pc, #500]	; 377a34 <_ZN9AndroidOS4InitEv+0x384>
  37783c:	e5971000 	ldr	r1, [r7]
  377840:	e1a0300b 	mov	r3, fp
  377844:	e794c002 	ldr	ip, [r4, r2]
  377848:	e59f21e8 	ldr	r2, [pc, #488]	; 377a38 <_ZN9AndroidOS4InitEv+0x388>
  37784c:	e08f2002 	add	r2, pc, r2
  377850:	e58c0000 	str	r0, [ip]
  377854:	e1a00006 	mov	r0, r6
  377858:	e596c000 	ldr	ip, [r6]
  37785c:	e1a0e00f 	mov	lr, pc
  377860:	e59cf1c4 	ldr	pc, [ip, #452]
  377864:	e59f31d0 	ldr	r3, [pc, #464]	; 377a3c <_ZN9AndroidOS4InitEv+0x38c>
  377868:	e59f21d0 	ldr	r2, [pc, #464]	; 377a40 <_ZN9AndroidOS4InitEv+0x390>
  37786c:	e5971000 	ldr	r1, [r7]
  377870:	e794c003 	ldr	ip, [r4, r3]
  377874:	e08f2002 	add	r2, pc, r2
  377878:	e59f31c4 	ldr	r3, [pc, #452]	; 377a44 <_ZN9AndroidOS4InitEv+0x394>
  37787c:	e08f3003 	add	r3, pc, r3
  377880:	e58c0000 	str	r0, [ip]
  377884:	e1a00006 	mov	r0, r6
  377888:	e596c000 	ldr	ip, [r6]
  37788c:	e1a0e00f 	mov	lr, pc
  377890:	e59cf1c4 	ldr	pc, [ip, #452]
  377894:	e59f31ac 	ldr	r3, [pc, #428]	; 377a48 <_ZN9AndroidOS4InitEv+0x398>
  377898:	e1a01008 	mov	r1, r8
  37789c:	e3a02c01 	mov	r2, #256	; 0x100
  3778a0:	e7943003 	ldr	r3, [r4, r3]
  3778a4:	e5830000 	str	r0, [r3]
  3778a8:	e1a0000a 	mov	r0, sl
  3778ac:	ebffe4af 	bl	370b70 <memset@plt>
  3778b0:	e59de004 	ldr	lr, [sp, #4]
  3778b4:	e1a0c00a 	mov	ip, sl
  3778b8:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  3778bc:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  3778c0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  3778c4:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  3778c8:	e5993000 	ldr	r3, [r9]
  3778cc:	e1a0000a 	mov	r0, sl
  3778d0:	e58c3000 	str	r3, [ip]
  3778d4:	ebffe322 	bl	370564 <strlen@plt>
  3778d8:	e59f116c 	ldr	r1, [pc, #364]	; 377a4c <_ZN9AndroidOS4InitEv+0x39c>
  3778dc:	e3a02010 	mov	r2, #16	; 0x10
  3778e0:	e08f1001 	add	r1, pc, r1
  3778e4:	e08a0000 	add	r0, sl, r0
  3778e8:	ebffe5b1 	bl	370fb4 <memcpy@plt>
  3778ec:	e1a0000a 	mov	r0, sl
  3778f0:	e3a0102e 	mov	r1, #46	; 0x2e
  3778f4:	e3a0202f 	mov	r2, #47	; 0x2f
  3778f8:	eb0000f4 	bl	377cd0 <_ZN9AndroidOS12replaceCharsEPccc>
  3778fc:	e5963000 	ldr	r3, [r6]
  377900:	e1a0100a 	mov	r1, sl
  377904:	e1a00006 	mov	r0, r6
  377908:	e1a0e00f 	mov	lr, pc
  37790c:	e593f018 	ldr	pc, [r3, #24]
  377910:	e59f3138 	ldr	r3, [pc, #312]	; 377a50 <_ZN9AndroidOS4InitEv+0x3a0>
  377914:	e7947003 	ldr	r7, [r4, r3]
  377918:	e3500000 	cmp	r0, #0	; 0x0
  37791c:	e1a01000 	mov	r1, r0
  377920:	e5870000 	str	r0, [r7]
  377924:	0a000035 	beq	377a00 <_ZN9AndroidOS4InitEv+0x350>
  377928:	e5963000 	ldr	r3, [r6]
  37792c:	e1a00006 	mov	r0, r6
  377930:	e1a0e00f 	mov	lr, pc
  377934:	e593f054 	ldr	pc, [r3, #84]
  377938:	e59f2114 	ldr	r2, [pc, #276]	; 377a54 <_ZN9AndroidOS4InitEv+0x3a4>
  37793c:	e1a0300b 	mov	r3, fp
  377940:	e08f2002 	add	r2, pc, r2
  377944:	e5870000 	str	r0, [r7]
  377948:	e1a01000 	mov	r1, r0
  37794c:	e596c000 	ldr	ip, [r6]
  377950:	e1a00006 	mov	r0, r6
  377954:	e1a0e00f 	mov	lr, pc
  377958:	e59cf1c4 	ldr	pc, [ip, #452]
  37795c:	e59f30f4 	ldr	r3, [pc, #244]	; 377a58 <_ZN9AndroidOS4InitEv+0x3a8>
  377960:	e59de004 	ldr	lr, [sp, #4]
  377964:	e1a0c00a 	mov	ip, sl
  377968:	e5cd800c 	strb	r8, [sp, #12]
  37796c:	e7943003 	ldr	r3, [r4, r3]
  377970:	e5830000 	str	r0, [r3]
  377974:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  377978:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  37797c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  377980:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  377984:	e5993000 	ldr	r3, [r9]
  377988:	e1a0000a 	mov	r0, sl
  37798c:	e58c3000 	str	r3, [ip]
  377990:	ebffe2f3 	bl	370564 <strlen@plt>
  377994:	e59f10c0 	ldr	r1, [pc, #192]	; 377a5c <_ZN9AndroidOS4InitEv+0x3ac>
  377998:	e3a02019 	mov	r2, #25	; 0x19
  37799c:	e08f1001 	add	r1, pc, r1
  3779a0:	e08a0000 	add	r0, sl, r0
  3779a4:	ebffe582 	bl	370fb4 <memcpy@plt>
  3779a8:	e1a0000a 	mov	r0, sl
  3779ac:	e3a0102e 	mov	r1, #46	; 0x2e
  3779b0:	e3a0202f 	mov	r2, #47	; 0x2f
  3779b4:	eb0000c5 	bl	377cd0 <_ZN9AndroidOS12replaceCharsEPccc>
  3779b8:	e1a0100a 	mov	r1, sl
  3779bc:	e5963000 	ldr	r3, [r6]
  3779c0:	e1a00006 	mov	r0, r6
  3779c4:	e1a0e00f 	mov	lr, pc
  3779c8:	e593f018 	ldr	pc, [r3, #24]
  3779cc:	e59f308c 	ldr	r3, [pc, #140]	; 377a60 <_ZN9AndroidOS4InitEv+0x3b0>
  3779d0:	e7947003 	ldr	r7, [r4, r3]
  3779d4:	e3500000 	cmp	r0, #0	; 0x0
  3779d8:	e1a01000 	mov	r1, r0
  3779dc:	e5870000 	str	r0, [r7]
  3779e0:	0a000006 	beq	377a00 <_ZN9AndroidOS4InitEv+0x350>
  3779e4:	e1a00006 	mov	r0, r6
  3779e8:	e5963000 	ldr	r3, [r6]
  3779ec:	e1a0e00f 	mov	lr, pc
  3779f0:	e593f054 	ldr	pc, [r3, #84]
  3779f4:	e5870000 	str	r0, [r7]
  3779f8:	eaffff39 	b	3776e4 <_ZN9AndroidOS4InitEv+0x34>
  3779fc:	ebffe40a 	bl	370a2c <__stack_chk_fail@plt>
  377a00:	ebffe2d4 	bl	370558 <exit@plt>
  377a04:	00b0dde4 	.word	0x00b0dde4
  377a08:	00001054 	.word	0x00001054
  377a0c:	00004038 	.word	0x00004038
  377a10:	00918b18 	.word	0x00918b18
  377a14:	00001274 	.word	0x00001274
  377a18:	00003704 	.word	0x00003704
  377a1c:	00918adc 	.word	0x00918adc
  377a20:	00918a94 	.word	0x00918a94
  377a24:	00918aec 	.word	0x00918aec
  377a28:	00918a88 	.word	0x00918a88
  377a2c:	000023a0 	.word	0x000023a0
  377a30:	00918aa4 	.word	0x00918aa4
  377a34:	00003d70 	.word	0x00003d70
  377a38:	00918a9c 	.word	0x00918a9c
  377a3c:	00002f08 	.word	0x00002f08
  377a40:	00918a84 	.word	0x00918a84
  377a44:	00918a88 	.word	0x00918a88
  377a48:	00002b3c 	.word	0x00002b3c
  377a4c:	00918a40 	.word	0x00918a40
  377a50:	0000226c 	.word	0x0000226c
  377a54:	009189f0 	.word	0x009189f0
  377a58:	00004b04 	.word	0x00004b04
  377a5c:	009189a4 	.word	0x009189a4
  377a60:	00004468 	.word	0x00004468
