/* _ZN21CStreamTextureManagerC1Ev
 * CStreamTextureManager::CStreamTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33917
 * Address: 0x00478d6c  Size: 0x3bc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager; source candidate from embedded path
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Alias symbol indices: 33917
 * Status: analysis listing
 */

00478d6c <_ZN21CStreamTextureManagerC1Ev>:
  478d6c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  478d70:	e1a04000 	mov	r4, r0
  478d74:	e24dd054 	sub	sp, sp, #84	; 0x54
  478d78:	e3a05000 	mov	r5, #0	; 0x0
  478d7c:	e3a01001 	mov	r1, #1	; 0x1
  478d80:	e280000c 	add	r0, r0, #12	; 0xc
  478d84:	e5c45000 	strb	r5, [r4]
  478d88:	e5c45008 	strb	r5, [r4, #8]
  478d8c:	eb120907 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  478d90:	e2842044 	add	r2, r4, #68	; 0x44
  478d94:	e284304c 	add	r3, r4, #76	; 0x4c
  478d98:	e5842048 	str	r2, [r4, #72]
  478d9c:	e5842044 	str	r2, [r4, #68]
  478da0:	e284003c 	add	r0, r4, #60	; 0x3c
  478da4:	e5843050 	str	r3, [r4, #80]
  478da8:	e3a01001 	mov	r1, #1	; 0x1
  478dac:	e5840040 	str	r0, [r4, #64]
  478db0:	e584003c 	str	r0, [r4, #60]
  478db4:	e2840054 	add	r0, r4, #84	; 0x54
  478db8:	e584304c 	str	r3, [r4, #76]
  478dbc:	eb1208fb 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  478dc0:	e3a01001 	mov	r1, #1	; 0x1
  478dc4:	e2843084 	add	r3, r4, #132	; 0x84
  478dc8:	e2840094 	add	r0, r4, #148	; 0x94
  478dcc:	e5843088 	str	r3, [r4, #136]
  478dd0:	e5843084 	str	r3, [r4, #132]
  478dd4:	e284308c 	add	r3, r4, #140	; 0x8c
  478dd8:	e5843090 	str	r3, [r4, #144]
  478ddc:	e584308c 	str	r3, [r4, #140]
  478de0:	eb1208f2 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  478de4:	e58450cc 	str	r5, [r4, #204]
  478de8:	e58450c4 	str	r5, [r4, #196]
  478dec:	e3010f01 	movw	r0, #7937	; 0x1f01
  478df0:	e58450c8 	str	r5, [r4, #200]
  478df4:	ebfbdef1 	bl	3709c0 <_ZN3glf11GlobalsBaseD1Ev-0xb88>
  478df8:	e59f72e4 	ldr	r7, [pc, #740]	; 4790e4 <_ZN21CStreamTextureManagerC1Ev+0x378>
  478dfc:	e08f7007 	add	r7, pc, r7
  478e00:	e1a0a000 	mov	sl, r0
  478e04:	eb03385c 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  478e08:	e59f12d8 	ldr	r1, [pc, #728]	; 4790e8 <_ZN21CStreamTextureManagerC1Ev+0x37c>
  478e0c:	e08f1001 	add	r1, pc, r1
  478e10:	e1a06000 	mov	r6, r0
  478e14:	ebfbe138 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  478e18:	e1500005 	cmp	r0, r5
  478e1c:	159f32c8 	ldrne	r3, [pc, #712]	; 4790ec <_ZN21CStreamTextureManagerC1Ev+0x380>
  478e20:	13a02001 	movne	r2, #1	; 0x1
  478e24:	17973003 	ldrne	r3, [r7, r3]
  478e28:	15c32000 	strbne	r2, [r3]
  478e2c:	e59fe2bc 	ldr	lr, [pc, #700]	; 4790f0 <_ZN21CStreamTextureManagerC1Ev+0x384>
  478e30:	e3a03003 	mov	r3, #3	; 0x3
  478e34:	e58430d0 	str	r3, [r4, #208]
  478e38:	e28dc02c 	add	ip, sp, #44	; 0x2c
  478e3c:	e08fe00e 	add	lr, pc, lr
  478e40:	e59f52ac 	ldr	r5, [pc, #684]	; 4790f4 <_ZN21CStreamTextureManagerC1Ev+0x388>
  478e44:	e28d8040 	add	r8, sp, #64	; 0x40
  478e48:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  478e4c:	e08f5005 	add	r5, pc, r5
  478e50:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  478e54:	e59ee000 	ldr	lr, [lr]
  478e58:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  478e5c:	e58ce000 	str	lr, [ip]
  478e60:	e888000f 	stm	r8, {r0, r1, r2, r3}
  478e64:	e1a00006 	mov	r0, r6
  478e68:	e59d1040 	ldr	r1, [sp, #64]
  478e6c:	ebfbdfe7 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478e70:	e3500000 	cmp	r0, #0	; 0x0
  478e74:	0a000074 	beq	47904c <_ZN21CStreamTextureManagerC1Ev+0x2e0>
  478e78:	e1a00006 	mov	r0, r6
  478e7c:	e59d1044 	ldr	r1, [sp, #68]
  478e80:	ebfbdfe2 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478e84:	e3500000 	cmp	r0, #0	; 0x0
  478e88:	0a00006f 	beq	47904c <_ZN21CStreamTextureManagerC1Ev+0x2e0>
  478e8c:	e1a00006 	mov	r0, r6
  478e90:	e59d1048 	ldr	r1, [sp, #72]
  478e94:	ebfbdfdd 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478e98:	e3500000 	cmp	r0, #0	; 0x0
  478e9c:	0a00006a 	beq	47904c <_ZN21CStreamTextureManagerC1Ev+0x2e0>
  478ea0:	e1a00006 	mov	r0, r6
  478ea4:	e59d104c 	ldr	r1, [sp, #76]
  478ea8:	ebfbdfd8 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478eac:	e3500000 	cmp	r0, #0	; 0x0
  478eb0:	0a000065 	beq	47904c <_ZN21CStreamTextureManagerC1Ev+0x2e0>
  478eb4:	e59f123c 	ldr	r1, [pc, #572]	; 4790f8 <_ZN21CStreamTextureManagerC1Ev+0x38c>
  478eb8:	e1a00006 	mov	r0, r6
  478ebc:	e08f1001 	add	r1, pc, r1
  478ec0:	ebfbdfd2 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478ec4:	e3500000 	cmp	r0, #0	; 0x0
  478ec8:	0a00007b 	beq	4790bc <_ZN21CStreamTextureManagerC1Ev+0x350>
  478ecc:	e59fc228 	ldr	ip, [pc, #552]	; 4790fc <_ZN21CStreamTextureManagerC1Ev+0x390>
  478ed0:	e1a0e00d 	mov	lr, sp
  478ed4:	e28d8028 	add	r8, sp, #40	; 0x28
  478ed8:	e24d5004 	sub	r5, sp, #4	; 0x4
  478edc:	e08fc00c 	add	ip, pc, ip
  478ee0:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  478ee4:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  478ee8:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  478eec:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  478ef0:	e89c0007 	ldm	ip, {r0, r1, r2}
  478ef4:	e88e0007 	stm	lr, {r0, r1, r2}
  478ef8:	e5b51004 	ldr	r1, [r5, #4]!
  478efc:	e1a00006 	mov	r0, r6
  478f00:	ebfbdfc2 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478f04:	e3500000 	cmp	r0, #0	; 0x0
  478f08:	0a00004a 	beq	479038 <_ZN21CStreamTextureManagerC1Ev+0x2cc>
  478f0c:	e1550008 	cmp	r5, r8
  478f10:	1afffff8 	bne	478ef8 <_ZN21CStreamTextureManagerC1Ev+0x18c>
  478f14:	e59f11e4 	ldr	r1, [pc, #484]	; 479100 <_ZN21CStreamTextureManagerC1Ev+0x394>
  478f18:	e1a0000a 	mov	r0, sl
  478f1c:	e08f1001 	add	r1, pc, r1
  478f20:	ebfbdfba 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478f24:	e3500000 	cmp	r0, #0	; 0x0
  478f28:	0a00004e 	beq	479068 <_ZN21CStreamTextureManagerC1Ev+0x2fc>
  478f2c:	e59f11d0 	ldr	r1, [pc, #464]	; 479104 <_ZN21CStreamTextureManagerC1Ev+0x398>
  478f30:	e1a0000a 	mov	r0, sl
  478f34:	e08f1001 	add	r1, pc, r1
  478f38:	ebfbdfb4 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478f3c:	e3500000 	cmp	r0, #0	; 0x0
  478f40:	0a000048 	beq	479068 <_ZN21CStreamTextureManagerC1Ev+0x2fc>
  478f44:	e59f11bc 	ldr	r1, [pc, #444]	; 479108 <_ZN21CStreamTextureManagerC1Ev+0x39c>
  478f48:	e1a0000a 	mov	r0, sl
  478f4c:	e08f1001 	add	r1, pc, r1
  478f50:	ebfbdfae 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478f54:	e3500000 	cmp	r0, #0	; 0x0
  478f58:	0a000052 	beq	4790a8 <_ZN21CStreamTextureManagerC1Ev+0x33c>
  478f5c:	e59f11a8 	ldr	r1, [pc, #424]	; 47910c <_ZN21CStreamTextureManagerC1Ev+0x3a0>
  478f60:	e1a00006 	mov	r0, r6
  478f64:	e08f1001 	add	r1, pc, r1
  478f68:	ebfbdfa8 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478f6c:	e3500000 	cmp	r0, #0	; 0x0
  478f70:	0a000042 	beq	479080 <_ZN21CStreamTextureManagerC1Ev+0x314>
  478f74:	e1a00006 	mov	r0, r6
  478f78:	e59d102c 	ldr	r1, [sp, #44]
  478f7c:	ebfbdfa3 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478f80:	e3500000 	cmp	r0, #0	; 0x0
  478f84:	0a000051 	beq	4790d0 <_ZN21CStreamTextureManagerC1Ev+0x364>
  478f88:	e1a00006 	mov	r0, r6
  478f8c:	e59d1030 	ldr	r1, [sp, #48]
  478f90:	ebfbdf9e 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478f94:	e3500000 	cmp	r0, #0	; 0x0
  478f98:	0a00004c 	beq	4790d0 <_ZN21CStreamTextureManagerC1Ev+0x364>
  478f9c:	e1a00006 	mov	r0, r6
  478fa0:	e59d1034 	ldr	r1, [sp, #52]
  478fa4:	ebfbdf99 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478fa8:	e3500000 	cmp	r0, #0	; 0x0
  478fac:	0a000047 	beq	4790d0 <_ZN21CStreamTextureManagerC1Ev+0x364>
  478fb0:	e1a00006 	mov	r0, r6
  478fb4:	e59d1038 	ldr	r1, [sp, #56]
  478fb8:	ebfbdf94 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478fbc:	e3500000 	cmp	r0, #0	; 0x0
  478fc0:	0a000042 	beq	4790d0 <_ZN21CStreamTextureManagerC1Ev+0x364>
  478fc4:	e1a00006 	mov	r0, r6
  478fc8:	e59d103c 	ldr	r1, [sp, #60]
  478fcc:	ebfbdf8f 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478fd0:	e3500000 	cmp	r0, #0	; 0x0
  478fd4:	0a00003d 	beq	4790d0 <_ZN21CStreamTextureManagerC1Ev+0x364>
  478fd8:	e59f1130 	ldr	r1, [pc, #304]	; 479110 <_ZN21CStreamTextureManagerC1Ev+0x3a4>
  478fdc:	e1a0000a 	mov	r0, sl
  478fe0:	e08f1001 	add	r1, pc, r1
  478fe4:	ebfbdf89 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  478fe8:	e3500000 	cmp	r0, #0	; 0x0
  478fec:	0a000011 	beq	479038 <_ZN21CStreamTextureManagerC1Ev+0x2cc>
  478ff0:	e59f111c 	ldr	r1, [pc, #284]	; 479114 <_ZN21CStreamTextureManagerC1Ev+0x3a8>
  478ff4:	e1a0000a 	mov	r0, sl
  478ff8:	e08f1001 	add	r1, pc, r1
  478ffc:	ebfbdf83 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  479000:	e3500000 	cmp	r0, #0	; 0x0
  479004:	0a00000b 	beq	479038 <_ZN21CStreamTextureManagerC1Ev+0x2cc>
  479008:	e59f1108 	ldr	r1, [pc, #264]	; 479118 <_ZN21CStreamTextureManagerC1Ev+0x3ac>
  47900c:	e1a0000a 	mov	r0, sl
  479010:	e08f1001 	add	r1, pc, r1
  479014:	ebfbdf7d 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  479018:	e3500000 	cmp	r0, #0	; 0x0
  47901c:	0a000005 	beq	479038 <_ZN21CStreamTextureManagerC1Ev+0x2cc>
  479020:	e59f10f4 	ldr	r1, [pc, #244]	; 47911c <_ZN21CStreamTextureManagerC1Ev+0x3b0>
  479024:	e1a0000a 	mov	r0, sl
  479028:	e08f1001 	add	r1, pc, r1
  47902c:	ebfbdf77 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  479030:	e3500000 	cmp	r0, #0	; 0x0
  479034:	1a000008 	bne	47905c <_ZN21CStreamTextureManagerC1Ev+0x2f0>
  479038:	e59f30e0 	ldr	r3, [pc, #224]	; 479120 <_ZN21CStreamTextureManagerC1Ev+0x3b4>
  47903c:	e3a02006 	mov	r2, #6	; 0x6
  479040:	e7973003 	ldr	r3, [r7, r3]
  479044:	e5832000 	str	r2, [r3]
  479048:	ea000003 	b	47905c <_ZN21CStreamTextureManagerC1Ev+0x2f0>
  47904c:	e59f30cc 	ldr	r3, [pc, #204]	; 479120 <_ZN21CStreamTextureManagerC1Ev+0x3b4>
  479050:	e3a02004 	mov	r2, #4	; 0x4
  479054:	e7973003 	ldr	r3, [r7, r3]
  479058:	e5832000 	str	r2, [r3]
  47905c:	e1a00004 	mov	r0, r4
  479060:	e28dd054 	add	sp, sp, #84	; 0x54
  479064:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  479068:	e59f10b4 	ldr	r1, [pc, #180]	; 479124 <_ZN21CStreamTextureManagerC1Ev+0x3b8>
  47906c:	e1a00006 	mov	r0, r6
  479070:	e08f1001 	add	r1, pc, r1
  479074:	ebfbdf65 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  479078:	e3500000 	cmp	r0, #0	; 0x0
  47907c:	0a000004 	beq	479094 <_ZN21CStreamTextureManagerC1Ev+0x328>
  479080:	e59f3098 	ldr	r3, [pc, #152]	; 479120 <_ZN21CStreamTextureManagerC1Ev+0x3b4>
  479084:	e3a02001 	mov	r2, #1	; 0x1
  479088:	e7973003 	ldr	r3, [r7, r3]
  47908c:	e5832000 	str	r2, [r3]
  479090:	eafffff1 	b	47905c <_ZN21CStreamTextureManagerC1Ev+0x2f0>
  479094:	e59f3084 	ldr	r3, [pc, #132]	; 479120 <_ZN21CStreamTextureManagerC1Ev+0x3b4>
  479098:	e3a02002 	mov	r2, #2	; 0x2
  47909c:	e7973003 	ldr	r3, [r7, r3]
  4790a0:	e5832000 	str	r2, [r3]
  4790a4:	eaffffec 	b	47905c <_ZN21CStreamTextureManagerC1Ev+0x2f0>
  4790a8:	e59f3070 	ldr	r3, [pc, #112]	; 479120 <_ZN21CStreamTextureManagerC1Ev+0x3b4>
  4790ac:	e3a02007 	mov	r2, #7	; 0x7
  4790b0:	e7973003 	ldr	r3, [r7, r3]
  4790b4:	e5832000 	str	r2, [r3]
  4790b8:	eaffffe7 	b	47905c <_ZN21CStreamTextureManagerC1Ev+0x2f0>
  4790bc:	e59f305c 	ldr	r3, [pc, #92]	; 479120 <_ZN21CStreamTextureManagerC1Ev+0x3b4>
  4790c0:	e3a02005 	mov	r2, #5	; 0x5
  4790c4:	e7973003 	ldr	r3, [r7, r3]
  4790c8:	e5832000 	str	r2, [r3]
  4790cc:	eaffffe2 	b	47905c <_ZN21CStreamTextureManagerC1Ev+0x2f0>
  4790d0:	e59f3048 	ldr	r3, [pc, #72]	; 479120 <_ZN21CStreamTextureManagerC1Ev+0x3b4>
  4790d4:	e3a02000 	mov	r2, #0	; 0x0
  4790d8:	e7973003 	ldr	r3, [r7, r3]
  4790dc:	e5832000 	str	r2, [r3]
  4790e0:	eaffffdd 	b	47905c <_ZN21CStreamTextureManagerC1Ev+0x2f0>
  4790e4:	00a0c6a8 	.word	0x00a0c6a8
  4790e8:	008bf908 	.word	0x008bf908
  4790ec:	000028c8 	.word	0x000028c8
  4790f0:	009b08d0 	.word	0x009b08d0
  4790f4:	009b08d4 	.word	0x009b08d4
  4790f8:	008bf860 	.word	0x008bf860
  4790fc:	009b0854 	.word	0x009b0854
  479100:	008bf80c 	.word	0x008bf80c
  479104:	008bf800 	.word	0x008bf800
  479108:	008bf83c 	.word	0x008bf83c
  47910c:	008bf7e0 	.word	0x008bf7e0
  479110:	008bf770 	.word	0x008bf770
  479114:	008bf764 	.word	0x008bf764
  479118:	008bf75c 	.word	0x008bf75c
  47911c:	008bf754 	.word	0x008bf754
  479120:	00001c5c 	.word	0x00001c5c
  479124:	00816c24 	.word	0x00816c24
