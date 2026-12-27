/* _ZN7MissionC1Ev
 * Mission::Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29985
 * Address: 0x005cadcc  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 29985
 * Status: analysis listing
 */

005cadcc <_ZN7MissionC1Ev>:
  5cadcc:	e59f3168 	ldr	r3, [pc, #360]	; 5caf3c <_ZN7MissionC1Ev+0x170>
  5cadd0:	e3a01001 	mov	r1, #1	; 0x1
  5cadd4:	e59f2164 	ldr	r2, [pc, #356]	; 5caf40 <_ZN7MissionC1Ev+0x174>
  5cadd8:	e08f3003 	add	r3, pc, r3
  5caddc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5cade0:	e7932002 	ldr	r2, [r3, r2]
  5cade4:	e1a04000 	mov	r4, r0
  5cade8:	e3a05000 	mov	r5, #0	; 0x0
  5cadec:	e5801020 	str	r1, [r0, #32]
  5cadf0:	e3e06000 	mvn	r6, #0	; 0x0
  5cadf4:	e580501c 	str	r5, [r0, #28]
  5cadf8:	e24dd024 	sub	sp, sp, #36	; 0x24
  5cadfc:	e580502c 	str	r5, [r0, #44]
  5cae00:	e2822008 	add	r2, r2, #8	; 0x8
  5cae04:	e5846014 	str	r6, [r4, #20]
  5cae08:	e2800044 	add	r0, r0, #68	; 0x44
  5cae0c:	e5842000 	str	r2, [r4]
  5cae10:	e5846018 	str	r6, [r4, #24]
  5cae14:	e5846024 	str	r6, [r4, #36]
  5cae18:	e5846028 	str	r6, [r4, #40]
  5cae1c:	e5845030 	str	r5, [r4, #48]
  5cae20:	e5845034 	str	r5, [r4, #52]
  5cae24:	e5845038 	str	r5, [r4, #56]
  5cae28:	e584503c 	str	r5, [r4, #60]
  5cae2c:	e5c45040 	strb	r5, [r4, #64]
  5cae30:	eb007128 	bl	5e72d8 <_ZN10AnimObjectC1Ev>
  5cae34:	e59fe108 	ldr	lr, [pc, #264]	; 5caf44 <_ZN7MissionC1Ev+0x178>
  5cae38:	e28dc004 	add	ip, sp, #4	; 0x4
  5cae3c:	e58460a8 	str	r6, [r4, #168]
  5cae40:	e08fe00e 	add	lr, pc, lr
  5cae44:	e5845070 	str	r5, [r4, #112]
  5cae48:	e5845074 	str	r5, [r4, #116]
  5cae4c:	eddf7a39 	flds	s15, [pc, #228]
  5cae50:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5cae54:	edc47a30 	fsts	s15, [r4, #192]
  5cae58:	e5845078 	str	r5, [r4, #120]
  5cae5c:	edc47a2f 	fsts	s15, [r4, #188]
  5cae60:	e584507c 	str	r5, [r4, #124]
  5cae64:	e5845080 	str	r5, [r4, #128]
  5cae68:	e58450a4 	str	r5, [r4, #164]
  5cae6c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5cae70:	e58450ac 	str	r5, [r4, #172]
  5cae74:	e89e0007 	ldm	lr, {r0, r1, r2}
  5cae78:	e5c450b0 	strb	r5, [r4, #176]
  5cae7c:	e5c450b1 	strb	r5, [r4, #177]
  5cae80:	e58450b8 	str	r5, [r4, #184]
  5cae84:	e5c450c5 	strb	r5, [r4, #197]
  5cae88:	e5c450c6 	strb	r5, [r4, #198]
  5cae8c:	e88c0007 	stm	ip, {r0, r1, r2}
  5cae90:	ebf69994 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5cae94:	e3021493 	movw	r1, #9363	; 0x2493
  5cae98:	e3491249 	movt	r1, #37449	; 0x9249
  5cae9c:	e594602c 	ldr	r6, [r4, #44]
  5caea0:	e594c034 	ldr	ip, [r4, #52]
  5caea4:	e58450e4 	str	r5, [r4, #228]
  5caea8:	e5845084 	str	r5, [r4, #132]
  5caeac:	e5845088 	str	r5, [r4, #136]
  5caeb0:	e584508c 	str	r5, [r4, #140]
  5caeb4:	e5845090 	str	r5, [r4, #144]
  5caeb8:	e5845094 	str	r5, [r4, #148]
  5caebc:	e5845098 	str	r5, [r4, #152]
  5caec0:	e584509c 	str	r5, [r4, #156]
  5caec4:	e58450a0 	str	r5, [r4, #160]
  5caec8:	e1a02000 	mov	r2, r0
  5caecc:	e1a03fc0 	asr	r3, r0, #31
  5caed0:	e1a00004 	mov	r0, r4
  5caed4:	e0c17291 	smull	r7, r1, r1, r2
  5caed8:	e5947038 	ldr	r7, [r4, #56]
  5caedc:	e0811002 	add	r1, r1, r2
  5caee0:	e0631141 	rsb	r1, r3, r1, asr #2
  5caee4:	e28d3020 	add	r3, sp, #32	; 0x20
  5caee8:	e0611181 	rsb	r1, r1, r1, lsl #3
  5caeec:	e0612002 	rsb	r2, r1, r2
  5caef0:	e0832102 	add	r2, r3, r2, lsl #2
  5caef4:	e512301c 	ldr	r3, [r2, #-28]
  5caef8:	e58450c8 	str	r5, [r4, #200]
  5caefc:	e58450cc 	str	r5, [r4, #204]
  5caf00:	e0010397 	mul	r1, r7, r3
  5caf04:	e5843004 	str	r3, [r4, #4]
  5caf08:	e0020396 	mul	r2, r6, r3
  5caf0c:	e58450d0 	str	r5, [r4, #208]
  5caf10:	e003039c 	mul	r3, ip, r3
  5caf14:	e58450d4 	str	r5, [r4, #212]
  5caf18:	e5841010 	str	r1, [r4, #16]
  5caf1c:	e58450d8 	str	r5, [r4, #216]
  5caf20:	e5842008 	str	r2, [r4, #8]
  5caf24:	e58450dc 	str	r5, [r4, #220]
  5caf28:	e584300c 	str	r3, [r4, #12]
  5caf2c:	e58450e0 	str	r5, [r4, #224]
  5caf30:	e28dd024 	add	sp, sp, #36	; 0x24
  5caf34:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5caf38:	00000000 	.word	0x00000000
  5caf3c:	008ba6cc 	.word	0x008ba6cc
  5caf40:	00003004 	.word	0x00003004
  5caf44:	00787464 	.word	0x00787464
