/* _ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE
 * ConsumableSelector::notify(SlideSelector::eEventType, SlideSelector::eEventAction)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29966
 * Address: 0x00429ca8  Size: 0x2bc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29966
 * Status: analysis listing
 */

00429ca8 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE>:
  429ca8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  429cac:	e3510001 	cmp	r1, #1	; 0x1
  429cb0:	e59f4294 	ldr	r4, [pc, #660]	; 429f4c <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a4>
  429cb4:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  429cb8:	e1a05001 	mov	r5, r1
  429cbc:	e1a06000 	mov	r6, r0
  429cc0:	e08f4004 	add	r4, pc, r4
  429cc4:	0a00001c 	beq	429d3c <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x94>
  429cc8:	e3510002 	cmp	r1, #2	; 0x2
  429ccc:	0a000012 	beq	429d1c <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x74>
  429cd0:	e3510000 	cmp	r1, #0	; 0x0
  429cd4:	1a00000e 	bne	429d14 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  429cd8:	ebfd9b73 	bl	390aac <_ZN12EventManager11getInstanceEv>
  429cdc:	e59f326c 	ldr	r3, [pc, #620]	; 429f50 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  429ce0:	e3a0200d 	mov	r2, #13	; 0xd
  429ce4:	e28d10f0 	add	r1, sp, #240	; 0xf0
  429ce8:	e58d20f4 	str	r2, [sp, #244]
  429cec:	e3a02008 	mov	r2, #8	; 0x8
  429cf0:	e7943003 	ldr	r3, [r4, r3]
  429cf4:	e58d20fc 	str	r2, [sp, #252]
  429cf8:	e0833002 	add	r3, r3, r2
  429cfc:	e58d5104 	str	r5, [sp, #260]
  429d00:	e3e02000 	mvn	r2, #0	; 0x0
  429d04:	e58d50f8 	str	r5, [sp, #248]
  429d08:	e58d2100 	str	r2, [sp, #256]
  429d0c:	e58d30f0 	str	r3, [sp, #240]
  429d10:	eb067c68 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  429d14:	e28ddf43 	add	sp, sp, #268	; 0x10c
  429d18:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  429d1c:	e2822001 	add	r2, r2, #1	; 0x1
  429d20:	e3520003 	cmp	r2, #3	; 0x3
  429d24:	908ff102 	addls	pc, pc, r2, lsl #2
  429d28:	eafffff9 	b	429d14 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  429d2c:	ea000074 	b	429f04 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x25c>
  429d30:	ea000050 	b	429e78 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x1d0>
  429d34:	ea000030 	b	429dfc <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x154>
  429d38:	ea000010 	b	429d80 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0xd8>
  429d3c:	ebfd9b5a 	bl	390aac <_ZN12EventManager11getInstanceEv>
  429d40:	e59f3208 	ldr	r3, [pc, #520]	; 429f50 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  429d44:	e28d10d8 	add	r1, sp, #216	; 0xd8
  429d48:	e3a0200d 	mov	r2, #13	; 0xd
  429d4c:	e58d50e0 	str	r5, [sp, #224]
  429d50:	e7943003 	ldr	r3, [r4, r3]
  429d54:	e58d20dc 	str	r2, [sp, #220]
  429d58:	e3a02008 	mov	r2, #8	; 0x8
  429d5c:	e2833008 	add	r3, r3, #8	; 0x8
  429d60:	e58d20e4 	str	r2, [sp, #228]
  429d64:	e58d30d8 	str	r3, [sp, #216]
  429d68:	e3e02000 	mvn	r2, #0	; 0x0
  429d6c:	e3a03000 	mov	r3, #0	; 0x0
  429d70:	e58d20e8 	str	r2, [sp, #232]
  429d74:	e58d30ec 	str	r3, [sp, #236]
  429d78:	eb067c4e 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  429d7c:	eaffffe4 	b	429d14 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  429d80:	ebfd9b49 	bl	390aac <_ZN12EventManager11getInstanceEv>
  429d84:	e59f31c4 	ldr	r3, [pc, #452]	; 429f50 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  429d88:	e28d1090 	add	r1, sp, #144	; 0x90
  429d8c:	e3a0200d 	mov	r2, #13	; 0xd
  429d90:	e58d2094 	str	r2, [sp, #148]
  429d94:	e3a02002 	mov	r2, #2	; 0x2
  429d98:	e7943003 	ldr	r3, [r4, r3]
  429d9c:	e1a0500d 	mov	r5, sp
  429da0:	e58d2098 	str	r2, [sp, #152]
  429da4:	e3a0200e 	mov	r2, #14	; 0xe
  429da8:	e2833008 	add	r3, r3, #8	; 0x8
  429dac:	e58d209c 	str	r2, [sp, #156]
  429db0:	e58d3090 	str	r3, [sp, #144]
  429db4:	e3e02000 	mvn	r2, #0	; 0x0
  429db8:	e3a03000 	mov	r3, #0	; 0x0
  429dbc:	e58d20a0 	str	r2, [sp, #160]
  429dc0:	e58d30a4 	str	r3, [sp, #164]
  429dc4:	eb067c3b 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  429dc8:	e59f3184 	ldr	r3, [pc, #388]	; 429f54 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2ac>
  429dcc:	e7943003 	ldr	r3, [r4, r3]
  429dd0:	e2833008 	add	r3, r3, #8	; 0x8
  429dd4:	e58d3090 	str	r3, [sp, #144]
  429dd8:	ebfd9bd4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  429ddc:	e59f2174 	ldr	r2, [pc, #372]	; 429f58 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2b0>
  429de0:	e08f2002 	add	r2, pc, r2
  429de4:	e1a01000 	mov	r1, r0
  429de8:	e1a0000d 	mov	r0, sp
  429dec:	eb00aa4c 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  429df0:	e1a0000d 	mov	r0, sp
  429df4:	eb13ba7f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  429df8:	eaffffc5 	b	429d14 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  429dfc:	ebfd9b2a 	bl	390aac <_ZN12EventManager11getInstanceEv>
  429e00:	e59f3148 	ldr	r3, [pc, #328]	; 429f50 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  429e04:	e28d10a8 	add	r1, sp, #168	; 0xa8
  429e08:	e3a0200d 	mov	r2, #13	; 0xd
  429e0c:	e58d20ac 	str	r2, [sp, #172]
  429e10:	e3a02002 	mov	r2, #2	; 0x2
  429e14:	e7943003 	ldr	r3, [r4, r3]
  429e18:	e28d5028 	add	r5, sp, #40	; 0x28
  429e1c:	e58d20b0 	str	r2, [sp, #176]
  429e20:	e3a0200c 	mov	r2, #12	; 0xc
  429e24:	e2833008 	add	r3, r3, #8	; 0x8
  429e28:	e58d20b4 	str	r2, [sp, #180]
  429e2c:	e58d30a8 	str	r3, [sp, #168]
  429e30:	e3e02000 	mvn	r2, #0	; 0x0
  429e34:	e3a03000 	mov	r3, #0	; 0x0
  429e38:	e58d20b8 	str	r2, [sp, #184]
  429e3c:	e58d30bc 	str	r3, [sp, #188]
  429e40:	eb067c1c 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  429e44:	e59f3108 	ldr	r3, [pc, #264]	; 429f54 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2ac>
  429e48:	e7943003 	ldr	r3, [r4, r3]
  429e4c:	e2833008 	add	r3, r3, #8	; 0x8
  429e50:	e58d30a8 	str	r3, [sp, #168]
  429e54:	ebfd9bb5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  429e58:	e59f20fc 	ldr	r2, [pc, #252]	; 429f5c <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2b4>
  429e5c:	e08f2002 	add	r2, pc, r2
  429e60:	e1a01000 	mov	r1, r0
  429e64:	e1a00005 	mov	r0, r5
  429e68:	eb00aa2d 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  429e6c:	e1a00005 	mov	r0, r5
  429e70:	eb13ba60 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  429e74:	eaffffa6 	b	429d14 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  429e78:	ebfd9b0b 	bl	390aac <_ZN12EventManager11getInstanceEv>
  429e7c:	e596106c 	ldr	r1, [r6, #108]
  429e80:	e28d5050 	add	r5, sp, #80	; 0x50
  429e84:	e1a07000 	mov	r7, r0
  429e88:	e1a00006 	mov	r0, r6
  429e8c:	ebfffebd 	bl	429988 <_ZNK18ConsumableSelector24translateConsumableFrameEi>
  429e90:	e59f30b8 	ldr	r3, [pc, #184]	; 429f50 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  429e94:	e28d10c0 	add	r1, sp, #192	; 0xc0
  429e98:	e3a0200d 	mov	r2, #13	; 0xd
  429e9c:	e58d20c4 	str	r2, [sp, #196]
  429ea0:	e3a02002 	mov	r2, #2	; 0x2
  429ea4:	e7943003 	ldr	r3, [r4, r3]
  429ea8:	e58d20c8 	str	r2, [sp, #200]
  429eac:	e3a02008 	mov	r2, #8	; 0x8
  429eb0:	e0833002 	add	r3, r3, r2
  429eb4:	e58d20cc 	str	r2, [sp, #204]
  429eb8:	e58d30c0 	str	r3, [sp, #192]
  429ebc:	e3a02000 	mov	r2, #0	; 0x0
  429ec0:	e58d20d4 	str	r2, [sp, #212]
  429ec4:	e58d00d0 	str	r0, [sp, #208]
  429ec8:	e1a00007 	mov	r0, r7
  429ecc:	eb067bf9 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  429ed0:	e59f307c 	ldr	r3, [pc, #124]	; 429f54 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2ac>
  429ed4:	e7943003 	ldr	r3, [r4, r3]
  429ed8:	e2833008 	add	r3, r3, #8	; 0x8
  429edc:	e58d30c0 	str	r3, [sp, #192]
  429ee0:	ebfd9b92 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  429ee4:	e59f2074 	ldr	r2, [pc, #116]	; 429f60 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2b8>
  429ee8:	e08f2002 	add	r2, pc, r2
  429eec:	e1a01000 	mov	r1, r0
  429ef0:	e1a00005 	mov	r0, r5
  429ef4:	eb00aa0a 	bl	454724 <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x3f8>
  429ef8:	e1a00005 	mov	r0, r5
  429efc:	eb13ba3d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  429f00:	eaffff83 	b	429d14 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  429f04:	ebfd9ae8 	bl	390aac <_ZN12EventManager11getInstanceEv>
  429f08:	e59f3040 	ldr	r3, [pc, #64]	; 429f50 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x2a8>
  429f0c:	e28d1078 	add	r1, sp, #120	; 0x78
  429f10:	e3a0200d 	mov	r2, #13	; 0xd
  429f14:	e58d207c 	str	r2, [sp, #124]
  429f18:	e3a02002 	mov	r2, #2	; 0x2
  429f1c:	e7943003 	ldr	r3, [r4, r3]
  429f20:	e58d2080 	str	r2, [sp, #128]
  429f24:	e3a0200a 	mov	r2, #10	; 0xa
  429f28:	e2833008 	add	r3, r3, #8	; 0x8
  429f2c:	e58d2084 	str	r2, [sp, #132]
  429f30:	e58d3078 	str	r3, [sp, #120]
  429f34:	e3e02000 	mvn	r2, #0	; 0x0
  429f38:	e3a03000 	mov	r3, #0	; 0x0
  429f3c:	e58d2088 	str	r2, [sp, #136]
  429f40:	e58d308c 	str	r3, [sp, #140]
  429f44:	eb067bdb 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  429f48:	eaffff71 	b	429d14 <_ZN18ConsumableSelector6notifyEN13SlideSelector10eEventTypeENS0_12eEventActionE+0x6c>
  429f4c:	00a5b7e4 	.word	0x00a5b7e4
  429f50:	00001fc8 	.word	0x00001fc8
  429f54:	00000b74 	.word	0x00000b74
  429f58:	0090c7e0 	.word	0x0090c7e0
  429f5c:	0090c764 	.word	0x0090c764
  429f60:	0090c6d8 	.word	0x0090c6d8
