/* _ZN11Application16UpdateAfterMovieEv
 * Application::UpdateAfterMovie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8421
 * Address: 0x00397cb8  Size: 0x6c0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 8421
 * Status: analysis listing
 */

00397cb8 <_ZN11Application16UpdateAfterMovieEv>:
  397cb8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  397cbc:	e59f4630 	ldr	r4, [pc, #1584]	; 3982f4 <_ZN11Application16UpdateAfterMovieEv+0x63c>
  397cc0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  397cc4:	e1a05000 	mov	r5, r0
  397cc8:	eb15b31a 	bl	904938 <_ZN3glf15GetMillisecondsEv>
  397ccc:	e59f3624 	ldr	r3, [pc, #1572]	; 3982f8 <_ZN11Application16UpdateAfterMovieEv+0x640>
  397cd0:	e08f4004 	add	r4, pc, r4
  397cd4:	e7946003 	ldr	r6, [r4, r3]
  397cd8:	e5d63000 	ldrb	r3, [r6]
  397cdc:	e3530000 	cmp	r3, #0	; 0x0
  397ce0:	1a0000ee 	bne	3980a0 <_ZN11Application16UpdateAfterMovieEv+0x3e8>
  397ce4:	ebffe411 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  397ce8:	e59f660c 	ldr	r6, [pc, #1548]	; 3982fc <_ZN11Application16UpdateAfterMovieEv+0x644>
  397cec:	e7947006 	ldr	r7, [r4, r6]
  397cf0:	e5d73000 	ldrb	r3, [r7]
  397cf4:	e3530000 	cmp	r3, #0	; 0x0
  397cf8:	e1a08000 	mov	r8, r0
  397cfc:	1a0000e2 	bne	39808c <_ZN11Application16UpdateAfterMovieEv+0x3d4>
  397d00:	e59f35f8 	ldr	r3, [pc, #1528]	; 398300 <_ZN11Application16UpdateAfterMovieEv+0x648>
  397d04:	e7947003 	ldr	r7, [r4, r3]
  397d08:	e5d73000 	ldrb	r3, [r7]
  397d0c:	e3530000 	cmp	r3, #0	; 0x0
  397d10:	0a0000e6 	beq	3980b0 <_ZN11Application16UpdateAfterMovieEv+0x3f8>
  397d14:	e59f75e8 	ldr	r7, [pc, #1512]	; 398304 <_ZN11Application16UpdateAfterMovieEv+0x64c>
  397d18:	e7943007 	ldr	r3, [r4, r7]
  397d1c:	e5d33000 	ldrb	r3, [r3]
  397d20:	e3530000 	cmp	r3, #0	; 0x0
  397d24:	1a0000d3 	bne	398078 <_ZN11Application16UpdateAfterMovieEv+0x3c0>
  397d28:	e3073b1c 	movw	r3, #31516	; 0x7b1c
  397d2c:	e1a00005 	mov	r0, r5
  397d30:	e3403001 	movt	r3, #1	; 0x1
  397d34:	e795a003 	ldr	sl, [r5, r3]
  397d38:	ebff758d 	bl	375374 <_ZNK3glf3App14GetOrientationEv>
  397d3c:	e15a0000 	cmp	sl, r0
  397d40:	0a000004 	beq	397d58 <_ZN11Application16UpdateAfterMovieEv+0xa0>
  397d44:	e1a00005 	mov	r0, r5
  397d48:	ebff7589 	bl	375374 <_ZNK3glf3App14GetOrientationEv>
  397d4c:	e1a01000 	mov	r1, r0
  397d50:	e1a00005 	mov	r0, r5
  397d54:	eb001f1f 	bl	39f9d8 <_ZN11Application20OnOrientationChangedEN3glf11OrientationE>
  397d58:	ebffe5fa 	bl	391548 <_Z10isInGLLivev>
  397d5c:	e3500000 	cmp	r0, #0	; 0x0
  397d60:	1a0000f4 	bne	398138 <_ZN11Application16UpdateAfterMovieEv+0x480>
  397d64:	e59f359c 	ldr	r3, [pc, #1436]	; 398308 <_ZN11Application16UpdateAfterMovieEv+0x650>
  397d68:	e3079af8 	movw	r9, #31480	; 0x7af8
  397d6c:	e59fa598 	ldr	sl, [pc, #1432]	; 39830c <_ZN11Application16UpdateAfterMovieEv+0x654>
  397d70:	e3409001 	movt	r9, #1	; 0x1
  397d74:	e7943003 	ldr	r3, [r4, r3]
  397d78:	e5d32000 	ldrb	r2, [r3]
  397d7c:	e3520000 	cmp	r2, #0	; 0x0
  397d80:	15c30000 	strbne	r0, [r3]
  397d84:	13a02001 	movne	r2, #1	; 0x1
  397d88:	1794300a 	ldrne	r3, [r4, sl]
  397d8c:	15c32000 	strbne	r2, [r3]
  397d90:	e7d53009 	ldrb	r3, [r5, r9]
  397d94:	e3530000 	cmp	r3, #0	; 0x0
  397d98:	1a0000c7 	bne	3980bc <_ZN11Application16UpdateAfterMovieEv+0x404>
  397d9c:	ebffd133 	bl	38c270 <_Z15UpdateMemValuesv>
  397da0:	e59f3568 	ldr	r3, [pc, #1384]	; 398310 <_ZN11Application16UpdateAfterMovieEv+0x658>
  397da4:	e7943003 	ldr	r3, [r4, r3]
  397da8:	e5930000 	ldr	r0, [r3]
  397dac:	e3500000 	cmp	r0, #0	; 0x0
  397db0:	da000000 	ble	397db8 <_ZN11Application16UpdateAfterMovieEv+0x100>
  397db4:	eb158cb0 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  397db8:	e3078abc 	movw	r8, #31420	; 0x7abc
  397dbc:	e1a00005 	mov	r0, r5
  397dc0:	e3408001 	movt	r8, #1	; 0x1
  397dc4:	ebff746f 	bl	374f88 <_ZN3glf3App6UpdateEv>
  397dc8:	e7950008 	ldr	r0, [r5, r8]
  397dcc:	e3500000 	cmp	r0, #0	; 0x0
  397dd0:	0a0000fa 	beq	3981c0 <_ZN11Application16UpdateAfterMovieEv+0x508>
  397dd4:	eb12153a 	bl	81d2c4 <_ZN6glitch7IDevice3runEv>
  397dd8:	e1a00005 	mov	r0, r5
  397ddc:	eb000461 	bl	398f68 <_ZN11Application10UpdateKeysEv>
  397de0:	e3073abc 	movw	r3, #31420	; 0x7abc
  397de4:	e3403001 	movt	r3, #1	; 0x1
  397de8:	e307bb4c 	movw	fp, #31564	; 0x7b4c
  397dec:	e340b001 	movt	fp, #1	; 0x1
  397df0:	e7953003 	ldr	r3, [r5, r3]
  397df4:	e593801c 	ldr	r8, [r3, #28]
  397df8:	e1a00008 	mov	r0, r8
  397dfc:	e5983000 	ldr	r3, [r8]
  397e00:	e1a0e00f 	mov	lr, pc
  397e04:	e593f00c 	ldr	pc, [r3, #12]
  397e08:	e59f3504 	ldr	r3, [pc, #1284]	; 398314 <_ZN11Application16UpdateAfterMovieEv+0x65c>
  397e0c:	e08f3003 	add	r3, pc, r3
  397e10:	e5932000 	ldr	r2, [r3]
  397e14:	e3520000 	cmp	r2, #0	; 0x0
  397e18:	05830000 	streq	r0, [r3]
  397e1c:	e3073ae4 	movw	r3, #31460	; 0x7ae4
  397e20:	e3403001 	movt	r3, #1	; 0x1
  397e24:	e1a09000 	mov	r9, r0
  397e28:	e7950003 	ldr	r0, [r5, r3]
  397e2c:	eb01784d 	bl	3f5f68 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v>
  397e30:	e3072b08 	movw	r2, #31496	; 0x7b08
  397e34:	e3402001 	movt	r2, #1	; 0x1
  397e38:	e3073b50 	movw	r3, #31568	; 0x7b50
  397e3c:	e3403001 	movt	r3, #1	; 0x1
  397e40:	e58d0004 	str	r0, [sp, #4]
  397e44:	e7952002 	ldr	r2, [r5, r2]
  397e48:	e0622009 	rsb	r2, r2, r9
  397e4c:	e785200b 	str	r2, [r5, fp]
  397e50:	e7852003 	str	r2, [r5, r3]
  397e54:	eb06bc48 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  397e58:	e59f14b8 	ldr	r1, [pc, #1208]	; 398318 <_ZN11Application16UpdateAfterMovieEv+0x660>
  397e5c:	e08f1001 	add	r1, pc, r1
  397e60:	ebff6525 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  397e64:	e3500000 	cmp	r0, #0	; 0x0
  397e68:	0a0000de 	beq	3981e8 <_ZN11Application16UpdateAfterMovieEv+0x530>
  397e6c:	e59f24a8 	ldr	r2, [pc, #1192]	; 39831c <_ZN11Application16UpdateAfterMovieEv+0x664>
  397e70:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  397e74:	e3403001 	movt	r3, #1	; 0x1
  397e78:	e794c002 	ldr	ip, [r4, r2]
  397e7c:	e59f249c 	ldr	r2, [pc, #1180]	; 398320 <_ZN11Application16UpdateAfterMovieEv+0x668>
  397e80:	e59c1000 	ldr	r1, [ip]
  397e84:	e7940002 	ldr	r0, [r4, r2]
  397e88:	e2811001 	add	r1, r1, #1	; 0x1
  397e8c:	e58c1000 	str	r1, [ip]
  397e90:	e7953003 	ldr	r3, [r5, r3]
  397e94:	ee071a10 	fmsr	s14, r1
  397e98:	e5902000 	ldr	r2, [r0]
  397e9c:	e0823003 	add	r3, r2, r3
  397ea0:	ee073a90 	fmsr	s15, r3
  397ea4:	e3530ffa 	cmp	r3, #1000	; 0x3e8
  397ea8:	e5803000 	str	r3, [r0]
  397eac:	ca000087 	bgt	3980d0 <_ZN11Application16UpdateAfterMovieEv+0x418>
  397eb0:	e59f346c 	ldr	r3, [pc, #1132]	; 398324 <_ZN11Application16UpdateAfterMovieEv+0x66c>
  397eb4:	e7943003 	ldr	r3, [r4, r3]
  397eb8:	e5931000 	ldr	r1, [r3]
  397ebc:	e3510000 	cmp	r1, #0	; 0x0
  397ec0:	da0000ee 	ble	398280 <_ZN11Application16UpdateAfterMovieEv+0x5c8>
  397ec4:	e3a00ffa 	mov	r0, #1000	; 0x3e8
  397ec8:	ebffa598 	bl	381530 <__aeabi_idiv>
  397ecc:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  397ed0:	e3403001 	movt	r3, #1	; 0x1
  397ed4:	e7953003 	ldr	r3, [r5, r3]
  397ed8:	e1500003 	cmp	r0, r3
  397edc:	ca0000b4 	bgt	3981b4 <_ZN11Application16UpdateAfterMovieEv+0x4fc>
  397ee0:	e59f3440 	ldr	r3, [pc, #1088]	; 398328 <_ZN11Application16UpdateAfterMovieEv+0x670>
  397ee4:	e7943003 	ldr	r3, [r4, r3]
  397ee8:	e5931000 	ldr	r1, [r3]
  397eec:	e3510000 	cmp	r1, #0	; 0x0
  397ef0:	da0000ab 	ble	3981a4 <_ZN11Application16UpdateAfterMovieEv+0x4ec>
  397ef4:	e3a00ffa 	mov	r0, #1000	; 0x3e8
  397ef8:	ebffa58c 	bl	381530 <__aeabi_idiv>
  397efc:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  397f00:	e3403001 	movt	r3, #1	; 0x1
  397f04:	e1a01000 	mov	r1, r0
  397f08:	e7850003 	str	r0, [r5, r3]
  397f0c:	e59fb418 	ldr	fp, [pc, #1048]	; 39832c <_ZN11Application16UpdateAfterMovieEv+0x674>
  397f10:	e1a00005 	mov	r0, r5
  397f14:	ebfffdae 	bl	3975d4 <_ZN11Application7_UpdateEi>
  397f18:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  397f1c:	e3403001 	movt	r3, #1	; 0x1
  397f20:	e794200b 	ldr	r2, [r4, fp]
  397f24:	e7951003 	ldr	r1, [r5, r3]
  397f28:	e5923000 	ldr	r3, [r2]
  397f2c:	e3530000 	cmp	r3, #0	; 0x0
  397f30:	0a000007 	beq	397f54 <_ZN11Application16UpdateAfterMovieEv+0x29c>
  397f34:	e0833001 	add	r3, r3, r1
  397f38:	e5823000 	str	r3, [r2]
  397f3c:	e3530efa 	cmp	r3, #4000	; 0xfa0
  397f40:	c3a01000 	movgt	r1, #0	; 0x0
  397f44:	c5821000 	strgt	r1, [r2]
  397f48:	c7943007 	ldrgt	r3, [r4, r7]
  397f4c:	c3a02001 	movgt	r2, #1	; 0x1
  397f50:	c5c32000 	strbgt	r2, [r3]
  397f54:	e3073ae4 	movw	r3, #31460	; 0x7ae4
  397f58:	e3403001 	movt	r3, #1	; 0x1
  397f5c:	e7950003 	ldr	r0, [r5, r3]
  397f60:	eb017800 	bl	3f5f68 <_ZN12StateMachine9getStateTI9StateBaseEEPT_v>
  397f64:	e59d3004 	ldr	r3, [sp, #4]
  397f68:	e1530000 	cmp	r3, r0
  397f6c:	0a0000ab 	beq	398220 <_ZN11Application16UpdateAfterMovieEv+0x568>
  397f70:	e59f33b8 	ldr	r3, [pc, #952]	; 398330 <_ZN11Application16UpdateAfterMovieEv+0x678>
  397f74:	e7943003 	ldr	r3, [r4, r3]
  397f78:	e5d33000 	ldrb	r3, [r3]
  397f7c:	e3530000 	cmp	r3, #0	; 0x0
  397f80:	1a000084 	bne	398198 <_ZN11Application16UpdateAfterMovieEv+0x4e0>
  397f84:	e3073b08 	movw	r3, #31496	; 0x7b08
  397f88:	e1a00008 	mov	r0, r8
  397f8c:	e3403001 	movt	r3, #1	; 0x1
  397f90:	e7859003 	str	r9, [r5, r3]
  397f94:	e5983000 	ldr	r3, [r8]
  397f98:	e1a0e00f 	mov	lr, pc
  397f9c:	e593f00c 	ldr	pc, [r3, #12]
  397fa0:	e59f338c 	ldr	r3, [pc, #908]	; 398334 <_ZN11Application16UpdateAfterMovieEv+0x67c>
  397fa4:	e59f238c 	ldr	r2, [pc, #908]	; 398338 <_ZN11Application16UpdateAfterMovieEv+0x680>
  397fa8:	e08f3003 	add	r3, pc, r3
  397fac:	ed937a00 	flds	s14, [r3]
  397fb0:	e08f2002 	add	r2, pc, r2
  397fb4:	e5921000 	ldr	r1, [r2]
  397fb8:	e2811001 	add	r1, r1, #1	; 0x1
  397fbc:	e5821000 	str	r1, [r2]
  397fc0:	e0699000 	rsb	r9, r9, r0
  397fc4:	ee079a90 	fmsr	s15, r9
  397fc8:	eef87a67 	fuitos	s15, s15
  397fcc:	ee777a87 	fadds	s15, s15, s14
  397fd0:	ed9f7ac4 	flds	s14, [pc, #784]
  397fd4:	eef47ac7 	fcmpes	s15, s14
  397fd8:	edc37a00 	fsts	s15, [r3]
  397fdc:	eef1fa10 	fmstat
  397fe0:	ba00000c 	blt	398018 <_ZN11Application16UpdateAfterMovieEv+0x360>
  397fe4:	ee061a90 	fmsr	s13, r1
  397fe8:	eeb87a66 	fuitos	s14, s13
  397fec:	e59f0348 	ldr	r0, [pc, #840]	; 39833c <_ZN11Application16UpdateAfterMovieEv+0x684>
  397ff0:	e3a0c000 	mov	ip, #0	; 0x0
  397ff4:	e59f1344 	ldr	r1, [pc, #836]	; 398340 <_ZN11Application16UpdateAfterMovieEv+0x688>
  397ff8:	eddf6abb 	flds	s13, [pc, #748]
  397ffc:	e08f0000 	add	r0, pc, r0
  398000:	e582c000 	str	ip, [r2]
  398004:	e08f1001 	add	r1, pc, r1
  398008:	edc36a00 	fsts	s13, [r3]
  39800c:	e580c000 	str	ip, [r0]
  398010:	eec77a87 	fdivs	s15, s15, s14
  398014:	edc17a00 	fsts	s15, [r1]
  398018:	e7943006 	ldr	r3, [r4, r6]
  39801c:	e5d33000 	ldrb	r3, [r3]
  398020:	e3530000 	cmp	r3, #0	; 0x0
  398024:	0a000052 	beq	398174 <_ZN11Application16UpdateAfterMovieEv+0x4bc>
  398028:	e794200a 	ldr	r2, [r4, sl]
  39802c:	e3073afc 	movw	r3, #31484	; 0x7afc
  398030:	e3403001 	movt	r3, #1	; 0x1
  398034:	e3a01000 	mov	r1, #0	; 0x0
  398038:	e5c21000 	strb	r1, [r2]
  39803c:	e7950003 	ldr	r0, [r5, r3]
  398040:	e1500001 	cmp	r0, r1
  398044:	0a000003 	beq	398058 <_ZN11Application16UpdateAfterMovieEv+0x3a0>
  398048:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  39804c:	e3403001 	movt	r3, #1	; 0x1
  398050:	e7951003 	ldr	r1, [r5, r3]
  398054:	eb06afe9 	bl	544000 <_ZN14InGameAppStore6UpdateEi>
  398058:	eb2262f0 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  39805c:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  398060:	e3403001 	movt	r3, #1	; 0x1
  398064:	e7951003 	ldr	r1, [r5, r3]
  398068:	eb226941 	bl	c32574 <_ZN4glot15TrackingManager6UpdateEi>
  39806c:	e28dd00c 	add	sp, sp, #12	; 0xc
  398070:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  398074:	ea15b22f 	b	904938 <_ZN3glf15GetMillisecondsEv>
  398078:	ebff74af 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  39807c:	ebff74b3 	bl	375350 <_ZN3glf3App11GetEventMgrEv>
  398080:	e28dd00c 	add	sp, sp, #12	; 0xc
  398084:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  398088:	ea15a5ca 	b	9017b8 <_ZN3glf12EventManager14DispatchEventsEv>
  39808c:	ebffe532 	bl	39155c <_Z8paintIGPv>
  398090:	e3500000 	cmp	r0, #0	; 0x0
  398094:	1a00002c 	bne	39814c <_ZN11Application16UpdateAfterMovieEv+0x494>
  398098:	e28dd00c 	add	sp, sp, #12	; 0xc
  39809c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3980a0:	ebffe531 	bl	39156c <_Z17SendAppleUserInfov>
  3980a4:	e3a03000 	mov	r3, #0	; 0x0
  3980a8:	e5c63000 	strb	r3, [r6]
  3980ac:	eaffff0c 	b	397ce4 <_ZN11Application16UpdateAfterMovieEv+0x2c>
  3980b0:	ebffe52b 	bl	391564 <_Z10releaseIGPv>
  3980b4:	e5c70000 	strb	r0, [r7]
  3980b8:	eaffff15 	b	397d14 <_ZN11Application16UpdateAfterMovieEv+0x5c>
  3980bc:	e1a00008 	mov	r0, r8
  3980c0:	eb06a4c0 	bl	5413c8 <_ZN12SoundManager15resumeAllSoundsEv>
  3980c4:	e3a03000 	mov	r3, #0	; 0x0
  3980c8:	e7c53009 	strb	r3, [r5, r9]
  3980cc:	eaffff32 	b	397d9c <_ZN11Application16UpdateAfterMovieEv+0xe4>
  3980d0:	e59f226c 	ldr	r2, [pc, #620]	; 398344 <_ZN11Application16UpdateAfterMovieEv+0x68c>
  3980d4:	eeb87ac7 	fsitos	s14, s14
  3980d8:	e3a03000 	mov	r3, #0	; 0x0
  3980dc:	e58c3000 	str	r3, [ip]
  3980e0:	e5803000 	str	r3, [r0]
  3980e4:	e7941002 	ldr	r1, [r4, r2]
  3980e8:	edd16a00 	flds	s13, [r1]
  3980ec:	e59f2254 	ldr	r2, [pc, #596]	; 398348 <_ZN11Application16UpdateAfterMovieEv+0x690>
  3980f0:	e5813000 	str	r3, [r1]
  3980f4:	e7942002 	ldr	r2, [r4, r2]
  3980f8:	eef86ae6 	fsitos	s13, s13
  3980fc:	ed926a00 	flds	s12, [r2]
  398100:	e5823000 	str	r3, [r2]
  398104:	e59f3240 	ldr	r3, [pc, #576]	; 39834c <_ZN11Application16UpdateAfterMovieEv+0x694>
  398108:	e59f2240 	ldr	r2, [pc, #576]	; 398350 <_ZN11Application16UpdateAfterMovieEv+0x698>
  39810c:	eeb86ac6 	fsitos	s12, s12
  398110:	e7943003 	ldr	r3, [r4, r3]
  398114:	e7942002 	ldr	r2, [r4, r2]
  398118:	eec66a87 	fdivs	s13, s13, s14
  39811c:	ee866a07 	fdivs	s12, s12, s14
  398120:	eef87ae7 	fsitos	s15, s15
  398124:	ee867a27 	fdivs	s14, s12, s15
  398128:	eec67aa7 	fdivs	s15, s13, s15
  39812c:	ed827a00 	fsts	s14, [r2]
  398130:	edc37a00 	fsts	s15, [r3]
  398134:	eaffff5d 	b	397eb0 <_ZN11Application16UpdateAfterMovieEv+0x1f8>
  398138:	e3073af8 	movw	r3, #31480	; 0x7af8
  39813c:	e3a02001 	mov	r2, #1	; 0x1
  398140:	e3403001 	movt	r3, #1	; 0x1
  398144:	e7c52003 	strb	r2, [r5, r3]
  398148:	eaffffd2 	b	398098 <_ZN11Application16UpdateAfterMovieEv+0x3e0>
  39814c:	e3a03000 	mov	r3, #0	; 0x0
  398150:	e5c73000 	strb	r3, [r7]
  398154:	ebffe502 	bl	391564 <_Z10releaseIGPv>
  398158:	e59f31a0 	ldr	r3, [pc, #416]	; 398300 <_ZN11Application16UpdateAfterMovieEv+0x648>
  39815c:	e7943003 	ldr	r3, [r4, r3]
  398160:	e5c30000 	strb	r0, [r3]
  398164:	e1a00008 	mov	r0, r8
  398168:	e28dd00c 	add	sp, sp, #12	; 0xc
  39816c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  398170:	ea06a494 	b	5413c8 <_ZN12SoundManager15resumeAllSoundsEv>
  398174:	ebffe4f3 	bl	391548 <_Z10isInGLLivev>
  398178:	e3500000 	cmp	r0, #0	; 0x0
  39817c:	1affffa9 	bne	398028 <_ZN11Application16UpdateAfterMovieEv+0x370>
  398180:	eb00852a 	bl	3b9630 <_ZN9GS3DStuff21GetCurrentOrientationEv>
  398184:	e3500003 	cmp	r0, #3	; 0x3
  398188:	13a00000 	movne	r0, #0	; 0x0
  39818c:	03a00001 	moveq	r0, #1	; 0x1
  398190:	ebffe4f7 	bl	391574 <_Z20setPromptOrientationb>
  398194:	eaffffa3 	b	398028 <_ZN11Application16UpdateAfterMovieEv+0x370>
  398198:	e3a00003 	mov	r0, #3	; 0x3
  39819c:	ebff683d 	bl	372298 <_ZN3glf22AndroidSetNoSwapFramesEi>
  3981a0:	eaffff77 	b	397f84 <_ZN11Application16UpdateAfterMovieEv+0x2cc>
  3981a4:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  3981a8:	e3403001 	movt	r3, #1	; 0x1
  3981ac:	e7951003 	ldr	r1, [r5, r3]
  3981b0:	eaffff55 	b	397f0c <_ZN11Application16UpdateAfterMovieEv+0x254>
  3981b4:	e0630000 	rsb	r0, r3, r0
  3981b8:	eb158baf 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  3981bc:	eaffff47 	b	397ee0 <_ZN11Application16UpdateAfterMovieEv+0x228>
  3981c0:	e59f018c 	ldr	r0, [pc, #396]	; 398354 <_ZN11Application16UpdateAfterMovieEv+0x69c>
  3981c4:	e3a010a6 	mov	r1, #166	; 0xa6
  3981c8:	e59f2188 	ldr	r2, [pc, #392]	; 398358 <_ZN11Application16UpdateAfterMovieEv+0x6a0>
  3981cc:	e59f3188 	ldr	r3, [pc, #392]	; 39835c <_ZN11Application16UpdateAfterMovieEv+0x6a4>
  3981d0:	e08f0000 	add	r0, pc, r0
  3981d4:	e08f2002 	add	r2, pc, r2
  3981d8:	e08f3003 	add	r3, pc, r3
  3981dc:	ebff6467 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3981e0:	e7950008 	ldr	r0, [r5, r8]
  3981e4:	eafffefa 	b	397dd4 <_ZN11Application16UpdateAfterMovieEv+0x11c>
  3981e8:	eb06bb63 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3981ec:	e59f116c 	ldr	r1, [pc, #364]	; 398360 <_ZN11Application16UpdateAfterMovieEv+0x6a8>
  3981f0:	e08f1001 	add	r1, pc, r1
  3981f4:	ebff6440 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3981f8:	e3500000 	cmp	r0, #0	; 0x0
  3981fc:	1affff1a 	bne	397e6c <_ZN11Application16UpdateAfterMovieEv+0x1b4>
  398200:	eb06bb5d 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  398204:	e59f1158 	ldr	r1, [pc, #344]	; 398364 <_ZN11Application16UpdateAfterMovieEv+0x6ac>
  398208:	e08f1001 	add	r1, pc, r1
  39820c:	ebff643a 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  398210:	e3500000 	cmp	r0, #0	; 0x0
  398214:	0795100b 	ldreq	r1, [r5, fp]
  398218:	1affff13 	bne	397e6c <_ZN11Application16UpdateAfterMovieEv+0x1b4>
  39821c:	eaffff3a 	b	397f0c <_ZN11Application16UpdateAfterMovieEv+0x254>
  398220:	eb06bb55 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  398224:	e59f113c 	ldr	r1, [pc, #316]	; 398368 <_ZN11Application16UpdateAfterMovieEv+0x6b0>
  398228:	e08f1001 	add	r1, pc, r1
  39822c:	ebff6432 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  398230:	e3500000 	cmp	r0, #0	; 0x0
  398234:	0a00001c 	beq	3982ac <_ZN11Application16UpdateAfterMovieEv+0x5f4>
  398238:	e794300b 	ldr	r3, [r4, fp]
  39823c:	e5933000 	ldr	r3, [r3]
  398240:	e3530000 	cmp	r3, #0	; 0x0
  398244:	1a000001 	bne	398250 <_ZN11Application16UpdateAfterMovieEv+0x598>
  398248:	e1a00005 	mov	r0, r5
  39824c:	ebfff8ba 	bl	39653c <_ZN11Application5_DrawEv>
  398250:	e59f3114 	ldr	r3, [pc, #276]	; 39836c <_ZN11Application16UpdateAfterMovieEv+0x6b4>
  398254:	e7943003 	ldr	r3, [r4, r3]
  398258:	edd37a00 	flds	s15, [r3]
  39825c:	eef57ac0 	fcmpezs	s15
  398260:	eef1fa10 	fmstat
  398264:	daffff46 	ble	397f84 <_ZN11Application16UpdateAfterMovieEv+0x2cc>
  398268:	ed9f7a20 	flds	s14, [pc, #128]
  39826c:	eec77a27 	fdivs	s15, s14, s15
  398270:	eefc7ae7 	ftouizs	s15, s15
  398274:	ee170a90 	fmrs	r0, s15
  398278:	eb158b7f 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  39827c:	eaffff40 	b	397f84 <_ZN11Application16UpdateAfterMovieEv+0x2cc>
  398280:	ebffe266 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  398284:	eb070bc3 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  398288:	e3500000 	cmp	r0, #0	; 0x0
  39828c:	1affff13 	bne	397ee0 <_ZN11Application16UpdateAfterMovieEv+0x228>
  398290:	e3073b4c 	movw	r3, #31564	; 0x7b4c
  398294:	e3403001 	movt	r3, #1	; 0x1
  398298:	e7952003 	ldr	r2, [r5, r3]
  39829c:	e3520032 	cmp	r2, #50	; 0x32
  3982a0:	a3a02032 	movge	r2, #50	; 0x32
  3982a4:	e7852003 	str	r2, [r5, r3]
  3982a8:	eaffff0c 	b	397ee0 <_ZN11Application16UpdateAfterMovieEv+0x228>
  3982ac:	eb06bb32 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3982b0:	e59f10b8 	ldr	r1, [pc, #184]	; 398370 <_ZN11Application16UpdateAfterMovieEv+0x6b8>
  3982b4:	e08f1001 	add	r1, pc, r1
  3982b8:	ebff640f 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3982bc:	e3500000 	cmp	r0, #0	; 0x0
  3982c0:	1affffdc 	bne	398238 <_ZN11Application16UpdateAfterMovieEv+0x580>
  3982c4:	eb06bb2c 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3982c8:	e59f10a4 	ldr	r1, [pc, #164]	; 398374 <_ZN11Application16UpdateAfterMovieEv+0x6bc>
  3982cc:	e08f1001 	add	r1, pc, r1
  3982d0:	ebff6409 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3982d4:	e3500000 	cmp	r0, #0	; 0x0
  3982d8:	1affffd6 	bne	398238 <_ZN11Application16UpdateAfterMovieEv+0x580>
  3982dc:	e1a00005 	mov	r0, r5
  3982e0:	ebfff895 	bl	39653c <_ZN11Application5_DrawEv>
  3982e4:	eaffff26 	b	397f84 <_ZN11Application16UpdateAfterMovieEv+0x2cc>
  3982e8:	44bb8000 	.word	0x44bb8000
  3982ec:	00000000 	.word	0x00000000
  3982f0:	447a0000 	.word	0x447a0000
  3982f4:	00aed7d4 	.word	0x00aed7d4
  3982f8:	000011bc 	.word	0x000011bc
  3982fc:	000024bc 	.word	0x000024bc
  398300:	00000a9c 	.word	0x00000a9c
  398304:	00001dfc 	.word	0x00001dfc
  398308:	000015e4 	.word	0x000015e4
  39830c:	00002bb8 	.word	0x00002bb8
  398310:	00003278 	.word	0x00003278
  398314:	00b063c4 	.word	0x00b063c4
  398318:	009925d0 	.word	0x009925d0
  39831c:	00003ef8 	.word	0x00003ef8
  398320:	00003b34 	.word	0x00003b34
  398324:	0000458c 	.word	0x0000458c
  398328:	00002588 	.word	0x00002588
  39832c:	000013a0 	.word	0x000013a0
  398330:	00001a24 	.word	0x00001a24
  398334:	00b06230 	.word	0x00b06230
  398338:	00b0622c 	.word	0x00b0622c
  39833c:	00b061d4 	.word	0x00b061d4
  398340:	00b061d0 	.word	0x00b061d0
  398344:	000038c8 	.word	0x000038c8
  398348:	00003184 	.word	0x00003184
  39834c:	000015f4 	.word	0x000015f4
  398350:	00000f7c 	.word	0x00000f7c
  398354:	00991bc4 	.word	0x00991bc4
  398358:	0099e1d4 	.word	0x0099e1d4
  39835c:	00991bf8 	.word	0x00991bf8
  398360:	00992248 	.word	0x00992248
  398364:	0099223c 	.word	0x0099223c
  398368:	00992204 	.word	0x00992204
  39836c:	00003844 	.word	0x00003844
  398370:	00992184 	.word	0x00992184
  398374:	00992178 	.word	0x00992178
