/* _ZN7MenuMgrC1Ev
 * MenuMgr::MenuMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32603
 * Address: 0x005ba048  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32603
 * Status: analysis listing
 */

005ba048 <_ZN7MenuMgrC1Ev>:
  5ba048:	eef77a00 	fconsts	s15, #112
  5ba04c:	e3a03000 	mov	r3, #0	; 0x0
  5ba050:	e92d4030 	push	{r4, r5, lr}
  5ba054:	ed2d8b02 	vstmdb	sp!, {d8}
  5ba058:	e3e0c000 	mvn	ip, #0	; 0x0
  5ba05c:	e5803000 	str	r3, [r0]
  5ba060:	e301e024 	movw	lr, #4132	; 0x1024
  5ba064:	e5803004 	str	r3, [r0, #4]
  5ba068:	e3a02702 	mov	r2, #524288	; 0x80000
  5ba06c:	e5803008 	str	r3, [r0, #8]
  5ba070:	e28010fc 	add	r1, r0, #252	; 0xfc
  5ba074:	e5802034 	str	r2, [r0, #52]
  5ba078:	e3a02502 	mov	r2, #8388608	; 0x800000
  5ba07c:	e580300c 	str	r3, [r0, #12]
  5ba080:	e24dd034 	sub	sp, sp, #52	; 0x34
  5ba084:	e580203c 	str	r2, [r0, #60]
  5ba088:	e3012023 	movw	r2, #4131	; 0x1023
  5ba08c:	e5803064 	str	r3, [r0, #100]
  5ba090:	e1a04000 	mov	r4, r0
  5ba094:	e5802040 	str	r2, [r0, #64]
  5ba098:	edc07a18 	fsts	s15, [r0, #96]
  5ba09c:	e3a02002 	mov	r2, #2	; 0x2
  5ba0a0:	e5803068 	str	r3, [r0, #104]
  5ba0a4:	e5802044 	str	r2, [r0, #68]
  5ba0a8:	e3012021 	movw	r2, #4129	; 0x1021
  5ba0ac:	e580306c 	str	r3, [r0, #108]
  5ba0b0:	eddf7a73 	flds	s15, [pc, #460]
  5ba0b4:	e5802048 	str	r2, [r0, #72]
  5ba0b8:	e3a02807 	mov	r2, #458752	; 0x70000
  5ba0bc:	e5c03070 	strb	r3, [r0, #112]
  5ba0c0:	e580204c 	str	r2, [r0, #76]
  5ba0c4:	e30c2004 	movw	r2, #49156	; 0xc004
  5ba0c8:	e5803074 	str	r3, [r0, #116]
  5ba0cc:	e5802054 	str	r2, [r0, #84]
  5ba0d0:	e3012025 	movw	r2, #4133	; 0x1025
  5ba0d4:	e5803078 	str	r3, [r0, #120]
  5ba0d8:	e5802058 	str	r2, [r0, #88]
  5ba0dc:	e3a02001 	mov	r2, #1	; 0x1
  5ba0e0:	e580307c 	str	r3, [r0, #124]
  5ba0e4:	e5803080 	str	r3, [r0, #128]
  5ba0e8:	e5803084 	str	r3, [r0, #132]
  5ba0ec:	e5803088 	str	r3, [r0, #136]
  5ba0f0:	e580308c 	str	r3, [r0, #140]
  5ba0f4:	e5803090 	str	r3, [r0, #144]
  5ba0f8:	e5803098 	str	r3, [r0, #152]
  5ba0fc:	e58030a4 	str	r3, [r0, #164]
  5ba100:	e58030a8 	str	r3, [r0, #168]
  5ba104:	e580e050 	str	lr, [r0, #80]
  5ba108:	e580c05c 	str	ip, [r0, #92]
  5ba10c:	e580e038 	str	lr, [r0, #56]
  5ba110:	e58030ac 	str	r3, [r0, #172]
  5ba114:	edc07a36 	fsts	s15, [r0, #216]
  5ba118:	e5c030b4 	strb	r3, [r0, #180]
  5ba11c:	edc07a34 	fsts	s15, [r0, #208]
  5ba120:	e5c030b6 	strb	r3, [r0, #182]
  5ba124:	edc07a35 	fsts	s15, [r0, #212]
  5ba128:	e58030ec 	str	r3, [r0, #236]
  5ba12c:	e5c030b7 	strb	r3, [r0, #183]
  5ba130:	e5c030bc 	strb	r3, [r0, #188]
  5ba134:	e58030c0 	str	r3, [r0, #192]
  5ba138:	e5c030c4 	strb	r3, [r0, #196]
  5ba13c:	e5c030c5 	strb	r3, [r0, #197]
  5ba140:	e5c030c6 	strb	r3, [r0, #198]
  5ba144:	e5c030cd 	strb	r3, [r0, #205]
  5ba148:	e5c030dd 	strb	r3, [r0, #221]
  5ba14c:	e5c030df 	strb	r3, [r0, #223]
  5ba150:	e5c030e1 	strb	r3, [r0, #225]
  5ba154:	e59f3130 	ldr	r3, [pc, #304]	; 5ba28c <_ZN7MenuMgrC1Ev+0x244>
  5ba158:	e5c020e0 	strb	r2, [r0, #224]
  5ba15c:	e79f3003 	ldr	r3, [pc, r3]
  5ba160:	e580c0e4 	str	ip, [r0, #228]
  5ba164:	e5801100 	str	r1, [r0, #256]
  5ba168:	e5c020ca 	strb	r2, [r0, #202]
  5ba16c:	e5c020cb 	strb	r2, [r0, #203]
  5ba170:	e5c020cc 	strb	r2, [r0, #204]
  5ba174:	e58010fc 	str	r1, [r0, #252]
  5ba178:	e5933000 	ldr	r3, [r3]
  5ba17c:	e3530000 	cmp	r3, #0	; 0x0
  5ba180:	0a000002 	beq	5ba190 <_ZN7MenuMgrC1Ev+0x148>
  5ba184:	e5d3310e 	ldrb	r3, [r3, #270]
  5ba188:	e3530000 	cmp	r3, #0	; 0x0
  5ba18c:	1a00003a 	bne	5ba27c <_ZN7MenuMgrC1Ev+0x234>
  5ba190:	eef77a00 	fconsts	s15, #112
  5ba194:	e59f20f4 	ldr	r2, [pc, #244]	; 5ba290 <_ZN7MenuMgrC1Ev+0x248>
  5ba198:	e3a03000 	mov	r3, #0	; 0x0
  5ba19c:	e58d3028 	str	r3, [sp, #40]
  5ba1a0:	e79f2002 	ldr	r2, [pc, r2]
  5ba1a4:	e58d3004 	str	r3, [sp, #4]
  5ba1a8:	e58d2018 	str	r2, [sp, #24]
  5ba1ac:	e58d3008 	str	r3, [sp, #8]
  5ba1b0:	e58d300c 	str	r3, [sp, #12]
  5ba1b4:	e58d3010 	str	r3, [sp, #16]
  5ba1b8:	e58d3014 	str	r3, [sp, #20]
  5ba1bc:	e58d301c 	str	r3, [sp, #28]
  5ba1c0:	e58d3020 	str	r3, [sp, #32]
  5ba1c4:	edcd7a0b 	fsts	s15, [sp, #44]
  5ba1c8:	e58d3024 	str	r3, [sp, #36]
  5ba1cc:	ebf75cfd 	bl	3915c8 <_Z14GetVideoDriverv>
  5ba1d0:	e3a03b01 	mov	r3, #1024	; 0x400
  5ba1d4:	e58d301c 	str	r3, [sp, #28]
  5ba1d8:	e58d3020 	str	r3, [sp, #32]
  5ba1dc:	e58d0004 	str	r0, [sp, #4]
  5ba1e0:	ebf75d12 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5ba1e4:	e3500e32 	cmp	r0, #800	; 0x320
  5ba1e8:	aa00001d 	bge	5ba264 <_ZN7MenuMgrC1Ev+0x21c>
  5ba1ec:	e59d301c 	ldr	r3, [sp, #28]
  5ba1f0:	e0833fa3 	add	r3, r3, r3, lsr #31
  5ba1f4:	e1a030c3 	asr	r3, r3, #1
  5ba1f8:	e58d301c 	str	r3, [sp, #28]
  5ba1fc:	ebf75d0b 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5ba200:	ee070a90 	fmsr	s15, r0
  5ba204:	eeb87ae7 	fsitos	s14, s15
  5ba208:	eddf7a1e 	flds	s15, [pc, #120]
  5ba20c:	ee677a27 	fmuls	s15, s14, s15
  5ba210:	edcd7a0b 	fsts	s15, [sp, #44]
  5ba214:	e28d5004 	add	r5, sp, #4	; 0x4
  5ba218:	e1a00005 	mov	r0, r5
  5ba21c:	eb0f0294 	bl	97ac74 <_ZN7gameswf10initializeERKNS_24InitializationParametersE>
  5ba220:	ebffe1c9 	bl	5b294c <_Z15RegisterNativesv>
  5ba224:	ebf75d01 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5ba228:	ee080a10 	fmsr	s16, r0
  5ba22c:	ebf75cf7 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  5ba230:	eeb88ac8 	fsitos	s16, s16
  5ba234:	ee070a10 	fmsr	s14, r0
  5ba238:	eef87ac7 	fsitos	s15, s14
  5ba23c:	e2850010 	add	r0, r5, #16	; 0x10
  5ba240:	eec87a27 	fdivs	s15, s16, s15
  5ba244:	edc47a2e 	fsts	s15, [r4, #184]
  5ba248:	ebf8e9d7 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba24c:	e2850008 	add	r0, r5, #8	; 0x8
  5ba250:	ebf8e9d5 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba254:	e1a00004 	mov	r0, r4
  5ba258:	e28dd034 	add	sp, sp, #52	; 0x34
  5ba25c:	ecbd8b02 	vldmia	sp!, {d8}
  5ba260:	e8bd8030 	pop	{r4, r5, pc}
  5ba264:	ebf75cf1 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5ba268:	e3500b01 	cmp	r0, #1024	; 0x400
  5ba26c:	daffffe8 	ble	5ba214 <_ZN7MenuMgrC1Ev+0x1cc>
  5ba270:	e59d301c 	ldr	r3, [sp, #28]
  5ba274:	e1a03083 	lsl	r3, r3, #1
  5ba278:	eaffffde 	b	5ba1f8 <_ZN7MenuMgrC1Ev+0x1b0>
  5ba27c:	eb002ae7 	bl	5c4e20 <_ZN7MenuMgr14InitPostEffectEv>
  5ba280:	eaffffc2 	b	5ba190 <_ZN7MenuMgrC1Ev+0x148>
  5ba284:	00000000 	.word	0x00000000
  5ba288:	3a800000 	.word	0x3a800000
  5ba28c:	008ccd40 	.word	0x008ccd40
  5ba290:	008cead8 	.word	0x008cead8
