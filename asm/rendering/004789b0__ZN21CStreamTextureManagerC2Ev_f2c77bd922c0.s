/* _ZN21CStreamTextureManagerC2Ev
 * CStreamTextureManager::CStreamTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21751
 * Address: 0x004789b0  Size: 0x3bc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 21751
 * Status: analysis listing
 */

004789b0 <_ZN21CStreamTextureManagerC2Ev>:
  4789b0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4789b4:	e1a04000 	mov	r4, r0
  4789b8:	e24dd054 	sub	sp, sp, #84	; 0x54
  4789bc:	e3a05000 	mov	r5, #0	; 0x0
  4789c0:	e3a01001 	mov	r1, #1	; 0x1
  4789c4:	e280000c 	add	r0, r0, #12	; 0xc
  4789c8:	e5c45000 	strb	r5, [r4]
  4789cc:	e5c45008 	strb	r5, [r4, #8]
  4789d0:	eb1209f6 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  4789d4:	e2842044 	add	r2, r4, #68	; 0x44
  4789d8:	e284304c 	add	r3, r4, #76	; 0x4c
  4789dc:	e5842048 	str	r2, [r4, #72]
  4789e0:	e5842044 	str	r2, [r4, #68]
  4789e4:	e284003c 	add	r0, r4, #60	; 0x3c
  4789e8:	e5843050 	str	r3, [r4, #80]
  4789ec:	e3a01001 	mov	r1, #1	; 0x1
  4789f0:	e5840040 	str	r0, [r4, #64]
  4789f4:	e584003c 	str	r0, [r4, #60]
  4789f8:	e2840054 	add	r0, r4, #84	; 0x54
  4789fc:	e584304c 	str	r3, [r4, #76]
  478a00:	eb1209ea 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  478a04:	e3a01001 	mov	r1, #1	; 0x1
  478a08:	e2843084 	add	r3, r4, #132	; 0x84
  478a0c:	e2840094 	add	r0, r4, #148	; 0x94
  478a10:	e5843088 	str	r3, [r4, #136]
  478a14:	e5843084 	str	r3, [r4, #132]
  478a18:	e284308c 	add	r3, r4, #140	; 0x8c
  478a1c:	e5843090 	str	r3, [r4, #144]
  478a20:	e584308c 	str	r3, [r4, #140]
  478a24:	eb1209e1 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  478a28:	e58450cc 	str	r5, [r4, #204]
  478a2c:	e58450c4 	str	r5, [r4, #196]
  478a30:	e3010f01 	movw	r0, #7937	; 0x1f01
  478a34:	e58450c8 	str	r5, [r4, #200]
  478a38:	ebfbdfe0 	bl	3709c0 <_ZN3glf11GlobalsBaseD1Ev-0xb88>
  478a3c:	e59f72e4 	ldr	r7, [pc, #740]	; 478d28 <_ZN21CStreamTextureManagerC2Ev+0x378>
  478a40:	e08f7007 	add	r7, pc, r7
  478a44:	e1a0a000 	mov	sl, r0
  478a48:	eb03394b 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  478a4c:	e59f12d8 	ldr	r1, [pc, #728]	; 478d2c <_ZN21CStreamTextureManagerC2Ev+0x37c>
  478a50:	e08f1001 	add	r1, pc, r1
  478a54:	e1a06000 	mov	r6, r0
  478a58:	ebfbe227 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  478a5c:	e1500005 	cmp	r0, r5
  478a60:	159f32c8 	ldrne	r3, [pc, #712]	; 478d30 <_ZN21CStreamTextureManagerC2Ev+0x380>
  478a64:	13a02001 	movne	r2, #1	; 0x1
  478a68:	17973003 	ldrne	r3, [r7, r3]
  478a6c:	15c32000 	strbne	r2, [r3]
  478a70:	e59fe2bc 	ldr	lr, [pc, #700]	; 478d34 <_ZN21CStreamTextureManagerC2Ev+0x384>
  478a74:	e3a03003 	mov	r3, #3	; 0x3
  478a78:	e58430d0 	str	r3, [r4, #208]
  478a7c:	e28dc02c 	add	ip, sp, #44	; 0x2c
  478a80:	e08fe00e 	add	lr, pc, lr
  478a84:	e59f52ac 	ldr	r5, [pc, #684]	; 478d38 <_ZN21CStreamTextureManagerC2Ev+0x388>
  478a88:	e28d8040 	add	r8, sp, #64	; 0x40
  478a8c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  478a90:	e08f5005 	add	r5, pc, r5
  478a94:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  478a98:	e59ee000 	ldr	lr, [lr]
  478a9c:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  478aa0:	e58ce000 	str	lr, [ip]
  478aa4:	e888000f 	stm	r8, {r0, r1, r2, r3}
  478aa8:	e1a00006 	mov	r0, r6
  478aac:	e59d1040 	ldr	r1, [sp, #64]
  478ab0:	ebfbe0d6 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478ab4:	e3500000 	cmp	r0, #0	; 0x0
  478ab8:	0a000074 	beq	478c90 <_ZN21CStreamTextureManagerC2Ev+0x2e0>
  478abc:	e1a00006 	mov	r0, r6
  478ac0:	e59d1044 	ldr	r1, [sp, #68]
  478ac4:	ebfbe0d1 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478ac8:	e3500000 	cmp	r0, #0	; 0x0
  478acc:	0a00006f 	beq	478c90 <_ZN21CStreamTextureManagerC2Ev+0x2e0>
  478ad0:	e1a00006 	mov	r0, r6
  478ad4:	e59d1048 	ldr	r1, [sp, #72]
  478ad8:	ebfbe0cc 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478adc:	e3500000 	cmp	r0, #0	; 0x0
  478ae0:	0a00006a 	beq	478c90 <_ZN21CStreamTextureManagerC2Ev+0x2e0>
  478ae4:	e1a00006 	mov	r0, r6
  478ae8:	e59d104c 	ldr	r1, [sp, #76]
  478aec:	ebfbe0c7 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478af0:	e3500000 	cmp	r0, #0	; 0x0
  478af4:	0a000065 	beq	478c90 <_ZN21CStreamTextureManagerC2Ev+0x2e0>
  478af8:	e59f123c 	ldr	r1, [pc, #572]	; 478d3c <_ZN21CStreamTextureManagerC2Ev+0x38c>
  478afc:	e1a00006 	mov	r0, r6
  478b00:	e08f1001 	add	r1, pc, r1
  478b04:	ebfbe0c1 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478b08:	e3500000 	cmp	r0, #0	; 0x0
  478b0c:	0a00007b 	beq	478d00 <_ZN21CStreamTextureManagerC2Ev+0x350>
  478b10:	e59fc228 	ldr	ip, [pc, #552]	; 478d40 <_ZN21CStreamTextureManagerC2Ev+0x390>
  478b14:	e1a0e00d 	mov	lr, sp
  478b18:	e28d8028 	add	r8, sp, #40	; 0x28
  478b1c:	e24d5004 	sub	r5, sp, #4	; 0x4
  478b20:	e08fc00c 	add	ip, pc, ip
  478b24:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  478b28:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  478b2c:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  478b30:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  478b34:	e89c0007 	ldm	ip, {r0, r1, r2}
  478b38:	e88e0007 	stm	lr, {r0, r1, r2}
  478b3c:	e5b51004 	ldr	r1, [r5, #4]!
  478b40:	e1a00006 	mov	r0, r6
  478b44:	ebfbe0b1 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478b48:	e3500000 	cmp	r0, #0	; 0x0
  478b4c:	0a00004a 	beq	478c7c <_ZN21CStreamTextureManagerC2Ev+0x2cc>
  478b50:	e1550008 	cmp	r5, r8
  478b54:	1afffff8 	bne	478b3c <_ZN21CStreamTextureManagerC2Ev+0x18c>
  478b58:	e59f11e4 	ldr	r1, [pc, #484]	; 478d44 <_ZN21CStreamTextureManagerC2Ev+0x394>
  478b5c:	e1a0000a 	mov	r0, sl
  478b60:	e08f1001 	add	r1, pc, r1
  478b64:	ebfbe0a9 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478b68:	e3500000 	cmp	r0, #0	; 0x0
  478b6c:	0a00004e 	beq	478cac <_ZN21CStreamTextureManagerC2Ev+0x2fc>
  478b70:	e59f11d0 	ldr	r1, [pc, #464]	; 478d48 <_ZN21CStreamTextureManagerC2Ev+0x398>
  478b74:	e1a0000a 	mov	r0, sl
  478b78:	e08f1001 	add	r1, pc, r1
  478b7c:	ebfbe0a3 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478b80:	e3500000 	cmp	r0, #0	; 0x0
  478b84:	0a000048 	beq	478cac <_ZN21CStreamTextureManagerC2Ev+0x2fc>
  478b88:	e59f11bc 	ldr	r1, [pc, #444]	; 478d4c <_ZN21CStreamTextureManagerC2Ev+0x39c>
  478b8c:	e1a0000a 	mov	r0, sl
  478b90:	e08f1001 	add	r1, pc, r1
  478b94:	ebfbe09d 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478b98:	e3500000 	cmp	r0, #0	; 0x0
  478b9c:	0a000052 	beq	478cec <_ZN21CStreamTextureManagerC2Ev+0x33c>
  478ba0:	e59f11a8 	ldr	r1, [pc, #424]	; 478d50 <_ZN21CStreamTextureManagerC2Ev+0x3a0>
  478ba4:	e1a00006 	mov	r0, r6
  478ba8:	e08f1001 	add	r1, pc, r1
  478bac:	ebfbe097 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478bb0:	e3500000 	cmp	r0, #0	; 0x0
  478bb4:	0a000042 	beq	478cc4 <_ZN21CStreamTextureManagerC2Ev+0x314>
  478bb8:	e1a00006 	mov	r0, r6
  478bbc:	e59d102c 	ldr	r1, [sp, #44]
  478bc0:	ebfbe092 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478bc4:	e3500000 	cmp	r0, #0	; 0x0
  478bc8:	0a000051 	beq	478d14 <_ZN21CStreamTextureManagerC2Ev+0x364>
  478bcc:	e1a00006 	mov	r0, r6
  478bd0:	e59d1030 	ldr	r1, [sp, #48]
  478bd4:	ebfbe08d 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478bd8:	e3500000 	cmp	r0, #0	; 0x0
  478bdc:	0a00004c 	beq	478d14 <_ZN21CStreamTextureManagerC2Ev+0x364>
  478be0:	e1a00006 	mov	r0, r6
  478be4:	e59d1034 	ldr	r1, [sp, #52]
  478be8:	ebfbe088 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478bec:	e3500000 	cmp	r0, #0	; 0x0
  478bf0:	0a000047 	beq	478d14 <_ZN21CStreamTextureManagerC2Ev+0x364>
  478bf4:	e1a00006 	mov	r0, r6
  478bf8:	e59d1038 	ldr	r1, [sp, #56]
  478bfc:	ebfbe083 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478c00:	e3500000 	cmp	r0, #0	; 0x0
  478c04:	0a000042 	beq	478d14 <_ZN21CStreamTextureManagerC2Ev+0x364>
  478c08:	e1a00006 	mov	r0, r6
  478c0c:	e59d103c 	ldr	r1, [sp, #60]
  478c10:	ebfbe07e 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478c14:	e3500000 	cmp	r0, #0	; 0x0
  478c18:	0a00003d 	beq	478d14 <_ZN21CStreamTextureManagerC2Ev+0x364>
  478c1c:	e59f1130 	ldr	r1, [pc, #304]	; 478d54 <_ZN21CStreamTextureManagerC2Ev+0x3a4>
  478c20:	e1a0000a 	mov	r0, sl
  478c24:	e08f1001 	add	r1, pc, r1
  478c28:	ebfbe078 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478c2c:	e3500000 	cmp	r0, #0	; 0x0
  478c30:	0a000011 	beq	478c7c <_ZN21CStreamTextureManagerC2Ev+0x2cc>
  478c34:	e59f111c 	ldr	r1, [pc, #284]	; 478d58 <_ZN21CStreamTextureManagerC2Ev+0x3a8>
  478c38:	e1a0000a 	mov	r0, sl
  478c3c:	e08f1001 	add	r1, pc, r1
  478c40:	ebfbe072 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478c44:	e3500000 	cmp	r0, #0	; 0x0
  478c48:	0a00000b 	beq	478c7c <_ZN21CStreamTextureManagerC2Ev+0x2cc>
  478c4c:	e59f1108 	ldr	r1, [pc, #264]	; 478d5c <_ZN21CStreamTextureManagerC2Ev+0x3ac>
  478c50:	e1a0000a 	mov	r0, sl
  478c54:	e08f1001 	add	r1, pc, r1
  478c58:	ebfbe06c 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478c5c:	e3500000 	cmp	r0, #0	; 0x0
  478c60:	0a000005 	beq	478c7c <_ZN21CStreamTextureManagerC2Ev+0x2cc>
  478c64:	e59f10f4 	ldr	r1, [pc, #244]	; 478d60 <_ZN21CStreamTextureManagerC2Ev+0x3b0>
  478c68:	e1a0000a 	mov	r0, sl
  478c6c:	e08f1001 	add	r1, pc, r1
  478c70:	ebfbe066 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478c74:	e3500000 	cmp	r0, #0	; 0x0
  478c78:	1a000008 	bne	478ca0 <_ZN21CStreamTextureManagerC2Ev+0x2f0>
  478c7c:	e59f30e0 	ldr	r3, [pc, #224]	; 478d64 <_ZN21CStreamTextureManagerC2Ev+0x3b4>
  478c80:	e3a02006 	mov	r2, #6	; 0x6
  478c84:	e7973003 	ldr	r3, [r7, r3]
  478c88:	e5832000 	str	r2, [r3]
  478c8c:	ea000003 	b	478ca0 <_ZN21CStreamTextureManagerC2Ev+0x2f0>
  478c90:	e59f30cc 	ldr	r3, [pc, #204]	; 478d64 <_ZN21CStreamTextureManagerC2Ev+0x3b4>
  478c94:	e3a02004 	mov	r2, #4	; 0x4
  478c98:	e7973003 	ldr	r3, [r7, r3]
  478c9c:	e5832000 	str	r2, [r3]
  478ca0:	e1a00004 	mov	r0, r4
  478ca4:	e28dd054 	add	sp, sp, #84	; 0x54
  478ca8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  478cac:	e59f10b4 	ldr	r1, [pc, #180]	; 478d68 <_ZN21CStreamTextureManagerC2Ev+0x3b8>
  478cb0:	e1a00006 	mov	r0, r6
  478cb4:	e08f1001 	add	r1, pc, r1
  478cb8:	ebfbe054 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478cbc:	e3500000 	cmp	r0, #0	; 0x0
  478cc0:	0a000004 	beq	478cd8 <_ZN21CStreamTextureManagerC2Ev+0x328>
  478cc4:	e59f3098 	ldr	r3, [pc, #152]	; 478d64 <_ZN21CStreamTextureManagerC2Ev+0x3b4>
  478cc8:	e3a02001 	mov	r2, #1	; 0x1
  478ccc:	e7973003 	ldr	r3, [r7, r3]
  478cd0:	e5832000 	str	r2, [r3]
  478cd4:	eafffff1 	b	478ca0 <_ZN21CStreamTextureManagerC2Ev+0x2f0>
  478cd8:	e59f3084 	ldr	r3, [pc, #132]	; 478d64 <_ZN21CStreamTextureManagerC2Ev+0x3b4>
  478cdc:	e3a02002 	mov	r2, #2	; 0x2
  478ce0:	e7973003 	ldr	r3, [r7, r3]
  478ce4:	e5832000 	str	r2, [r3]
  478ce8:	eaffffec 	b	478ca0 <_ZN21CStreamTextureManagerC2Ev+0x2f0>
  478cec:	e59f3070 	ldr	r3, [pc, #112]	; 478d64 <_ZN21CStreamTextureManagerC2Ev+0x3b4>
  478cf0:	e3a02007 	mov	r2, #7	; 0x7
  478cf4:	e7973003 	ldr	r3, [r7, r3]
  478cf8:	e5832000 	str	r2, [r3]
  478cfc:	eaffffe7 	b	478ca0 <_ZN21CStreamTextureManagerC2Ev+0x2f0>
  478d00:	e59f305c 	ldr	r3, [pc, #92]	; 478d64 <_ZN21CStreamTextureManagerC2Ev+0x3b4>
  478d04:	e3a02005 	mov	r2, #5	; 0x5
  478d08:	e7973003 	ldr	r3, [r7, r3]
  478d0c:	e5832000 	str	r2, [r3]
  478d10:	eaffffe2 	b	478ca0 <_ZN21CStreamTextureManagerC2Ev+0x2f0>
  478d14:	e59f3048 	ldr	r3, [pc, #72]	; 478d64 <_ZN21CStreamTextureManagerC2Ev+0x3b4>
  478d18:	e3a02000 	mov	r2, #0	; 0x0
  478d1c:	e7973003 	ldr	r3, [r7, r3]
  478d20:	e5832000 	str	r2, [r3]
  478d24:	eaffffdd 	b	478ca0 <_ZN21CStreamTextureManagerC2Ev+0x2f0>
  478d28:	00a0ca64 	.word	0x00a0ca64
  478d2c:	008bfcc4 	.word	0x008bfcc4
  478d30:	000028c8 	.word	0x000028c8
  478d34:	009b0c8c 	.word	0x009b0c8c
  478d38:	009b0c90 	.word	0x009b0c90
  478d3c:	008bfc1c 	.word	0x008bfc1c
  478d40:	009b0c10 	.word	0x009b0c10
  478d44:	008bfbc8 	.word	0x008bfbc8
  478d48:	008bfbbc 	.word	0x008bfbbc
  478d4c:	008bfbf8 	.word	0x008bfbf8
  478d50:	008bfb9c 	.word	0x008bfb9c
  478d54:	008bfb2c 	.word	0x008bfb2c
  478d58:	008bfb20 	.word	0x008bfb20
  478d5c:	008bfb18 	.word	0x008bfb18
  478d60:	008bfb10 	.word	0x008bfb10
  478d64:	00001c5c 	.word	0x00001c5c
  478d68:	00816fe0 	.word	0x00816fe0
