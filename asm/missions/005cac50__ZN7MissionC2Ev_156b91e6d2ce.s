/* _ZN7MissionC2Ev
 * Mission::Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24650
 * Address: 0x005cac50  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 24650
 * Status: analysis listing
 */

005cac50 <_ZN7MissionC2Ev>:
  5cac50:	e59f3168 	ldr	r3, [pc, #360]	; 5cadc0 <_ZN7MissionC2Ev+0x170>
  5cac54:	e3a01001 	mov	r1, #1	; 0x1
  5cac58:	e59f2164 	ldr	r2, [pc, #356]	; 5cadc4 <_ZN7MissionC2Ev+0x174>
  5cac5c:	e08f3003 	add	r3, pc, r3
  5cac60:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5cac64:	e7932002 	ldr	r2, [r3, r2]
  5cac68:	e1a04000 	mov	r4, r0
  5cac6c:	e3a05000 	mov	r5, #0	; 0x0
  5cac70:	e5801020 	str	r1, [r0, #32]
  5cac74:	e3e06000 	mvn	r6, #0	; 0x0
  5cac78:	e580501c 	str	r5, [r0, #28]
  5cac7c:	e24dd024 	sub	sp, sp, #36	; 0x24
  5cac80:	e580502c 	str	r5, [r0, #44]
  5cac84:	e2822008 	add	r2, r2, #8	; 0x8
  5cac88:	e5846014 	str	r6, [r4, #20]
  5cac8c:	e2800044 	add	r0, r0, #68	; 0x44
  5cac90:	e5842000 	str	r2, [r4]
  5cac94:	e5846018 	str	r6, [r4, #24]
  5cac98:	e5846024 	str	r6, [r4, #36]
  5cac9c:	e5846028 	str	r6, [r4, #40]
  5caca0:	e5845030 	str	r5, [r4, #48]
  5caca4:	e5845034 	str	r5, [r4, #52]
  5caca8:	e5845038 	str	r5, [r4, #56]
  5cacac:	e584503c 	str	r5, [r4, #60]
  5cacb0:	e5c45040 	strb	r5, [r4, #64]
  5cacb4:	eb007187 	bl	5e72d8 <_ZN10AnimObjectC1Ev>
  5cacb8:	e59fe108 	ldr	lr, [pc, #264]	; 5cadc8 <_ZN7MissionC2Ev+0x178>
  5cacbc:	e28dc004 	add	ip, sp, #4	; 0x4
  5cacc0:	e58460a8 	str	r6, [r4, #168]
  5cacc4:	e08fe00e 	add	lr, pc, lr
  5cacc8:	e5845070 	str	r5, [r4, #112]
  5caccc:	e5845074 	str	r5, [r4, #116]
  5cacd0:	eddf7a39 	flds	s15, [pc, #228]
  5cacd4:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5cacd8:	edc47a30 	fsts	s15, [r4, #192]
  5cacdc:	e5845078 	str	r5, [r4, #120]
  5cace0:	edc47a2f 	fsts	s15, [r4, #188]
  5cace4:	e584507c 	str	r5, [r4, #124]
  5cace8:	e5845080 	str	r5, [r4, #128]
  5cacec:	e58450a4 	str	r5, [r4, #164]
  5cacf0:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5cacf4:	e58450ac 	str	r5, [r4, #172]
  5cacf8:	e89e0007 	ldm	lr, {r0, r1, r2}
  5cacfc:	e5c450b0 	strb	r5, [r4, #176]
  5cad00:	e5c450b1 	strb	r5, [r4, #177]
  5cad04:	e58450b8 	str	r5, [r4, #184]
  5cad08:	e5c450c5 	strb	r5, [r4, #197]
  5cad0c:	e5c450c6 	strb	r5, [r4, #198]
  5cad10:	e88c0007 	stm	ip, {r0, r1, r2}
  5cad14:	ebf699f3 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5cad18:	e3021493 	movw	r1, #9363	; 0x2493
  5cad1c:	e3491249 	movt	r1, #37449	; 0x9249
  5cad20:	e594602c 	ldr	r6, [r4, #44]
  5cad24:	e594c034 	ldr	ip, [r4, #52]
  5cad28:	e58450e4 	str	r5, [r4, #228]
  5cad2c:	e5845084 	str	r5, [r4, #132]
  5cad30:	e5845088 	str	r5, [r4, #136]
  5cad34:	e584508c 	str	r5, [r4, #140]
  5cad38:	e5845090 	str	r5, [r4, #144]
  5cad3c:	e5845094 	str	r5, [r4, #148]
  5cad40:	e5845098 	str	r5, [r4, #152]
  5cad44:	e584509c 	str	r5, [r4, #156]
  5cad48:	e58450a0 	str	r5, [r4, #160]
  5cad4c:	e1a02000 	mov	r2, r0
  5cad50:	e1a03fc0 	asr	r3, r0, #31
  5cad54:	e1a00004 	mov	r0, r4
  5cad58:	e0c17291 	smull	r7, r1, r1, r2
  5cad5c:	e5947038 	ldr	r7, [r4, #56]
  5cad60:	e0811002 	add	r1, r1, r2
  5cad64:	e0631141 	rsb	r1, r3, r1, asr #2
  5cad68:	e28d3020 	add	r3, sp, #32	; 0x20
  5cad6c:	e0611181 	rsb	r1, r1, r1, lsl #3
  5cad70:	e0612002 	rsb	r2, r1, r2
  5cad74:	e0832102 	add	r2, r3, r2, lsl #2
  5cad78:	e512301c 	ldr	r3, [r2, #-28]
  5cad7c:	e58450c8 	str	r5, [r4, #200]
  5cad80:	e58450cc 	str	r5, [r4, #204]
  5cad84:	e0010397 	mul	r1, r7, r3
  5cad88:	e5843004 	str	r3, [r4, #4]
  5cad8c:	e0020396 	mul	r2, r6, r3
  5cad90:	e58450d0 	str	r5, [r4, #208]
  5cad94:	e003039c 	mul	r3, ip, r3
  5cad98:	e58450d4 	str	r5, [r4, #212]
  5cad9c:	e5841010 	str	r1, [r4, #16]
  5cada0:	e58450d8 	str	r5, [r4, #216]
  5cada4:	e5842008 	str	r2, [r4, #8]
  5cada8:	e58450dc 	str	r5, [r4, #220]
  5cadac:	e584300c 	str	r3, [r4, #12]
  5cadb0:	e58450e0 	str	r5, [r4, #224]
  5cadb4:	e28dd024 	add	sp, sp, #36	; 0x24
  5cadb8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5cadbc:	00000000 	.word	0x00000000
  5cadc0:	008ba848 	.word	0x008ba848
  5cadc4:	00003004 	.word	0x00003004
  5cadc8:	007875e0 	.word	0x007875e0
