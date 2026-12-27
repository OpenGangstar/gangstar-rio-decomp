/* _ZN7MenuMgrC2Ev
 * MenuMgr::MenuMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26179
 * Address: 0x005b9dfc  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26179
 * Status: analysis listing
 */

005b9dfc <_ZN7MenuMgrC2Ev>:
  5b9dfc:	eef77a00 	fconsts	s15, #112
  5b9e00:	e3a03000 	mov	r3, #0	; 0x0
  5b9e04:	e92d4030 	push	{r4, r5, lr}
  5b9e08:	ed2d8b02 	vstmdb	sp!, {d8}
  5b9e0c:	e3e0c000 	mvn	ip, #0	; 0x0
  5b9e10:	e5803000 	str	r3, [r0]
  5b9e14:	e301e024 	movw	lr, #4132	; 0x1024
  5b9e18:	e5803004 	str	r3, [r0, #4]
  5b9e1c:	e3a02702 	mov	r2, #524288	; 0x80000
  5b9e20:	e5803008 	str	r3, [r0, #8]
  5b9e24:	e28010fc 	add	r1, r0, #252	; 0xfc
  5b9e28:	e5802034 	str	r2, [r0, #52]
  5b9e2c:	e3a02502 	mov	r2, #8388608	; 0x800000
  5b9e30:	e580300c 	str	r3, [r0, #12]
  5b9e34:	e24dd034 	sub	sp, sp, #52	; 0x34
  5b9e38:	e580203c 	str	r2, [r0, #60]
  5b9e3c:	e3012023 	movw	r2, #4131	; 0x1023
  5b9e40:	e5803064 	str	r3, [r0, #100]
  5b9e44:	e1a04000 	mov	r4, r0
  5b9e48:	e5802040 	str	r2, [r0, #64]
  5b9e4c:	edc07a18 	fsts	s15, [r0, #96]
  5b9e50:	e3a02002 	mov	r2, #2	; 0x2
  5b9e54:	e5803068 	str	r3, [r0, #104]
  5b9e58:	e5802044 	str	r2, [r0, #68]
  5b9e5c:	e3012021 	movw	r2, #4129	; 0x1021
  5b9e60:	e580306c 	str	r3, [r0, #108]
  5b9e64:	eddf7a73 	flds	s15, [pc, #460]
  5b9e68:	e5802048 	str	r2, [r0, #72]
  5b9e6c:	e3a02807 	mov	r2, #458752	; 0x70000
  5b9e70:	e5c03070 	strb	r3, [r0, #112]
  5b9e74:	e580204c 	str	r2, [r0, #76]
  5b9e78:	e30c2004 	movw	r2, #49156	; 0xc004
  5b9e7c:	e5803074 	str	r3, [r0, #116]
  5b9e80:	e5802054 	str	r2, [r0, #84]
  5b9e84:	e3012025 	movw	r2, #4133	; 0x1025
  5b9e88:	e5803078 	str	r3, [r0, #120]
  5b9e8c:	e5802058 	str	r2, [r0, #88]
  5b9e90:	e3a02001 	mov	r2, #1	; 0x1
  5b9e94:	e580307c 	str	r3, [r0, #124]
  5b9e98:	e5803080 	str	r3, [r0, #128]
  5b9e9c:	e5803084 	str	r3, [r0, #132]
  5b9ea0:	e5803088 	str	r3, [r0, #136]
  5b9ea4:	e580308c 	str	r3, [r0, #140]
  5b9ea8:	e5803090 	str	r3, [r0, #144]
  5b9eac:	e5803098 	str	r3, [r0, #152]
  5b9eb0:	e58030a4 	str	r3, [r0, #164]
  5b9eb4:	e58030a8 	str	r3, [r0, #168]
  5b9eb8:	e580e050 	str	lr, [r0, #80]
  5b9ebc:	e580c05c 	str	ip, [r0, #92]
  5b9ec0:	e580e038 	str	lr, [r0, #56]
  5b9ec4:	e58030ac 	str	r3, [r0, #172]
  5b9ec8:	edc07a36 	fsts	s15, [r0, #216]
  5b9ecc:	e5c030b4 	strb	r3, [r0, #180]
  5b9ed0:	edc07a34 	fsts	s15, [r0, #208]
  5b9ed4:	e5c030b6 	strb	r3, [r0, #182]
  5b9ed8:	edc07a35 	fsts	s15, [r0, #212]
  5b9edc:	e58030ec 	str	r3, [r0, #236]
  5b9ee0:	e5c030b7 	strb	r3, [r0, #183]
  5b9ee4:	e5c030bc 	strb	r3, [r0, #188]
  5b9ee8:	e58030c0 	str	r3, [r0, #192]
  5b9eec:	e5c030c4 	strb	r3, [r0, #196]
  5b9ef0:	e5c030c5 	strb	r3, [r0, #197]
  5b9ef4:	e5c030c6 	strb	r3, [r0, #198]
  5b9ef8:	e5c030cd 	strb	r3, [r0, #205]
  5b9efc:	e5c030dd 	strb	r3, [r0, #221]
  5b9f00:	e5c030df 	strb	r3, [r0, #223]
  5b9f04:	e5c030e1 	strb	r3, [r0, #225]
  5b9f08:	e59f3130 	ldr	r3, [pc, #304]	; 5ba040 <_ZN7MenuMgrC2Ev+0x244>
  5b9f0c:	e5c020e0 	strb	r2, [r0, #224]
  5b9f10:	e79f3003 	ldr	r3, [pc, r3]
  5b9f14:	e580c0e4 	str	ip, [r0, #228]
  5b9f18:	e5801100 	str	r1, [r0, #256]
  5b9f1c:	e5c020ca 	strb	r2, [r0, #202]
  5b9f20:	e5c020cb 	strb	r2, [r0, #203]
  5b9f24:	e5c020cc 	strb	r2, [r0, #204]
  5b9f28:	e58010fc 	str	r1, [r0, #252]
  5b9f2c:	e5933000 	ldr	r3, [r3]
  5b9f30:	e3530000 	cmp	r3, #0	; 0x0
  5b9f34:	0a000002 	beq	5b9f44 <_ZN7MenuMgrC2Ev+0x148>
  5b9f38:	e5d3310e 	ldrb	r3, [r3, #270]
  5b9f3c:	e3530000 	cmp	r3, #0	; 0x0
  5b9f40:	1a00003a 	bne	5ba030 <_ZN7MenuMgrC2Ev+0x234>
  5b9f44:	eef77a00 	fconsts	s15, #112
  5b9f48:	e59f20f4 	ldr	r2, [pc, #244]	; 5ba044 <_ZN7MenuMgrC2Ev+0x248>
  5b9f4c:	e3a03000 	mov	r3, #0	; 0x0
  5b9f50:	e58d3028 	str	r3, [sp, #40]
  5b9f54:	e79f2002 	ldr	r2, [pc, r2]
  5b9f58:	e58d3004 	str	r3, [sp, #4]
  5b9f5c:	e58d2018 	str	r2, [sp, #24]
  5b9f60:	e58d3008 	str	r3, [sp, #8]
  5b9f64:	e58d300c 	str	r3, [sp, #12]
  5b9f68:	e58d3010 	str	r3, [sp, #16]
  5b9f6c:	e58d3014 	str	r3, [sp, #20]
  5b9f70:	e58d301c 	str	r3, [sp, #28]
  5b9f74:	e58d3020 	str	r3, [sp, #32]
  5b9f78:	edcd7a0b 	fsts	s15, [sp, #44]
  5b9f7c:	e58d3024 	str	r3, [sp, #36]
  5b9f80:	ebf75d90 	bl	3915c8 <_Z14GetVideoDriverv>
  5b9f84:	e3a03b01 	mov	r3, #1024	; 0x400
  5b9f88:	e58d301c 	str	r3, [sp, #28]
  5b9f8c:	e58d3020 	str	r3, [sp, #32]
  5b9f90:	e58d0004 	str	r0, [sp, #4]
  5b9f94:	ebf75da5 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5b9f98:	e3500e32 	cmp	r0, #800	; 0x320
  5b9f9c:	aa00001d 	bge	5ba018 <_ZN7MenuMgrC2Ev+0x21c>
  5b9fa0:	e59d301c 	ldr	r3, [sp, #28]
  5b9fa4:	e0833fa3 	add	r3, r3, r3, lsr #31
  5b9fa8:	e1a030c3 	asr	r3, r3, #1
  5b9fac:	e58d301c 	str	r3, [sp, #28]
  5b9fb0:	ebf75d9e 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5b9fb4:	ee070a90 	fmsr	s15, r0
  5b9fb8:	eeb87ae7 	fsitos	s14, s15
  5b9fbc:	eddf7a1e 	flds	s15, [pc, #120]
  5b9fc0:	ee677a27 	fmuls	s15, s14, s15
  5b9fc4:	edcd7a0b 	fsts	s15, [sp, #44]
  5b9fc8:	e28d5004 	add	r5, sp, #4	; 0x4
  5b9fcc:	e1a00005 	mov	r0, r5
  5b9fd0:	eb0f0327 	bl	97ac74 <_ZN7gameswf10initializeERKNS_24InitializationParametersE>
  5b9fd4:	ebffe25c 	bl	5b294c <_Z15RegisterNativesv>
  5b9fd8:	ebf75d94 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5b9fdc:	ee080a10 	fmsr	s16, r0
  5b9fe0:	ebf75d8a 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  5b9fe4:	eeb88ac8 	fsitos	s16, s16
  5b9fe8:	ee070a10 	fmsr	s14, r0
  5b9fec:	eef87ac7 	fsitos	s15, s14
  5b9ff0:	e2850010 	add	r0, r5, #16	; 0x10
  5b9ff4:	eec87a27 	fdivs	s15, s16, s15
  5b9ff8:	edc47a2e 	fsts	s15, [r4, #184]
  5b9ffc:	ebf8ea6a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba000:	e2850008 	add	r0, r5, #8	; 0x8
  5ba004:	ebf8ea68 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba008:	e1a00004 	mov	r0, r4
  5ba00c:	e28dd034 	add	sp, sp, #52	; 0x34
  5ba010:	ecbd8b02 	vldmia	sp!, {d8}
  5ba014:	e8bd8030 	pop	{r4, r5, pc}
  5ba018:	ebf75d84 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5ba01c:	e3500b01 	cmp	r0, #1024	; 0x400
  5ba020:	daffffe8 	ble	5b9fc8 <_ZN7MenuMgrC2Ev+0x1cc>
  5ba024:	e59d301c 	ldr	r3, [sp, #28]
  5ba028:	e1a03083 	lsl	r3, r3, #1
  5ba02c:	eaffffde 	b	5b9fac <_ZN7MenuMgrC2Ev+0x1b0>
  5ba030:	eb002b7a 	bl	5c4e20 <_ZN7MenuMgr14InitPostEffectEv>
  5ba034:	eaffffc2 	b	5b9f44 <_ZN7MenuMgrC2Ev+0x148>
  5ba038:	00000000 	.word	0x00000000
  5ba03c:	3a800000 	.word	0x3a800000
  5ba040:	008ccf8c 	.word	0x008ccf8c
  5ba044:	008ced24 	.word	0x008ced24
