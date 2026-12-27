/* _ZN13GhettoBlasterC2Eb
 * GhettoBlaster::GhettoBlaster(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13506
 * Address: 0x004f7fac  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13506
 * Status: analysis listing
 */

004f7fac <_ZN13GhettoBlasterC2Eb>:
  4f7fac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f7fb0:	e59f5098 	ldr	r5, [pc, #152]	; 4f8050 <_ZN13GhettoBlasterC2Eb+0xa4>
  4f7fb4:	e1a04000 	mov	r4, r0
  4f7fb8:	ebfff9b6 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f7fbc:	e59f3090 	ldr	r3, [pc, #144]	; 4f8054 <_ZN13GhettoBlasterC2Eb+0xa8>
  4f7fc0:	e08f5005 	add	r5, pc, r5
  4f7fc4:	e59f108c 	ldr	r1, [pc, #140]	; 4f8058 <_ZN13GhettoBlasterC2Eb+0xac>
  4f7fc8:	e2840f42 	add	r0, r4, #264	; 0x108
  4f7fcc:	e59f2088 	ldr	r2, [pc, #136]	; 4f805c <_ZN13GhettoBlasterC2Eb+0xb0>
  4f7fd0:	e3e06000 	mvn	r6, #0	; 0x0
  4f7fd4:	e7953003 	ldr	r3, [r5, r3]
  4f7fd8:	e08f1001 	add	r1, pc, r1
  4f7fdc:	e08f2002 	add	r2, pc, r2
  4f7fe0:	e3e07000 	mvn	r7, #0	; 0x0
  4f7fe4:	e283ce16 	add	ip, r3, #352	; 0x160
  4f7fe8:	e2833008 	add	r3, r3, #8	; 0x8
  4f7fec:	e8841008 	stm	r4, {r3, ip}
  4f7ff0:	eb01177a 	bl	53dde0 <_ZN22RadioStationControllerC1EPKcS1_>
  4f7ff4:	eef77a00 	fconsts	s15, #112
  4f7ff8:	e59f1060 	ldr	r1, [pc, #96]	; 4f8060 <_ZN13GhettoBlasterC2Eb+0xb4>
  4f7ffc:	e3a0ce16 	mov	ip, #352	; 0x160
  4f8000:	e59f205c 	ldr	r2, [pc, #92]	; 4f8064 <_ZN13GhettoBlasterC2Eb+0xb8>
  4f8004:	e3a03000 	mov	r3, #0	; 0x0
  4f8008:	e1a00004 	mov	r0, r4
  4f800c:	e5c43189 	strb	r3, [r4, #393]
  4f8010:	e7951001 	ldr	r1, [r5, r1]
  4f8014:	e7952002 	ldr	r2, [r5, r2]
  4f8018:	e18460fc 	strd	r6, [r4, ip]
  4f801c:	e2811008 	add	r1, r1, #8	; 0x8
  4f8020:	e282200c 	add	r2, r2, #12	; 0xc
  4f8024:	e5841158 	str	r1, [r4, #344]
  4f8028:	e584218c 	str	r2, [r4, #396]
  4f802c:	e5843168 	str	r3, [r4, #360]
  4f8030:	edc47a61 	fsts	s15, [r4, #388]
  4f8034:	e584316c 	str	r3, [r4, #364]
  4f8038:	e5843170 	str	r3, [r4, #368]
  4f803c:	edc47a60 	fsts	s15, [r4, #384]
  4f8040:	e5843174 	str	r3, [r4, #372]
  4f8044:	e5843178 	str	r3, [r4, #376]
  4f8048:	e5c43188 	strb	r3, [r4, #392]
  4f804c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f8050:	0098d4e4 	.word	0x0098d4e4
  4f8054:	00003bd4 	.word	0x00003bd4
  4f8058:	0084bcc0 	.word	0x0084bcc0
  4f805c:	0084bcd8 	.word	0x0084bcd8
  4f8060:	00002e28 	.word	0x00002e28
  4f8064:	000041b8 	.word	0x000041b8
