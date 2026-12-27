/* _ZN13GhettoBlasterC1Eb
 * GhettoBlaster::GhettoBlaster(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25086
 * Address: 0x004f8068  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25086
 * Status: analysis listing
 */

004f8068 <_ZN13GhettoBlasterC1Eb>:
  4f8068:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f806c:	e59f5098 	ldr	r5, [pc, #152]	; 4f810c <_ZN13GhettoBlasterC1Eb+0xa4>
  4f8070:	e1a04000 	mov	r4, r0
  4f8074:	ebfff987 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f8078:	e59f3090 	ldr	r3, [pc, #144]	; 4f8110 <_ZN13GhettoBlasterC1Eb+0xa8>
  4f807c:	e08f5005 	add	r5, pc, r5
  4f8080:	e59f108c 	ldr	r1, [pc, #140]	; 4f8114 <_ZN13GhettoBlasterC1Eb+0xac>
  4f8084:	e2840f42 	add	r0, r4, #264	; 0x108
  4f8088:	e59f2088 	ldr	r2, [pc, #136]	; 4f8118 <_ZN13GhettoBlasterC1Eb+0xb0>
  4f808c:	e3e06000 	mvn	r6, #0	; 0x0
  4f8090:	e7953003 	ldr	r3, [r5, r3]
  4f8094:	e08f1001 	add	r1, pc, r1
  4f8098:	e08f2002 	add	r2, pc, r2
  4f809c:	e3e07000 	mvn	r7, #0	; 0x0
  4f80a0:	e283ce16 	add	ip, r3, #352	; 0x160
  4f80a4:	e2833008 	add	r3, r3, #8	; 0x8
  4f80a8:	e8841008 	stm	r4, {r3, ip}
  4f80ac:	eb01174b 	bl	53dde0 <_ZN22RadioStationControllerC1EPKcS1_>
  4f80b0:	eef77a00 	fconsts	s15, #112
  4f80b4:	e59f1060 	ldr	r1, [pc, #96]	; 4f811c <_ZN13GhettoBlasterC1Eb+0xb4>
  4f80b8:	e3a0ce16 	mov	ip, #352	; 0x160
  4f80bc:	e59f205c 	ldr	r2, [pc, #92]	; 4f8120 <_ZN13GhettoBlasterC1Eb+0xb8>
  4f80c0:	e3a03000 	mov	r3, #0	; 0x0
  4f80c4:	e1a00004 	mov	r0, r4
  4f80c8:	e5c43189 	strb	r3, [r4, #393]
  4f80cc:	e7951001 	ldr	r1, [r5, r1]
  4f80d0:	e7952002 	ldr	r2, [r5, r2]
  4f80d4:	e18460fc 	strd	r6, [r4, ip]
  4f80d8:	e2811008 	add	r1, r1, #8	; 0x8
  4f80dc:	e282200c 	add	r2, r2, #12	; 0xc
  4f80e0:	e5841158 	str	r1, [r4, #344]
  4f80e4:	e584218c 	str	r2, [r4, #396]
  4f80e8:	e5843168 	str	r3, [r4, #360]
  4f80ec:	edc47a61 	fsts	s15, [r4, #388]
  4f80f0:	e584316c 	str	r3, [r4, #364]
  4f80f4:	e5843170 	str	r3, [r4, #368]
  4f80f8:	edc47a60 	fsts	s15, [r4, #384]
  4f80fc:	e5843174 	str	r3, [r4, #372]
  4f8100:	e5843178 	str	r3, [r4, #376]
  4f8104:	e5c43188 	strb	r3, [r4, #392]
  4f8108:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f810c:	0098d428 	.word	0x0098d428
  4f8110:	00003bd4 	.word	0x00003bd4
  4f8114:	0084bc04 	.word	0x0084bc04
  4f8118:	0084bc1c 	.word	0x0084bc1c
  4f811c:	00002e28 	.word	0x00002e28
  4f8120:	000041b8 	.word	0x000041b8
