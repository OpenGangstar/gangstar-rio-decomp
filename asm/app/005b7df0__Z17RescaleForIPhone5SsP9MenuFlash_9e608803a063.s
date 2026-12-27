/* _Z17RescaleForIPhone5SsP9MenuFlash
 * RescaleForIPhone5(std::basic_string<char, std::char_traits<char>, std::allocator<char> >, MenuFlash*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22991
 * Address: 0x005b7df0  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:RescaleForIPhone5
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22991
 * Status: analysis listing
 */

005b7df0 <_Z17RescaleForIPhone5SsP9MenuFlash>:
  5b7df0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b7df4:	e59fb194 	ldr	fp, [pc, #404]	; 5b7f90 <_Z17RescaleForIPhone5SsP9MenuFlash+0x1a0>
  5b7df8:	e59f2194 	ldr	r2, [pc, #404]	; 5b7f94 <_Z17RescaleForIPhone5SsP9MenuFlash+0x1a4>
  5b7dfc:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  5b7e00:	e08fb00b 	add	fp, pc, fp
  5b7e04:	e58d1018 	str	r1, [sp, #24]
  5b7e08:	e79b3002 	ldr	r3, [fp, r2]
  5b7e0c:	e58d201c 	str	r2, [sp, #28]
  5b7e10:	e5933000 	ldr	r3, [r3]
  5b7e14:	e58d3074 	str	r3, [sp, #116]
  5b7e18:	eb003f9d 	bl	5c7c94 <_ZN15MyHostInterfaceD0Ev+0x2a4>
  5b7e1c:	e2803004 	add	r3, r0, #4	; 0x4
  5b7e20:	e58d3014 	str	r3, [sp, #20]
  5b7e24:	e59f316c 	ldr	r3, [pc, #364]	; 5b7f98 <_Z17RescaleForIPhone5SsP9MenuFlash+0x1a8>
  5b7e28:	e59d2014 	ldr	r2, [sp, #20]
  5b7e2c:	e08f3003 	add	r3, pc, r3
  5b7e30:	e58d3004 	str	r3, [sp, #4]
  5b7e34:	e59f3160 	ldr	r3, [pc, #352]	; 5b7f9c <_Z17RescaleForIPhone5SsP9MenuFlash+0x1ac>
  5b7e38:	e08f3003 	add	r3, pc, r3
  5b7e3c:	e58d3008 	str	r3, [sp, #8]
  5b7e40:	e59f3158 	ldr	r3, [pc, #344]	; 5b7fa0 <_Z17RescaleForIPhone5SsP9MenuFlash+0x1b0>
  5b7e44:	e08f3003 	add	r3, pc, r3
  5b7e48:	e58d300c 	str	r3, [sp, #12]
  5b7e4c:	e590700c 	ldr	r7, [r0, #12]
  5b7e50:	e59f314c 	ldr	r3, [pc, #332]	; 5b7fa4 <_Z17RescaleForIPhone5SsP9MenuFlash+0x1b4>
  5b7e54:	e1520007 	cmp	r2, r7
  5b7e58:	e08f3003 	add	r3, pc, r3
  5b7e5c:	e58d3010 	str	r3, [sp, #16]
  5b7e60:	0a00003b 	beq	5b7f54 <_Z17RescaleForIPhone5SsP9MenuFlash+0x164>
  5b7e64:	e28d402c 	add	r4, sp, #44	; 0x2c
  5b7e68:	e5975010 	ldr	r5, [r7, #16]
  5b7e6c:	e3a01000 	mov	r1, #0	; 0x0
  5b7e70:	e1a00004 	mov	r0, r4
  5b7e74:	e28da050 	add	sl, sp, #80	; 0x50
  5b7e78:	eb0f86b2 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5b7e7c:	e1a03004 	mov	r3, r4
  5b7e80:	e1a02005 	mov	r2, r5
  5b7e84:	e59d1018 	ldr	r1, [sp, #24]
  5b7e88:	e1a0000a 	mov	r0, sl
  5b7e8c:	eb119aff 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5b7e90:	e1a00004 	mov	r0, r4
  5b7e94:	eb0f86d3 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5b7e98:	e5974014 	ldr	r4, [r7, #20]
  5b7e9c:	e5973018 	ldr	r3, [r7, #24]
  5b7ea0:	e59f9100 	ldr	r9, [pc, #256]	; 5b7fa8 <_Z17RescaleForIPhone5SsP9MenuFlash+0x1b8>
  5b7ea4:	e1530004 	cmp	r3, r4
  5b7ea8:	0a000021 	beq	5b7f34 <_Z17RescaleForIPhone5SsP9MenuFlash+0x144>
  5b7eac:	e5d43000 	ldrb	r3, [r4]
  5b7eb0:	e3530003 	cmp	r3, #3	; 0x3
  5b7eb4:	908ff103 	addls	pc, pc, r3, lsl #2
  5b7eb8:	ea000004 	b	5b7ed0 <_Z17RescaleForIPhone5SsP9MenuFlash+0xe0>
  5b7ebc:	ea000002 	b	5b7ecc <_Z17RescaleForIPhone5SsP9MenuFlash+0xdc>
  5b7ec0:	ea00002f 	b	5b7f84 <_Z17RescaleForIPhone5SsP9MenuFlash+0x194>
  5b7ec4:	ea00002c 	b	5b7f7c <_Z17RescaleForIPhone5SsP9MenuFlash+0x18c>
  5b7ec8:	ea000029 	b	5b7f74 <_Z17RescaleForIPhone5SsP9MenuFlash+0x184>
  5b7ecc:	e59d8010 	ldr	r8, [sp, #16]
  5b7ed0:	edd47a01 	flds	s15, [r4, #4]
  5b7ed4:	eeb76ae7 	fcvtds	d6, s15
  5b7ed8:	e79b6009 	ldr	r6, [fp, r9]
  5b7edc:	e28d5020 	add	r5, sp, #32	; 0x20
  5b7ee0:	e59f10c4 	ldr	r1, [pc, #196]	; 5b7fac <_Z17RescaleForIPhone5SsP9MenuFlash+0x1bc>
  5b7ee4:	e2844008 	add	r4, r4, #8	; 0x8
  5b7ee8:	e1a00006 	mov	r0, r6
  5b7eec:	e08f1001 	add	r1, pc, r1
  5b7ef0:	ec532b16 	vmov	r2, r3, d6
  5b7ef4:	ebf6e4c4 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5b7ef8:	e1a01006 	mov	r1, r6
  5b7efc:	e1a00005 	mov	r0, r5
  5b7f00:	e3a03000 	mov	r3, #0	; 0x0
  5b7f04:	e5cd3021 	strb	r3, [sp, #33]
  5b7f08:	e5cd3020 	strb	r3, [sp, #32]
  5b7f0c:	eb1184e6 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5b7f10:	e1a0000a 	mov	r0, sl
  5b7f14:	e1a01008 	mov	r1, r8
  5b7f18:	e1a02005 	mov	r2, r5
  5b7f1c:	eb0f89ba 	bl	99a60c <_ZN7gameswf15CharacterHandle9setMemberEPKcRKNS_7ASValueE>
  5b7f20:	e1a00005 	mov	r0, r5
  5b7f24:	eb118267 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b7f28:	e5973018 	ldr	r3, [r7, #24]
  5b7f2c:	e1530004 	cmp	r3, r4
  5b7f30:	1affffdd 	bne	5b7eac <_Z17RescaleForIPhone5SsP9MenuFlash+0xbc>
  5b7f34:	e1a0000a 	mov	r0, sl
  5b7f38:	eb0f86aa 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5b7f3c:	e1a00007 	mov	r0, r7
  5b7f40:	eb1a1cc6 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  5b7f44:	e59d2014 	ldr	r2, [sp, #20]
  5b7f48:	e1a07000 	mov	r7, r0
  5b7f4c:	e1520007 	cmp	r2, r7
  5b7f50:	1affffc3 	bne	5b7e64 <_Z17RescaleForIPhone5SsP9MenuFlash+0x74>
  5b7f54:	e59d201c 	ldr	r2, [sp, #28]
  5b7f58:	e79b3002 	ldr	r3, [fp, r2]
  5b7f5c:	e59d2074 	ldr	r2, [sp, #116]
  5b7f60:	e5933000 	ldr	r3, [r3]
  5b7f64:	e1520003 	cmp	r2, r3
  5b7f68:	1a000007 	bne	5b7f8c <_Z17RescaleForIPhone5SsP9MenuFlash+0x19c>
  5b7f6c:	e28dd07c 	add	sp, sp, #124	; 0x7c
  5b7f70:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b7f74:	e59d8004 	ldr	r8, [sp, #4]
  5b7f78:	eaffffd4 	b	5b7ed0 <_Z17RescaleForIPhone5SsP9MenuFlash+0xe0>
  5b7f7c:	e59d8008 	ldr	r8, [sp, #8]
  5b7f80:	eaffffd2 	b	5b7ed0 <_Z17RescaleForIPhone5SsP9MenuFlash+0xe0>
  5b7f84:	e59d800c 	ldr	r8, [sp, #12]
  5b7f88:	eaffffd0 	b	5b7ed0 <_Z17RescaleForIPhone5SsP9MenuFlash+0xe0>
  5b7f8c:	ebf6e2a6 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5b7f90:	008cd6a4 	.word	0x008cd6a4
  5b7f94:	00004038 	.word	0x00004038
  5b7f98:	00799964 	.word	0x00799964
  5b7f9c:	00799950 	.word	0x00799950
  5b7fa0:	00799940 	.word	0x00799940
  5b7fa4:	00799928 	.word	0x00799928
  5b7fa8:	00002370 	.word	0x00002370
  5b7fac:	00772208 	.word	0x00772208
