/* _ZN7Vehicle13DoorsAndSeatsD2Ev
 * Vehicle::DoorsAndSeats::~DoorsAndSeats()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33710
 * Address: 0x00619080  Size: 0x2dc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 33710
 * Status: analysis listing
 */

00619080 <_ZN7Vehicle13DoorsAndSeatsD2Ev>:
  619080:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  619084:	e5903000 	ldr	r3, [r0]
  619088:	e59fa2c4 	ldr	sl, [pc, #708]	; 619354 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x2d4>
  61908c:	e1a08000 	mov	r8, r0
  619090:	e3530000 	cmp	r3, #0	; 0x0
  619094:	e24dd00c 	sub	sp, sp, #12	; 0xc
  619098:	e08fa00a 	add	sl, pc, sl
  61909c:	d5900004 	ldrle	r0, [r0, #4]
  6190a0:	da00006d 	ble	61925c <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1dc>
  6190a4:	e59f22ac 	ldr	r2, [pc, #684]	; 619358 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x2d8>
  6190a8:	e3a07000 	mov	r7, #0	; 0x0
  6190ac:	e5980004 	ldr	r0, [r8, #4]
  6190b0:	e58d2004 	str	r2, [sp, #4]
  6190b4:	e7906107 	ldr	r6, [r0, r7, lsl #2]
  6190b8:	e3560000 	cmp	r6, #0	; 0x0
  6190bc:	0a000063 	beq	619250 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1d0>
  6190c0:	e596503c 	ldr	r5, [r6, #60]
  6190c4:	e596b040 	ldr	fp, [r6, #64]
  6190c8:	e155000b 	cmp	r5, fp
  6190cc:	059d3004 	ldreq	r3, [sp, #4]
  6190d0:	079a4003 	ldreq	r4, [sl, r3]
  6190d4:	0a000007 	beq	6190f8 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x78>
  6190d8:	e59d2004 	ldr	r2, [sp, #4]
  6190dc:	e79a4002 	ldr	r4, [sl, r2]
  6190e0:	e4959004 	ldr	r9, [r5], #4
  6190e4:	e249900c 	sub	r9, r9, #12	; 0xc
  6190e8:	e1590004 	cmp	r9, r4
  6190ec:	1a000062 	bne	61927c <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1fc>
  6190f0:	e15b0005 	cmp	fp, r5
  6190f4:	1afffff9 	bne	6190e0 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x60>
  6190f8:	e596003c 	ldr	r0, [r6, #60]
  6190fc:	e3500000 	cmp	r0, #0	; 0x0
  619100:	0a000001 	beq	61910c <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x8c>
  619104:	e3a01000 	mov	r1, #0	; 0x0
  619108:	ebf5cc9c 	bl	38c380 <_Z10CustomFreePvi>
  61910c:	e5965030 	ldr	r5, [r6, #48]
  619110:	e5969034 	ldr	r9, [r6, #52]
  619114:	e1550009 	cmp	r5, r9
  619118:	0a000008 	beq	619140 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0xc0>
  61911c:	e5953000 	ldr	r3, [r5]
  619120:	e3a01000 	mov	r1, #0	; 0x0
  619124:	e285500c 	add	r5, r5, #12	; 0xc
  619128:	e1530001 	cmp	r3, r1
  61912c:	e1a00003 	mov	r0, r3
  619130:	0a000000 	beq	619138 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0xb8>
  619134:	ebf5cc91 	bl	38c380 <_Z10CustomFreePvi>
  619138:	e1590005 	cmp	r9, r5
  61913c:	1afffff6 	bne	61911c <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x9c>
  619140:	e5960030 	ldr	r0, [r6, #48]
  619144:	e3500000 	cmp	r0, #0	; 0x0
  619148:	0a000001 	beq	619154 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0xd4>
  61914c:	e3a01000 	mov	r1, #0	; 0x0
  619150:	ebf5cc8a 	bl	38c380 <_Z10CustomFreePvi>
  619154:	e596502c 	ldr	r5, [r6, #44]
  619158:	e245500c 	sub	r5, r5, #12	; 0xc
  61915c:	e1550004 	cmp	r5, r4
  619160:	1a00004e 	bne	6192a0 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x220>
  619164:	e5965020 	ldr	r5, [r6, #32]
  619168:	e5969024 	ldr	r9, [r6, #36]
  61916c:	e1550009 	cmp	r5, r9
  619170:	0a000008 	beq	619198 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x118>
  619174:	e5953000 	ldr	r3, [r5]
  619178:	e3a01000 	mov	r1, #0	; 0x0
  61917c:	e285500c 	add	r5, r5, #12	; 0xc
  619180:	e1530001 	cmp	r3, r1
  619184:	e1a00003 	mov	r0, r3
  619188:	0a000000 	beq	619190 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x110>
  61918c:	ebf5cc7b 	bl	38c380 <_Z10CustomFreePvi>
  619190:	e1590005 	cmp	r9, r5
  619194:	1afffff6 	bne	619174 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0xf4>
  619198:	e5960020 	ldr	r0, [r6, #32]
  61919c:	e3500000 	cmp	r0, #0	; 0x0
  6191a0:	0a000001 	beq	6191ac <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x12c>
  6191a4:	e3a01000 	mov	r1, #0	; 0x0
  6191a8:	ebf5cc74 	bl	38c380 <_Z10CustomFreePvi>
  6191ac:	e596501c 	ldr	r5, [r6, #28]
  6191b0:	e245500c 	sub	r5, r5, #12	; 0xc
  6191b4:	e1550004 	cmp	r5, r4
  6191b8:	1a000041 	bne	6192c4 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x244>
  6191bc:	e5965010 	ldr	r5, [r6, #16]
  6191c0:	e596b014 	ldr	fp, [r6, #20]
  6191c4:	e155000b 	cmp	r5, fp
  6191c8:	0a000005 	beq	6191e4 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x164>
  6191cc:	e4959004 	ldr	r9, [r5], #4
  6191d0:	e249900c 	sub	r9, r9, #12	; 0xc
  6191d4:	e1590004 	cmp	r9, r4
  6191d8:	1a000042 	bne	6192e8 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x268>
  6191dc:	e15b0005 	cmp	fp, r5
  6191e0:	1afffff9 	bne	6191cc <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x14c>
  6191e4:	e5960010 	ldr	r0, [r6, #16]
  6191e8:	e3500000 	cmp	r0, #0	; 0x0
  6191ec:	0a000001 	beq	6191f8 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x178>
  6191f0:	e3a01000 	mov	r1, #0	; 0x0
  6191f4:	ebf5cc61 	bl	38c380 <_Z10CustomFreePvi>
  6191f8:	e596500c 	ldr	r5, [r6, #12]
  6191fc:	e245500c 	sub	r5, r5, #12	; 0xc
  619200:	e1550004 	cmp	r5, r4
  619204:	1a000040 	bne	61930c <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x28c>
  619208:	e8960820 	ldm	r6, {r5, fp}
  61920c:	e155000b 	cmp	r5, fp
  619210:	0a000005 	beq	61922c <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1ac>
  619214:	e4959004 	ldr	r9, [r5], #4
  619218:	e249900c 	sub	r9, r9, #12	; 0xc
  61921c:	e1590004 	cmp	r9, r4
  619220:	1a000042 	bne	619330 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x2b0>
  619224:	e15b0005 	cmp	fp, r5
  619228:	1afffff9 	bne	619214 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x194>
  61922c:	e5960000 	ldr	r0, [r6]
  619230:	e3500000 	cmp	r0, #0	; 0x0
  619234:	0a000001 	beq	619240 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1c0>
  619238:	e3a01000 	mov	r1, #0	; 0x0
  61923c:	ebf5cc4f 	bl	38c380 <_Z10CustomFreePvi>
  619240:	e1a00006 	mov	r0, r6
  619244:	ebf5cd06 	bl	38c664 <_ZdlPv>
  619248:	e5983000 	ldr	r3, [r8]
  61924c:	e5980004 	ldr	r0, [r8, #4]
  619250:	e2877001 	add	r7, r7, #1	; 0x1
  619254:	e1570003 	cmp	r7, r3
  619258:	baffff95 	blt	6190b4 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x34>
  61925c:	e3500000 	cmp	r0, #0	; 0x0
  619260:	0a000000 	beq	619268 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1e8>
  619264:	ebf5cd00 	bl	38c66c <_ZdaPv>
  619268:	e3a03000 	mov	r3, #0	; 0x0
  61926c:	e1a00008 	mov	r0, r8
  619270:	e5883004 	str	r3, [r8, #4]
  619274:	e28dd00c 	add	sp, sp, #12	; 0xc
  619278:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61927c:	e3e01000 	mvn	r1, #0	; 0x0
  619280:	e2890008 	add	r0, r9, #8	; 0x8
  619284:	eb19ab15 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  619288:	e3500000 	cmp	r0, #0	; 0x0
  61928c:	caffff97 	bgt	6190f0 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x70>
  619290:	e1a00009 	mov	r0, r9
  619294:	e3a01000 	mov	r1, #0	; 0x0
  619298:	ebf5cc38 	bl	38c380 <_Z10CustomFreePvi>
  61929c:	eaffff93 	b	6190f0 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x70>
  6192a0:	e2850008 	add	r0, r5, #8	; 0x8
  6192a4:	e3e01000 	mvn	r1, #0	; 0x0
  6192a8:	eb19ab0c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6192ac:	e3500000 	cmp	r0, #0	; 0x0
  6192b0:	caffffab 	bgt	619164 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0xe4>
  6192b4:	e1a00005 	mov	r0, r5
  6192b8:	e3a01000 	mov	r1, #0	; 0x0
  6192bc:	ebf5cc2f 	bl	38c380 <_Z10CustomFreePvi>
  6192c0:	eaffffa7 	b	619164 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0xe4>
  6192c4:	e2850008 	add	r0, r5, #8	; 0x8
  6192c8:	e3e01000 	mvn	r1, #0	; 0x0
  6192cc:	eb19ab03 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6192d0:	e3500000 	cmp	r0, #0	; 0x0
  6192d4:	caffffb8 	bgt	6191bc <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x13c>
  6192d8:	e1a00005 	mov	r0, r5
  6192dc:	e3a01000 	mov	r1, #0	; 0x0
  6192e0:	ebf5cc26 	bl	38c380 <_Z10CustomFreePvi>
  6192e4:	eaffffb4 	b	6191bc <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x13c>
  6192e8:	e3e01000 	mvn	r1, #0	; 0x0
  6192ec:	e2890008 	add	r0, r9, #8	; 0x8
  6192f0:	eb19aafa 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  6192f4:	e3500000 	cmp	r0, #0	; 0x0
  6192f8:	caffffb7 	bgt	6191dc <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x15c>
  6192fc:	e1a00009 	mov	r0, r9
  619300:	e3a01000 	mov	r1, #0	; 0x0
  619304:	ebf5cc1d 	bl	38c380 <_Z10CustomFreePvi>
  619308:	eaffffb3 	b	6191dc <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x15c>
  61930c:	e2850008 	add	r0, r5, #8	; 0x8
  619310:	e3e01000 	mvn	r1, #0	; 0x0
  619314:	eb19aaf1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  619318:	e3500000 	cmp	r0, #0	; 0x0
  61931c:	caffffb9 	bgt	619208 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x188>
  619320:	e1a00005 	mov	r0, r5
  619324:	e3a01000 	mov	r1, #0	; 0x0
  619328:	ebf5cc14 	bl	38c380 <_Z10CustomFreePvi>
  61932c:	eaffffb5 	b	619208 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x188>
  619330:	e3e01000 	mvn	r1, #0	; 0x0
  619334:	e2890008 	add	r0, r9, #8	; 0x8
  619338:	eb19aae8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  61933c:	e3500000 	cmp	r0, #0	; 0x0
  619340:	caffffb7 	bgt	619224 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1a4>
  619344:	e1a00009 	mov	r0, r9
  619348:	e3a01000 	mov	r1, #0	; 0x0
  61934c:	ebf5cc0b 	bl	38c380 <_Z10CustomFreePvi>
  619350:	eaffffb3 	b	619224 <_ZN7Vehicle13DoorsAndSeatsD2Ev+0x1a4>
  619354:	0086c40c 	.word	0x0086c40c
  619358:	000041b8 	.word	0x000041b8
