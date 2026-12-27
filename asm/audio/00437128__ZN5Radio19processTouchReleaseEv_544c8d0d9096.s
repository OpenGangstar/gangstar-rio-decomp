/* _ZN5Radio19processTouchReleaseEv
 * Radio::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4293
 * Address: 0x00437128  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4293
 * Status: analysis listing
 */

00437128 <_ZN5Radio19processTouchReleaseEv>:
  437128:	e92d4010 	push	{r4, lr}
  43712c:	e59030c0 	ldr	r3, [r0, #192]
  437130:	e1a04000 	mov	r4, r0
  437134:	e3130004 	tst	r3, #4	; 0x4
  437138:	0a000024 	beq	4371d0 <_ZN5Radio19processTouchReleaseEv+0xa8>
  43713c:	e3130008 	tst	r3, #8	; 0x8
  437140:	0a00000d 	beq	43717c <_ZN5Radio19processTouchReleaseEv+0x54>
  437144:	e2132001 	ands	r2, r3, #1	; 0x1
  437148:	0a00002c 	beq	437200 <_ZN5Radio19processTouchReleaseEv+0xd8>
  43714c:	e3c33001 	bic	r3, r3, #1	; 0x1
  437150:	e58030c0 	str	r3, [r0, #192]
  437154:	e59f30d8 	ldr	r3, [pc, #216]	; 437234 <_ZN5Radio19processTouchReleaseEv+0x10c>
  437158:	e3a02001 	mov	r2, #1	; 0x1
  43715c:	e79f3003 	ldr	r3, [pc, r3]
  437160:	e5c32000 	strb	r2, [r3]
  437164:	ebfd66f1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  437168:	e3e01000 	mvn	r1, #0	; 0x0
  43716c:	eb043112 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  437170:	e59420c4 	ldr	r2, [r4, #196]
  437174:	e59430c0 	ldr	r3, [r4, #192]
  437178:	e5842030 	str	r2, [r4, #48]
  43717c:	e3c3300c 	bic	r3, r3, #12	; 0xc
  437180:	e58430c0 	str	r3, [r4, #192]
  437184:	e5943000 	ldr	r3, [r4]
  437188:	e1a00004 	mov	r0, r4
  43718c:	e1a0e00f 	mov	lr, pc
  437190:	e593f018 	ldr	pc, [r3, #24]
  437194:	e3500000 	cmp	r0, #0	; 0x0
  437198:	08bd8010 	popeq	{r4, pc}
  43719c:	e5943000 	ldr	r3, [r4]
  4371a0:	e1a00004 	mov	r0, r4
  4371a4:	e1a0e00f 	mov	lr, pc
  4371a8:	e593f020 	ldr	pc, [r3, #32]
  4371ac:	e3500000 	cmp	r0, #0	; 0x0
  4371b0:	18bd8010 	popne	{r4, pc}
  4371b4:	e5943024 	ldr	r3, [r4, #36]
  4371b8:	e3a020ff 	mov	r2, #255	; 0xff
  4371bc:	e5840040 	str	r0, [r4, #64]
  4371c0:	e3c33002 	bic	r3, r3, #2	; 0x2
  4371c4:	e5842054 	str	r2, [r4, #84]
  4371c8:	e5843024 	str	r3, [r4, #36]
  4371cc:	e8bd8010 	pop	{r4, pc}
  4371d0:	e3130010 	tst	r3, #16	; 0x10
  4371d4:	0a000005 	beq	4371f0 <_ZN5Radio19processTouchReleaseEv+0xc8>
  4371d8:	e3130020 	tst	r3, #32	; 0x20
  4371dc:	0affffe8 	beq	437184 <_ZN5Radio19processTouchReleaseEv+0x5c>
  4371e0:	e3130c01 	tst	r3, #256	; 0x100
  4371e4:	0a000010 	beq	43722c <_ZN5Radio19processTouchReleaseEv+0x104>
  4371e8:	ebffffb4 	bl	4370c0 <_ZN5Radio9showRadioEv>
  4371ec:	eaffffe4 	b	437184 <_ZN5Radio19processTouchReleaseEv+0x5c>
  4371f0:	e3130001 	tst	r3, #1	; 0x1
  4371f4:	1affffe2 	bne	437184 <_ZN5Radio19processTouchReleaseEv+0x5c>
  4371f8:	eb000e62 	bl	43ab88 <_ZN13SlideSelector19processTouchReleaseEv>
  4371fc:	eaffffe0 	b	437184 <_ZN5Radio19processTouchReleaseEv+0x5c>
  437200:	e3833001 	orr	r3, r3, #1	; 0x1
  437204:	e58030c0 	str	r3, [r0, #192]
  437208:	e59f3028 	ldr	r3, [pc, #40]	; 437238 <_ZN5Radio19processTouchReleaseEv+0x110>
  43720c:	e79f3003 	ldr	r3, [pc, r3]
  437210:	e5c32000 	strb	r2, [r3]
  437214:	ebfd66c5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  437218:	eb043122 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  43721c:	e59420c8 	ldr	r2, [r4, #200]
  437220:	e59430c0 	ldr	r3, [r4, #192]
  437224:	e5842030 	str	r2, [r4, #48]
  437228:	eaffffd3 	b	43717c <_ZN5Radio19processTouchReleaseEv+0x54>
  43722c:	ebffff83 	bl	437040 <_ZN5Radio9hideRadioEv>
  437230:	eaffffd3 	b	437184 <_ZN5Radio19processTouchReleaseEv+0x5c>
  437234:	00a4e900 	.word	0x00a4e900
  437238:	00a4e850 	.word	0x00a4e850
