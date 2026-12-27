/* _ZN8Teleport15PairUpTeleportsEv
 * Teleport::PairUpTeleports()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7874
 * Address: 0x004c7794  Size: 0x6f8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7874
 * Status: analysis listing
 */

004c7794 <_ZN8Teleport15PairUpTeleportsEv>:
  4c7794:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c7798:	e59fb6b8 	ldr	fp, [pc, #1720]	; 4c7e58 <_ZN8Teleport15PairUpTeleportsEv+0x6c4>
  4c779c:	e59f16b8 	ldr	r1, [pc, #1720]	; 4c7e5c <_ZN8Teleport15PairUpTeleportsEv+0x6c8>
  4c77a0:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4c77a4:	e08fb00b 	add	fp, pc, fp
  4c77a8:	e59f26b0 	ldr	r2, [pc, #1712]	; 4c7e60 <_ZN8Teleport15PairUpTeleportsEv+0x6cc>
  4c77ac:	e79b3001 	ldr	r3, [fp, r1]
  4c77b0:	e08f2002 	add	r2, pc, r2
  4c77b4:	e2822001 	add	r2, r2, #1	; 0x1
  4c77b8:	e58d1010 	str	r1, [sp, #16]
  4c77bc:	e58d2014 	str	r2, [sp, #20]
  4c77c0:	e59f169c 	ldr	r1, [pc, #1692]	; 4c7e64 <_ZN8Teleport15PairUpTeleportsEv+0x6d0>
  4c77c4:	e8930014 	ldm	r3, {r2, r4}
  4c77c8:	e08f1001 	add	r1, pc, r1
  4c77cc:	e2811001 	add	r1, r1, #1	; 0x1
  4c77d0:	e58d1024 	str	r1, [sp, #36]
  4c77d4:	e58d201c 	str	r2, [sp, #28]
  4c77d8:	e59d301c 	ldr	r3, [sp, #28]
  4c77dc:	e1540003 	cmp	r4, r3
  4c77e0:	0a000156 	beq	4c7d40 <_ZN8Teleport15PairUpTeleportsEv+0x5ac>
  4c77e4:	e1a01003 	mov	r1, r3
  4c77e8:	e4913004 	ldr	r3, [r1], #4
  4c77ec:	e58d101c 	str	r1, [sp, #28]
  4c77f0:	e5936030 	ldr	r6, [r3, #48]
  4c77f4:	e3560000 	cmp	r6, #0	; 0x0
  4c77f8:	0a00015b 	beq	4c7d6c <_ZN8Teleport15PairUpTeleportsEv+0x5d8>
  4c77fc:	e1a00006 	mov	r0, r6
  4c7800:	ebfaa357 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4c7804:	e0860000 	add	r0, r6, r0
  4c7808:	e1560000 	cmp	r6, r0
  4c780c:	0a000150 	beq	4c7d54 <_ZN8Teleport15PairUpTeleportsEv+0x5c0>
  4c7810:	e0664000 	rsb	r4, r6, r0
  4c7814:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  4c7818:	8a000173 	bhi	4c7dec <_ZN8Teleport15PairUpTeleportsEv+0x658>
  4c781c:	e284301d 	add	r3, r4, #29	; 0x1d
  4c7820:	e284000d 	add	r0, r4, #13	; 0xd
  4c7824:	e3540000 	cmp	r4, #0	; 0x0
  4c7828:	13530a01 	cmpne	r3, #4096	; 0x1000
  4c782c:	91a07004 	movls	r7, r4
  4c7830:	9a000008 	bls	4c7858 <_ZN8Teleport15PairUpTeleportsEv+0xc4>
  4c7834:	e1a03a03 	lsl	r3, r3, #20
  4c7838:	e2842a01 	add	r2, r4, #4096	; 0x1000
  4c783c:	e1a03a23 	lsr	r3, r3, #20
  4c7840:	e0633002 	rsb	r3, r3, r2
  4c7844:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  4c7848:	e1530002 	cmp	r3, r2
  4c784c:	31a07003 	movcc	r7, r3
  4c7850:	21a07002 	movcs	r7, r2
  4c7854:	e287000d 	add	r0, r7, #13	; 0xd
  4c7858:	ebfb12c2 	bl	38c368 <_Z11CustomAllocj>
  4c785c:	e3540001 	cmp	r4, #1	; 0x1
  4c7860:	e3a03000 	mov	r3, #0	; 0x0
  4c7864:	e5807004 	str	r7, [r0, #4]
  4c7868:	e280200c 	add	r2, r0, #12	; 0xc
  4c786c:	e1a05000 	mov	r5, r0
  4c7870:	e58d2008 	str	r2, [sp, #8]
  4c7874:	e5803008 	str	r3, [r0, #8]
  4c7878:	0a000132 	beq	4c7d48 <_ZN8Teleport15PairUpTeleportsEv+0x5b4>
  4c787c:	e1a01006 	mov	r1, r6
  4c7880:	e59d0008 	ldr	r0, [sp, #8]
  4c7884:	e1a02004 	mov	r2, r4
  4c7888:	ebfaa5c9 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4c788c:	e59d3010 	ldr	r3, [sp, #16]
  4c7890:	e5854000 	str	r4, [r5]
  4c7894:	e79b2003 	ldr	r2, [fp, r3]
  4c7898:	e3a03000 	mov	r3, #0	; 0x0
  4c789c:	e5853008 	str	r3, [r5, #8]
  4c78a0:	e59d1008 	ldr	r1, [sp, #8]
  4c78a4:	e7c13004 	strb	r3, [r1, r4]
  4c78a8:	e5924004 	ldr	r4, [r2, #4]
  4c78ac:	e59d2008 	ldr	r2, [sp, #8]
  4c78b0:	e512700c 	ldr	r7, [r2, #-12]
  4c78b4:	e242300c 	sub	r3, r2, #12	; 0xc
  4c78b8:	e58d3020 	str	r3, [sp, #32]
  4c78bc:	e3570004 	cmp	r7, #4	; 0x4
  4c78c0:	9a000105 	bls	4c7cdc <_ZN8Teleport15PairUpTeleportsEv+0x548>
  4c78c4:	e3a01000 	mov	r1, #0	; 0x0
  4c78c8:	e2477005 	sub	r7, r7, #5	; 0x5
  4c78cc:	e1a06002 	mov	r6, r2
  4c78d0:	e58d1018 	str	r1, [sp, #24]
  4c78d4:	e1a08001 	mov	r8, r1
  4c78d8:	ea000002 	b	4c78e8 <_ZN8Teleport15PairUpTeleportsEv+0x154>
  4c78dc:	e1550007 	cmp	r5, r7
  4c78e0:	8a0000fd 	bhi	4c7cdc <_ZN8Teleport15PairUpTeleportsEv+0x548>
  4c78e4:	e1a08005 	mov	r8, r5
  4c78e8:	e0d630d1 	ldrsb	r3, [r6], #1
  4c78ec:	e2885001 	add	r5, r8, #1	; 0x1
  4c78f0:	e3530045 	cmp	r3, #69	; 0x45
  4c78f4:	1afffff8 	bne	4c78dc <_ZN8Teleport15PairUpTeleportsEv+0x148>
  4c78f8:	e1a00006 	mov	r0, r6
  4c78fc:	e59d1024 	ldr	r1, [sp, #36]
  4c7900:	e3a02004 	mov	r2, #4	; 0x4
  4c7904:	ebfaa502 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c7908:	e3500000 	cmp	r0, #0	; 0x0
  4c790c:	1afffff2 	bne	4c78dc <_ZN8Teleport15PairUpTeleportsEv+0x148>
  4c7910:	e58d8018 	str	r8, [sp, #24]
  4c7914:	e59d1010 	ldr	r1, [sp, #16]
  4c7918:	e59f2548 	ldr	r2, [pc, #1352]	; 4c7e68 <_ZN8Teleport15PairUpTeleportsEv+0x6d4>
  4c791c:	e79b3001 	ldr	r3, [fp, r1]
  4c7920:	e58d200c 	str	r2, [sp, #12]
  4c7924:	e593a000 	ldr	sl, [r3]
  4c7928:	e15a0004 	cmp	sl, r4
  4c792c:	0a0000bf 	beq	4c7c30 <_ZN8Teleport15PairUpTeleportsEv+0x49c>
  4c7930:	e49a3004 	ldr	r3, [sl], #4
  4c7934:	e5936030 	ldr	r6, [r3, #48]
  4c7938:	e3560000 	cmp	r6, #0	; 0x0
  4c793c:	0a0000dc 	beq	4c7cb4 <_ZN8Teleport15PairUpTeleportsEv+0x520>
  4c7940:	e1a00006 	mov	r0, r6
  4c7944:	ebfaa306 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  4c7948:	e0860000 	add	r0, r6, r0
  4c794c:	e1560000 	cmp	r6, r0
  4c7950:	0a0000d3 	beq	4c7ca4 <_ZN8Teleport15PairUpTeleportsEv+0x510>
  4c7954:	e0664000 	rsb	r4, r6, r0
  4c7958:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  4c795c:	8a000116 	bhi	4c7dbc <_ZN8Teleport15PairUpTeleportsEv+0x628>
  4c7960:	e284801d 	add	r8, r4, #29	; 0x1d
  4c7964:	e284000d 	add	r0, r4, #13	; 0xd
  4c7968:	e3540000 	cmp	r4, #0	; 0x0
  4c796c:	13580a01 	cmpne	r8, #4096	; 0x1000
  4c7970:	91a08004 	movls	r8, r4
  4c7974:	9a000007 	bls	4c7998 <_ZN8Teleport15PairUpTeleportsEv+0x204>
  4c7978:	e1a08a08 	lsl	r8, r8, #20
  4c797c:	e2843a01 	add	r3, r4, #4096	; 0x1000
  4c7980:	e3e0110f 	mvn	r1, #-1073741821	; 0xc0000003
  4c7984:	e1a08a28 	lsr	r8, r8, #20
  4c7988:	e0688003 	rsb	r8, r8, r3
  4c798c:	e1580001 	cmp	r8, r1
  4c7990:	21a08001 	movcs	r8, r1
  4c7994:	e288000d 	add	r0, r8, #13	; 0xd
  4c7998:	ebfb1272 	bl	38c368 <_Z11CustomAllocj>
  4c799c:	e3540001 	cmp	r4, #1	; 0x1
  4c79a0:	e3a02000 	mov	r2, #0	; 0x0
  4c79a4:	e1a05000 	mov	r5, r0
  4c79a8:	e280700c 	add	r7, r0, #12	; 0xc
  4c79ac:	e5808004 	str	r8, [r0, #4]
  4c79b0:	e5802008 	str	r2, [r0, #8]
  4c79b4:	0a0000b7 	beq	4c7c98 <_ZN8Teleport15PairUpTeleportsEv+0x504>
  4c79b8:	e1a01006 	mov	r1, r6
  4c79bc:	e1a00007 	mov	r0, r7
  4c79c0:	e1a02004 	mov	r2, r4
  4c79c4:	ebfaa57a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4c79c8:	e3a03000 	mov	r3, #0	; 0x0
  4c79cc:	e5854000 	str	r4, [r5]
  4c79d0:	e5853008 	str	r3, [r5, #8]
  4c79d4:	e7c73004 	strb	r3, [r7, r4]
  4c79d8:	e517900c 	ldr	r9, [r7, #-12]
  4c79dc:	e247100c 	sub	r1, r7, #12	; 0xc
  4c79e0:	e58d1004 	str	r1, [sp, #4]
  4c79e4:	e3590003 	cmp	r9, #3	; 0x3
  4c79e8:	82498004 	subhi	r8, r9, #4	; 0x4
  4c79ec:	81a05007 	movhi	r5, r7
  4c79f0:	83a06000 	movhi	r6, #0	; 0x0
  4c79f4:	8a000003 	bhi	4c7a08 <_ZN8Teleport15PairUpTeleportsEv+0x274>
  4c79f8:	ea0000a3 	b	4c7c8c <_ZN8Teleport15PairUpTeleportsEv+0x4f8>
  4c79fc:	e1580004 	cmp	r8, r4
  4c7a00:	3a00009e 	bcc	4c7c80 <_ZN8Teleport15PairUpTeleportsEv+0x4ec>
  4c7a04:	e1a06004 	mov	r6, r4
  4c7a08:	e0d530d1 	ldrsb	r3, [r5], #1
  4c7a0c:	e2864001 	add	r4, r6, #1	; 0x1
  4c7a10:	e3530045 	cmp	r3, #69	; 0x45
  4c7a14:	1afffff8 	bne	4c79fc <_ZN8Teleport15PairUpTeleportsEv+0x268>
  4c7a18:	e1a00005 	mov	r0, r5
  4c7a1c:	e59d1014 	ldr	r1, [sp, #20]
  4c7a20:	e3a02003 	mov	r2, #3	; 0x3
  4c7a24:	ebfaa4ba 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c7a28:	e3500000 	cmp	r0, #0	; 0x0
  4c7a2c:	1afffff2 	bne	4c79fc <_ZN8Teleport15PairUpTeleportsEv+0x268>
  4c7a30:	e59d3018 	ldr	r3, [sp, #24]
  4c7a34:	e3730001 	cmn	r3, #1	; 0x1
  4c7a38:	13760001 	cmnne	r6, #1	; 0x1
  4c7a3c:	0a00008f 	beq	4c7c80 <_ZN8Teleport15PairUpTeleportsEv+0x4ec>
  4c7a40:	e59d2020 	ldr	r2, [sp, #32]
  4c7a44:	e1a01003 	mov	r1, r3
  4c7a48:	e59d3008 	ldr	r3, [sp, #8]
  4c7a4c:	e5924000 	ldr	r4, [r2]
  4c7a50:	e59d2008 	ldr	r2, [sp, #8]
  4c7a54:	e1510004 	cmp	r1, r4
  4c7a58:	90833001 	addls	r3, r3, r1
  4c7a5c:	80833004 	addhi	r3, r3, r4
  4c7a60:	e1520003 	cmp	r2, r3
  4c7a64:	e1a04003 	mov	r4, r3
  4c7a68:	0a00009e 	beq	4c7ce8 <_ZN8Teleport15PairUpTeleportsEv+0x554>
  4c7a6c:	e3520000 	cmp	r2, #0	; 0x0
  4c7a70:	0a0000a8 	beq	4c7d18 <_ZN8Teleport15PairUpTeleportsEv+0x584>
  4c7a74:	e0624003 	rsb	r4, r2, r3
  4c7a78:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  4c7a7c:	8a0000dd 	bhi	4c7df8 <_ZN8Teleport15PairUpTeleportsEv+0x664>
  4c7a80:	e284301d 	add	r3, r4, #29	; 0x1d
  4c7a84:	e284000d 	add	r0, r4, #13	; 0xd
  4c7a88:	e3540000 	cmp	r4, #0	; 0x0
  4c7a8c:	13530a01 	cmpne	r3, #4096	; 0x1000
  4c7a90:	91a09004 	movls	r9, r4
  4c7a94:	9a000007 	bls	4c7ab8 <_ZN8Teleport15PairUpTeleportsEv+0x324>
  4c7a98:	e1a03a03 	lsl	r3, r3, #20
  4c7a9c:	e2849a01 	add	r9, r4, #4096	; 0x1000
  4c7aa0:	e3e0110f 	mvn	r1, #-1073741821	; 0xc0000003
  4c7aa4:	e1a03a23 	lsr	r3, r3, #20
  4c7aa8:	e0639009 	rsb	r9, r3, r9
  4c7aac:	e1590001 	cmp	r9, r1
  4c7ab0:	21a09001 	movcs	r9, r1
  4c7ab4:	e289000d 	add	r0, r9, #13	; 0xd
  4c7ab8:	ebfb122a 	bl	38c368 <_Z11CustomAllocj>
  4c7abc:	e3540001 	cmp	r4, #1	; 0x1
  4c7ac0:	e3a02000 	mov	r2, #0	; 0x0
  4c7ac4:	e1a08000 	mov	r8, r0
  4c7ac8:	e280500c 	add	r5, r0, #12	; 0xc
  4c7acc:	e5809004 	str	r9, [r0, #4]
  4c7ad0:	e5802008 	str	r2, [r0, #8]
  4c7ad4:	0a00007c 	beq	4c7ccc <_ZN8Teleport15PairUpTeleportsEv+0x538>
  4c7ad8:	e1a00005 	mov	r0, r5
  4c7adc:	e59d1008 	ldr	r1, [sp, #8]
  4c7ae0:	e1a02004 	mov	r2, r4
  4c7ae4:	ebfaa532 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4c7ae8:	e5884000 	str	r4, [r8]
  4c7aec:	e3a02000 	mov	r2, #0	; 0x0
  4c7af0:	e5882008 	str	r2, [r8, #8]
  4c7af4:	e7c52004 	strb	r2, [r5, r4]
  4c7af8:	e59d3004 	ldr	r3, [sp, #4]
  4c7afc:	e5939000 	ldr	r9, [r3]
  4c7b00:	e1590006 	cmp	r9, r6
  4c7b04:	90876009 	addls	r6, r7, r9
  4c7b08:	80876006 	addhi	r6, r7, r6
  4c7b0c:	e1570006 	cmp	r7, r6
  4c7b10:	0a00007c 	beq	4c7d08 <_ZN8Teleport15PairUpTeleportsEv+0x574>
  4c7b14:	e3570000 	cmp	r7, #0	; 0x0
  4c7b18:	0a000083 	beq	4c7d2c <_ZN8Teleport15PairUpTeleportsEv+0x598>
  4c7b1c:	e0676006 	rsb	r6, r7, r6
  4c7b20:	e3760113 	cmn	r6, #-1073741820	; 0xc0000004
  4c7b24:	8a0000b6 	bhi	4c7e04 <_ZN8Teleport15PairUpTeleportsEv+0x670>
  4c7b28:	e286301d 	add	r3, r6, #29	; 0x1d
  4c7b2c:	e286000d 	add	r0, r6, #13	; 0xd
  4c7b30:	e3560000 	cmp	r6, #0	; 0x0
  4c7b34:	13530a01 	cmpne	r3, #4096	; 0x1000
  4c7b38:	91a09006 	movls	r9, r6
  4c7b3c:	9a000007 	bls	4c7b60 <_ZN8Teleport15PairUpTeleportsEv+0x3cc>
  4c7b40:	e1a03a03 	lsl	r3, r3, #20
  4c7b44:	e2869a01 	add	r9, r6, #4096	; 0x1000
  4c7b48:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  4c7b4c:	e1a03a23 	lsr	r3, r3, #20
  4c7b50:	e0639009 	rsb	r9, r3, r9
  4c7b54:	e1590002 	cmp	r9, r2
  4c7b58:	21a09002 	movcs	r9, r2
  4c7b5c:	e289000d 	add	r0, r9, #13	; 0xd
  4c7b60:	ebfb1200 	bl	38c368 <_Z11CustomAllocj>
  4c7b64:	e3560001 	cmp	r6, #1	; 0x1
  4c7b68:	e3a03000 	mov	r3, #0	; 0x0
  4c7b6c:	e1a08000 	mov	r8, r0
  4c7b70:	e280400c 	add	r4, r0, #12	; 0xc
  4c7b74:	e5809004 	str	r9, [r0, #4]
  4c7b78:	e5803008 	str	r3, [r0, #8]
  4c7b7c:	0a00004f 	beq	4c7cc0 <_ZN8Teleport15PairUpTeleportsEv+0x52c>
  4c7b80:	e1a01007 	mov	r1, r7
  4c7b84:	e1a00004 	mov	r0, r4
  4c7b88:	e1a02006 	mov	r2, r6
  4c7b8c:	ebfaa508 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4c7b90:	e3a01000 	mov	r1, #0	; 0x0
  4c7b94:	e5886000 	str	r6, [r8]
  4c7b98:	e5881008 	str	r1, [r8, #8]
  4c7b9c:	e7c41006 	strb	r1, [r4, r6]
  4c7ba0:	e515600c 	ldr	r6, [r5, #-12]
  4c7ba4:	e1a00005 	mov	r0, r5
  4c7ba8:	e514700c 	ldr	r7, [r4, #-12]
  4c7bac:	e1a01004 	mov	r1, r4
  4c7bb0:	e245500c 	sub	r5, r5, #12	; 0xc
  4c7bb4:	e244400c 	sub	r4, r4, #12	; 0xc
  4c7bb8:	e1570006 	cmp	r7, r6
  4c7bbc:	31a02007 	movcc	r2, r7
  4c7bc0:	21a02006 	movcs	r2, r6
  4c7bc4:	ebfaa452 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c7bc8:	e3500000 	cmp	r0, #0	; 0x0
  4c7bcc:	1a000009 	bne	4c7bf8 <_ZN8Teleport15PairUpTeleportsEv+0x464>
  4c7bd0:	e1560007 	cmp	r6, r7
  4c7bd4:	1a000007 	bne	4c7bf8 <_ZN8Teleport15PairUpTeleportsEv+0x464>
  4c7bd8:	e59d201c 	ldr	r2, [sp, #28]
  4c7bdc:	e5123004 	ldr	r3, [r2, #-4]
  4c7be0:	e51a2004 	ldr	r2, [sl, #-4]
  4c7be4:	e58320a4 	str	r2, [r3, #164]
  4c7be8:	e59d101c 	ldr	r1, [sp, #28]
  4c7bec:	e51a3004 	ldr	r3, [sl, #-4]
  4c7bf0:	e5112004 	ldr	r2, [r1, #-4]
  4c7bf4:	e58320a4 	str	r2, [r3, #164]
  4c7bf8:	e59d200c 	ldr	r2, [sp, #12]
  4c7bfc:	e79b6002 	ldr	r6, [fp, r2]
  4c7c00:	e1540006 	cmp	r4, r6
  4c7c04:	1a00008a 	bne	4c7e34 <_ZN8Teleport15PairUpTeleportsEv+0x6a0>
  4c7c08:	e1550006 	cmp	r5, r6
  4c7c0c:	1a00007f 	bne	4c7e10 <_ZN8Teleport15PairUpTeleportsEv+0x67c>
  4c7c10:	e59d3004 	ldr	r3, [sp, #4]
  4c7c14:	e1560003 	cmp	r6, r3
  4c7c18:	1a00006a 	bne	4c7dc8 <_ZN8Teleport15PairUpTeleportsEv+0x634>
  4c7c1c:	e59d1010 	ldr	r1, [sp, #16]
  4c7c20:	e79b3001 	ldr	r3, [fp, r1]
  4c7c24:	e5934004 	ldr	r4, [r3, #4]
  4c7c28:	e15a0004 	cmp	sl, r4
  4c7c2c:	1affff3f 	bne	4c7930 <_ZN8Teleport15PairUpTeleportsEv+0x19c>
  4c7c30:	e59f3230 	ldr	r3, [pc, #560]	; 4c7e68 <_ZN8Teleport15PairUpTeleportsEv+0x6d4>
  4c7c34:	e59d2020 	ldr	r2, [sp, #32]
  4c7c38:	e79b3003 	ldr	r3, [fp, r3]
  4c7c3c:	e1520003 	cmp	r2, r3
  4c7c40:	0afffee4 	beq	4c77d8 <_ZN8Teleport15PairUpTeleportsEv+0x44>
  4c7c44:	e3e01000 	mvn	r1, #0	; 0x0
  4c7c48:	e2820008 	add	r0, r2, #8	; 0x8
  4c7c4c:	eb1ef0a3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c7c50:	e3500000 	cmp	r0, #0	; 0x0
  4c7c54:	c59d1010 	ldrgt	r1, [sp, #16]
  4c7c58:	c79b3001 	ldrgt	r3, [fp, r1]
  4c7c5c:	c5934004 	ldrgt	r4, [r3, #4]
  4c7c60:	cafffedc 	bgt	4c77d8 <_ZN8Teleport15PairUpTeleportsEv+0x44>
  4c7c64:	e59d0020 	ldr	r0, [sp, #32]
  4c7c68:	e3a01000 	mov	r1, #0	; 0x0
  4c7c6c:	ebfb11c3 	bl	38c380 <_Z10CustomFreePvi>
  4c7c70:	e59d2010 	ldr	r2, [sp, #16]
  4c7c74:	e79b3002 	ldr	r3, [fp, r2]
  4c7c78:	e5934004 	ldr	r4, [r3, #4]
  4c7c7c:	eafffed5 	b	4c77d8 <_ZN8Teleport15PairUpTeleportsEv+0x44>
  4c7c80:	e59d100c 	ldr	r1, [sp, #12]
  4c7c84:	e79b6001 	ldr	r6, [fp, r1]
  4c7c88:	eaffffe0 	b	4c7c10 <_ZN8Teleport15PairUpTeleportsEv+0x47c>
  4c7c8c:	e59d200c 	ldr	r2, [sp, #12]
  4c7c90:	e79b6002 	ldr	r6, [fp, r2]
  4c7c94:	eaffffdd 	b	4c7c10 <_ZN8Teleport15PairUpTeleportsEv+0x47c>
  4c7c98:	e5d63000 	ldrb	r3, [r6]
  4c7c9c:	e5c0300c 	strb	r3, [r0, #12]
  4c7ca0:	eaffff48 	b	4c79c8 <_ZN8Teleport15PairUpTeleportsEv+0x234>
  4c7ca4:	e59d300c 	ldr	r3, [sp, #12]
  4c7ca8:	e79b7003 	ldr	r7, [fp, r3]
  4c7cac:	e287700c 	add	r7, r7, #12	; 0xc
  4c7cb0:	eaffff48 	b	4c79d8 <_ZN8Teleport15PairUpTeleportsEv+0x244>
  4c7cb4:	e59f01b0 	ldr	r0, [pc, #432]	; 4c7e6c <_ZN8Teleport15PairUpTeleportsEv+0x6d8>
  4c7cb8:	e08f0000 	add	r0, pc, r0
  4c7cbc:	eb1dc6b4 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  4c7cc0:	e5d73000 	ldrb	r3, [r7]
  4c7cc4:	e5c0300c 	strb	r3, [r0, #12]
  4c7cc8:	eaffffb0 	b	4c7b90 <_ZN8Teleport15PairUpTeleportsEv+0x3fc>
  4c7ccc:	e59d1008 	ldr	r1, [sp, #8]
  4c7cd0:	e5d13000 	ldrb	r3, [r1]
  4c7cd4:	e5c0300c 	strb	r3, [r0, #12]
  4c7cd8:	eaffff82 	b	4c7ae8 <_ZN8Teleport15PairUpTeleportsEv+0x354>
  4c7cdc:	e3e02000 	mvn	r2, #0	; 0x0
  4c7ce0:	e58d2018 	str	r2, [sp, #24]
  4c7ce4:	eaffff0a 	b	4c7914 <_ZN8Teleport15PairUpTeleportsEv+0x180>
  4c7ce8:	e59d300c 	ldr	r3, [sp, #12]
  4c7cec:	e1590006 	cmp	r9, r6
  4c7cf0:	90876009 	addls	r6, r7, r9
  4c7cf4:	80876006 	addhi	r6, r7, r6
  4c7cf8:	e1570006 	cmp	r7, r6
  4c7cfc:	e79b5003 	ldr	r5, [fp, r3]
  4c7d00:	e285500c 	add	r5, r5, #12	; 0xc
  4c7d04:	1affff82 	bne	4c7b14 <_ZN8Teleport15PairUpTeleportsEv+0x380>
  4c7d08:	e59d100c 	ldr	r1, [sp, #12]
  4c7d0c:	e79b4001 	ldr	r4, [fp, r1]
  4c7d10:	e284400c 	add	r4, r4, #12	; 0xc
  4c7d14:	eaffffa1 	b	4c7ba0 <_ZN8Teleport15PairUpTeleportsEv+0x40c>
  4c7d18:	e3540000 	cmp	r4, #0	; 0x0
  4c7d1c:	0a000015 	beq	4c7d78 <_ZN8Teleport15PairUpTeleportsEv+0x5e4>
  4c7d20:	e59f0148 	ldr	r0, [pc, #328]	; 4c7e70 <_ZN8Teleport15PairUpTeleportsEv+0x6dc>
  4c7d24:	e08f0000 	add	r0, pc, r0
  4c7d28:	eb1dc699 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  4c7d2c:	e3560000 	cmp	r6, #0	; 0x0
  4c7d30:	0a000019 	beq	4c7d9c <_ZN8Teleport15PairUpTeleportsEv+0x608>
  4c7d34:	e59f0138 	ldr	r0, [pc, #312]	; 4c7e74 <_ZN8Teleport15PairUpTeleportsEv+0x6e0>
  4c7d38:	e08f0000 	add	r0, pc, r0
  4c7d3c:	eb1dc694 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  4c7d40:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4c7d44:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c7d48:	e5d63000 	ldrb	r3, [r6]
  4c7d4c:	e5c0300c 	strb	r3, [r0, #12]
  4c7d50:	eafffecd 	b	4c788c <_ZN8Teleport15PairUpTeleportsEv+0xf8>
  4c7d54:	e59f310c 	ldr	r3, [pc, #268]	; 4c7e68 <_ZN8Teleport15PairUpTeleportsEv+0x6d4>
  4c7d58:	e79b3003 	ldr	r3, [fp, r3]
  4c7d5c:	e283300c 	add	r3, r3, #12	; 0xc
  4c7d60:	e58d3008 	str	r3, [sp, #8]
  4c7d64:	e1a02003 	mov	r2, r3
  4c7d68:	eafffed0 	b	4c78b0 <_ZN8Teleport15PairUpTeleportsEv+0x11c>
  4c7d6c:	e59f0104 	ldr	r0, [pc, #260]	; 4c7e78 <_ZN8Teleport15PairUpTeleportsEv+0x6e4>
  4c7d70:	e08f0000 	add	r0, pc, r0
  4c7d74:	eb1dc686 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  4c7d78:	e3a0000d 	mov	r0, #13	; 0xd
  4c7d7c:	ebfb1179 	bl	38c368 <_Z11CustomAllocj>
  4c7d80:	e59d4008 	ldr	r4, [sp, #8]
  4c7d84:	e5804004 	str	r4, [r0, #4]
  4c7d88:	e1a08000 	mov	r8, r0
  4c7d8c:	e59d3008 	ldr	r3, [sp, #8]
  4c7d90:	e280500c 	add	r5, r0, #12	; 0xc
  4c7d94:	e5803008 	str	r3, [r0, #8]
  4c7d98:	eaffff4e 	b	4c7ad8 <_ZN8Teleport15PairUpTeleportsEv+0x344>
  4c7d9c:	e3a0000d 	mov	r0, #13	; 0xd
  4c7da0:	e1a06007 	mov	r6, r7
  4c7da4:	ebfb116f 	bl	38c368 <_Z11CustomAllocj>
  4c7da8:	e1a08000 	mov	r8, r0
  4c7dac:	e280400c 	add	r4, r0, #12	; 0xc
  4c7db0:	e5807004 	str	r7, [r0, #4]
  4c7db4:	e5807008 	str	r7, [r0, #8]
  4c7db8:	eaffff70 	b	4c7b80 <_ZN8Teleport15PairUpTeleportsEv+0x3ec>
  4c7dbc:	e59f00b8 	ldr	r0, [pc, #184]	; 4c7e7c <_ZN8Teleport15PairUpTeleportsEv+0x6e8>
  4c7dc0:	e08f0000 	add	r0, pc, r0
  4c7dc4:	eb1dc5d9 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4c7dc8:	e2830008 	add	r0, r3, #8	; 0x8
  4c7dcc:	e3e01000 	mvn	r1, #0	; 0x0
  4c7dd0:	eb1ef042 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c7dd4:	e3500000 	cmp	r0, #0	; 0x0
  4c7dd8:	caffff8f 	bgt	4c7c1c <_ZN8Teleport15PairUpTeleportsEv+0x488>
  4c7ddc:	e59d0004 	ldr	r0, [sp, #4]
  4c7de0:	e3a01000 	mov	r1, #0	; 0x0
  4c7de4:	ebfb1165 	bl	38c380 <_Z10CustomFreePvi>
  4c7de8:	eaffff8b 	b	4c7c1c <_ZN8Teleport15PairUpTeleportsEv+0x488>
  4c7dec:	e59f008c 	ldr	r0, [pc, #140]	; 4c7e80 <_ZN8Teleport15PairUpTeleportsEv+0x6ec>
  4c7df0:	e08f0000 	add	r0, pc, r0
  4c7df4:	eb1dc5cd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4c7df8:	e59f0084 	ldr	r0, [pc, #132]	; 4c7e84 <_ZN8Teleport15PairUpTeleportsEv+0x6f0>
  4c7dfc:	e08f0000 	add	r0, pc, r0
  4c7e00:	eb1dc5ca 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4c7e04:	e59f007c 	ldr	r0, [pc, #124]	; 4c7e88 <_ZN8Teleport15PairUpTeleportsEv+0x6f4>
  4c7e08:	e08f0000 	add	r0, pc, r0
  4c7e0c:	eb1dc5c7 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4c7e10:	e2850008 	add	r0, r5, #8	; 0x8
  4c7e14:	e3e01000 	mvn	r1, #0	; 0x0
  4c7e18:	eb1ef030 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c7e1c:	e3500000 	cmp	r0, #0	; 0x0
  4c7e20:	caffff7a 	bgt	4c7c10 <_ZN8Teleport15PairUpTeleportsEv+0x47c>
  4c7e24:	e1a00005 	mov	r0, r5
  4c7e28:	e3a01000 	mov	r1, #0	; 0x0
  4c7e2c:	ebfb1153 	bl	38c380 <_Z10CustomFreePvi>
  4c7e30:	eaffff76 	b	4c7c10 <_ZN8Teleport15PairUpTeleportsEv+0x47c>
  4c7e34:	e2840008 	add	r0, r4, #8	; 0x8
  4c7e38:	e3e01000 	mvn	r1, #0	; 0x0
  4c7e3c:	eb1ef027 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c7e40:	e3500000 	cmp	r0, #0	; 0x0
  4c7e44:	caffff6f 	bgt	4c7c08 <_ZN8Teleport15PairUpTeleportsEv+0x474>
  4c7e48:	e1a00004 	mov	r0, r4
  4c7e4c:	e3a01000 	mov	r1, #0	; 0x0
  4c7e50:	ebfb114a 	bl	38c380 <_Z10CustomFreePvi>
  4c7e54:	eaffff6b 	b	4c7c08 <_ZN8Teleport15PairUpTeleportsEv+0x474>
  4c7e58:	009bdd00 	.word	0x009bdd00
  4c7e5c:	00003d74 	.word	0x00003d74
  4c7e60:	00873abc 	.word	0x00873abc
  4c7e64:	00873a9c 	.word	0x00873a9c
  4c7e68:	000041b8 	.word	0x000041b8
  4c7e6c:	00866648 	.word	0x00866648
  4c7e70:	008665dc 	.word	0x008665dc
  4c7e74:	008665c8 	.word	0x008665c8
  4c7e78:	00866590 	.word	0x00866590
  4c7e7c:	0086651c 	.word	0x0086651c
  4c7e80:	008664ec 	.word	0x008664ec
  4c7e84:	008664e0 	.word	0x008664e0
  4c7e88:	008664d4 	.word	0x008664d4
