/* _ZN11ASpriteData4SwapEv
 * ASpriteData::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4875
 * Address: 0x005207ac  Size: 0x35c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4875
 * Status: analysis listing
 */

005207ac <_ZN11ASpriteData4SwapEv>:
  5207ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5207b0:	e5902000 	ldr	r2, [r0]
  5207b4:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  5207b8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5207bc:	e1520003 	cmp	r2, r3
  5207c0:	e1a04000 	mov	r4, r0
  5207c4:	ca000001 	bgt	5207d0 <_ZN11ASpriteData4SwapEv+0x24>
  5207c8:	e28dd008 	add	sp, sp, #8	; 0x8
  5207cc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5207d0:	eb009dfc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5207d4:	e2840004 	add	r0, r4, #4	; 0x4
  5207d8:	eb009dfa 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5207dc:	e2840008 	add	r0, r4, #8	; 0x8
  5207e0:	eb009df8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5207e4:	e284000c 	add	r0, r4, #12	; 0xc
  5207e8:	eb009df6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5207ec:	e2840010 	add	r0, r4, #16	; 0x10
  5207f0:	eb009df4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5207f4:	e2840014 	add	r0, r4, #20	; 0x14
  5207f8:	eb009df2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5207fc:	e2840018 	add	r0, r4, #24	; 0x18
  520800:	eb009df0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  520804:	e284001c 	add	r0, r4, #28	; 0x1c
  520808:	eb009dee 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  52080c:	e2840020 	add	r0, r4, #32	; 0x20
  520810:	eb009dec 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  520814:	e2840024 	add	r0, r4, #36	; 0x24
  520818:	eb009dea 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  52081c:	e2840028 	add	r0, r4, #40	; 0x28
  520820:	eb009de8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  520824:	e284002c 	add	r0, r4, #44	; 0x2c
  520828:	eb009de6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  52082c:	e2840030 	add	r0, r4, #48	; 0x30
  520830:	eb009de4 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  520834:	e2840034 	add	r0, r4, #52	; 0x34
  520838:	eb009de2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  52083c:	e5943000 	ldr	r3, [r4]
  520840:	e3530000 	cmp	r3, #0	; 0x0
  520844:	da00000a 	ble	520874 <_ZN11ASpriteData4SwapEv+0xc8>
  520848:	e3a05000 	mov	r5, #0	; 0x0
  52084c:	e1a06005 	mov	r6, r5
  520850:	e594001c 	ldr	r0, [r4, #28]
  520854:	e2866001 	add	r6, r6, #1	; 0x1
  520858:	e0840000 	add	r0, r4, r0
  52085c:	e0800005 	add	r0, r0, r5
  520860:	e2855014 	add	r5, r5, #20	; 0x14
  520864:	eb0002c5 	bl	521380 <_ZN11ASpriteData5Image4SwapEv>
  520868:	e5943000 	ldr	r3, [r4]
  52086c:	e1530006 	cmp	r3, r6
  520870:	cafffff6 	bgt	520850 <_ZN11ASpriteData4SwapEv+0xa4>
  520874:	e5943004 	ldr	r3, [r4, #4]
  520878:	e3530000 	cmp	r3, #0	; 0x0
  52087c:	da00000a 	ble	5208ac <_ZN11ASpriteData4SwapEv+0x100>
  520880:	e3a05000 	mov	r5, #0	; 0x0
  520884:	e1a06005 	mov	r6, r5
  520888:	e5940020 	ldr	r0, [r4, #32]
  52088c:	e2866001 	add	r6, r6, #1	; 0x1
  520890:	e0840000 	add	r0, r4, r0
  520894:	e0800005 	add	r0, r0, r5
  520898:	e285500a 	add	r5, r5, #10	; 0xa
  52089c:	eb000313 	bl	5214f0 <_ZN11ASpriteData6Module4SwapEv>
  5208a0:	e5943004 	ldr	r3, [r4, #4]
  5208a4:	e1530006 	cmp	r3, r6
  5208a8:	cafffff6 	bgt	520888 <_ZN11ASpriteData4SwapEv+0xdc>
  5208ac:	e5943008 	ldr	r3, [r4, #8]
  5208b0:	e3530000 	cmp	r3, #0	; 0x0
  5208b4:	da00005c 	ble	520a2c <_ZN11ASpriteData4SwapEv+0x280>
  5208b8:	e3a0c000 	mov	ip, #0	; 0x0
  5208bc:	e3a00001 	mov	r0, #1	; 0x1
  5208c0:	e5943024 	ldr	r3, [r4, #36]
  5208c4:	e3500000 	cmp	r0, #0	; 0x0
  5208c8:	e58d0004 	str	r0, [sp, #4]
  5208cc:	e0843003 	add	r3, r4, r3
  5208d0:	e083320c 	add	r3, r3, ip, lsl #4
  5208d4:	1a000011 	bne	520920 <_ZN11ASpriteData4SwapEv+0x174>
  5208d8:	e2832001 	add	r2, r3, #1	; 0x1
  5208dc:	e2831002 	add	r1, r3, #2	; 0x2
  5208e0:	e5d16001 	ldrb	r6, [r1, #1]
  5208e4:	e1520001 	cmp	r2, r1
  5208e8:	e5525001 	ldrb	r5, [r2, #-1]
  5208ec:	e1a08002 	mov	r8, r2
  5208f0:	e1a07001 	mov	r7, r1
  5208f4:	e0265005 	eor	r5, r6, r5
  5208f8:	e5425001 	strb	r5, [r2, #-1]
  5208fc:	e5d16001 	ldrb	r6, [r1, #1]
  520900:	e0255006 	eor	r5, r5, r6
  520904:	e5c15001 	strb	r5, [r1, #1]
  520908:	e5526001 	ldrb	r6, [r2, #-1]
  52090c:	e2411001 	sub	r1, r1, #1	; 0x1
  520910:	e0255006 	eor	r5, r5, r6
  520914:	e5425001 	strb	r5, [r2, #-1]
  520918:	e2822001 	add	r2, r2, #1	; 0x1
  52091c:	3affffef 	bcc	5208e0 <_ZN11ASpriteData4SwapEv+0x134>
  520920:	e3500000 	cmp	r0, #0	; 0x0
  520924:	e58d0004 	str	r0, [sp, #4]
  520928:	1a000011 	bne	520974 <_ZN11ASpriteData4SwapEv+0x1c8>
  52092c:	e2832005 	add	r2, r3, #5	; 0x5
  520930:	e2831006 	add	r1, r3, #6	; 0x6
  520934:	e5d16001 	ldrb	r6, [r1, #1]
  520938:	e1520001 	cmp	r2, r1
  52093c:	e5525001 	ldrb	r5, [r2, #-1]
  520940:	e1a08002 	mov	r8, r2
  520944:	e1a07001 	mov	r7, r1
  520948:	e0265005 	eor	r5, r6, r5
  52094c:	e5425001 	strb	r5, [r2, #-1]
  520950:	e5d16001 	ldrb	r6, [r1, #1]
  520954:	e0255006 	eor	r5, r5, r6
  520958:	e5c15001 	strb	r5, [r1, #1]
  52095c:	e5526001 	ldrb	r6, [r2, #-1]
  520960:	e2411001 	sub	r1, r1, #1	; 0x1
  520964:	e0255006 	eor	r5, r5, r6
  520968:	e5425001 	strb	r5, [r2, #-1]
  52096c:	e2822001 	add	r2, r2, #1	; 0x1
  520970:	3affffef 	bcc	520934 <_ZN11ASpriteData4SwapEv+0x188>
  520974:	e3500000 	cmp	r0, #0	; 0x0
  520978:	e58d0004 	str	r0, [sp, #4]
  52097c:	1a000011 	bne	5209c8 <_ZN11ASpriteData4SwapEv+0x21c>
  520980:	e2832009 	add	r2, r3, #9	; 0x9
  520984:	e283100a 	add	r1, r3, #10	; 0xa
  520988:	e5d16001 	ldrb	r6, [r1, #1]
  52098c:	e1520001 	cmp	r2, r1
  520990:	e5525001 	ldrb	r5, [r2, #-1]
  520994:	e1a08002 	mov	r8, r2
  520998:	e1a07001 	mov	r7, r1
  52099c:	e0265005 	eor	r5, r6, r5
  5209a0:	e5425001 	strb	r5, [r2, #-1]
  5209a4:	e5d16001 	ldrb	r6, [r1, #1]
  5209a8:	e0255006 	eor	r5, r5, r6
  5209ac:	e5c15001 	strb	r5, [r1, #1]
  5209b0:	e5526001 	ldrb	r6, [r2, #-1]
  5209b4:	e2411001 	sub	r1, r1, #1	; 0x1
  5209b8:	e0255006 	eor	r5, r5, r6
  5209bc:	e5425001 	strb	r5, [r2, #-1]
  5209c0:	e2822001 	add	r2, r2, #1	; 0x1
  5209c4:	3affffef 	bcc	520988 <_ZN11ASpriteData4SwapEv+0x1dc>
  5209c8:	e3500000 	cmp	r0, #0	; 0x0
  5209cc:	e58d0004 	str	r0, [sp, #4]
  5209d0:	1a000011 	bne	520a1c <_ZN11ASpriteData4SwapEv+0x270>
  5209d4:	e283200e 	add	r2, r3, #14	; 0xe
  5209d8:	e283300d 	add	r3, r3, #13	; 0xd
  5209dc:	e5d25001 	ldrb	r5, [r2, #1]
  5209e0:	e1530002 	cmp	r3, r2
  5209e4:	e5531001 	ldrb	r1, [r3, #-1]
  5209e8:	e1a07003 	mov	r7, r3
  5209ec:	e1a06002 	mov	r6, r2
  5209f0:	e0251001 	eor	r1, r5, r1
  5209f4:	e5431001 	strb	r1, [r3, #-1]
  5209f8:	e5d25001 	ldrb	r5, [r2, #1]
  5209fc:	e0211005 	eor	r1, r1, r5
  520a00:	e5c21001 	strb	r1, [r2, #1]
  520a04:	e5535001 	ldrb	r5, [r3, #-1]
  520a08:	e2422001 	sub	r2, r2, #1	; 0x1
  520a0c:	e0211005 	eor	r1, r1, r5
  520a10:	e5431001 	strb	r1, [r3, #-1]
  520a14:	e2833001 	add	r3, r3, #1	; 0x1
  520a18:	3affffef 	bcc	5209dc <_ZN11ASpriteData4SwapEv+0x230>
  520a1c:	e5943008 	ldr	r3, [r4, #8]
  520a20:	e28cc001 	add	ip, ip, #1	; 0x1
  520a24:	e153000c 	cmp	r3, ip
  520a28:	caffffa4 	bgt	5208c0 <_ZN11ASpriteData4SwapEv+0x114>
  520a2c:	e594300c 	ldr	r3, [r4, #12]
  520a30:	e3530000 	cmp	r3, #0	; 0x0
  520a34:	da00000a 	ble	520a64 <_ZN11ASpriteData4SwapEv+0x2b8>
  520a38:	e3a05000 	mov	r5, #0	; 0x0
  520a3c:	e1a06005 	mov	r6, r5
  520a40:	e5940028 	ldr	r0, [r4, #40]
  520a44:	e2866001 	add	r6, r6, #1	; 0x1
  520a48:	e0840000 	add	r0, r4, r0
  520a4c:	e0800005 	add	r0, r0, r5
  520a50:	e285501c 	add	r5, r5, #28	; 0x1c
  520a54:	eb000303 	bl	521668 <_ZN11ASpriteData5Frame4SwapEv>
  520a58:	e594300c 	ldr	r3, [r4, #12]
  520a5c:	e1530006 	cmp	r3, r6
  520a60:	cafffff6 	bgt	520a40 <_ZN11ASpriteData4SwapEv+0x294>
  520a64:	e5943010 	ldr	r3, [r4, #16]
  520a68:	e3530000 	cmp	r3, #0	; 0x0
  520a6c:	da000008 	ble	520a94 <_ZN11ASpriteData4SwapEv+0x2e8>
  520a70:	e3a05000 	mov	r5, #0	; 0x0
  520a74:	e594002c 	ldr	r0, [r4, #44]
  520a78:	e0840000 	add	r0, r4, r0
  520a7c:	e0800185 	add	r0, r0, r5, lsl #3
  520a80:	e2855001 	add	r5, r5, #1	; 0x1
  520a84:	eb0003c1 	bl	521990 <_ZN11ASpriteData7FModule4SwapEv>
  520a88:	e5943010 	ldr	r3, [r4, #16]
  520a8c:	e1530005 	cmp	r3, r5
  520a90:	cafffff7 	bgt	520a74 <_ZN11ASpriteData4SwapEv+0x2c8>
  520a94:	e5943014 	ldr	r3, [r4, #20]
  520a98:	e3530000 	cmp	r3, #0	; 0x0
  520a9c:	da00000a 	ble	520acc <_ZN11ASpriteData4SwapEv+0x320>
  520aa0:	e3a05000 	mov	r5, #0	; 0x0
  520aa4:	e1a06005 	mov	r6, r5
  520aa8:	e5940030 	ldr	r0, [r4, #48]
  520aac:	e2866001 	add	r6, r6, #1	; 0x1
  520ab0:	e0840000 	add	r0, r4, r0
  520ab4:	e0800005 	add	r0, r0, r5
  520ab8:	e285500c 	add	r5, r5, #12	; 0xc
  520abc:	eb000455 	bl	521c18 <_ZN11ASpriteData4Anim4SwapEv>
  520ac0:	e5943014 	ldr	r3, [r4, #20]
  520ac4:	e1530006 	cmp	r3, r6
  520ac8:	cafffff6 	bgt	520aa8 <_ZN11ASpriteData4SwapEv+0x2fc>
  520acc:	e5943018 	ldr	r3, [r4, #24]
  520ad0:	e3530000 	cmp	r3, #0	; 0x0
  520ad4:	daffff3b 	ble	5207c8 <_ZN11ASpriteData4SwapEv+0x1c>
  520ad8:	e3a05000 	mov	r5, #0	; 0x0
  520adc:	e1a06005 	mov	r6, r5
  520ae0:	e5940034 	ldr	r0, [r4, #52]
  520ae4:	e2866001 	add	r6, r6, #1	; 0x1
  520ae8:	e0840000 	add	r0, r4, r0
  520aec:	e0800005 	add	r0, r0, r5
  520af0:	e2855009 	add	r5, r5, #9	; 0x9
  520af4:	eb0003eb 	bl	521aa8 <_ZN11ASpriteData6AFrame4SwapEv>
  520af8:	e5943018 	ldr	r3, [r4, #24]
  520afc:	e1530006 	cmp	r3, r6
  520b00:	cafffff6 	bgt	520ae0 <_ZN11ASpriteData4SwapEv+0x334>
  520b04:	eaffff2f 	b	5207c8 <_ZN11ASpriteData4SwapEv+0x1c>
