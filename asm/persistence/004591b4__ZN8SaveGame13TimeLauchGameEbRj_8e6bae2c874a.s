/* _ZN8SaveGame13TimeLauchGameEbRj
 * SaveGame::TimeLauchGame(bool, unsigned int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9794
 * Address: 0x004591b4  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9794
 * Status: analysis listing
 */

004591b4 <_ZN8SaveGame13TimeLauchGameEbRj>:
  4591b4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4591b8:	e59f41cc 	ldr	r4, [pc, #460]	; 45938c <_ZN8SaveGame13TimeLauchGameEbRj+0x1d8>
  4591bc:	e59f51cc 	ldr	r5, [pc, #460]	; 459390 <_ZN8SaveGame13TimeLauchGameEbRj+0x1dc>
  4591c0:	e24dde5a 	sub	sp, sp, #1440	; 0x5a0
  4591c4:	e08f4004 	add	r4, pc, r4
  4591c8:	e2519000 	subs	r9, r1, #0	; 0x0
  4591cc:	e1a07000 	mov	r7, r0
  4591d0:	e1a08002 	mov	r8, r2
  4591d4:	e7943005 	ldr	r3, [r4, r5]
  4591d8:	e5933000 	ldr	r3, [r3]
  4591dc:	e58d359c 	str	r3, [sp, #1436]
  4591e0:	0a00002c 	beq	459298 <_ZN8SaveGame13TimeLauchGameEbRj+0xe4>
  4591e4:	e59f11a8 	ldr	r1, [pc, #424]	; 459394 <_ZN8SaveGame13TimeLauchGameEbRj+0x1e0>
  4591e8:	e28d6020 	add	r6, sp, #32	; 0x20
  4591ec:	e3a020b0 	mov	r2, #176	; 0xb0
  4591f0:	e1a00006 	mov	r0, r6
  4591f4:	e08f1001 	add	r1, pc, r1
  4591f8:	eb037250 	bl	535b40 <_ZN10FileStreamC1EPKci>
  4591fc:	e1a00006 	mov	r0, r6
  459200:	eb037327 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  459204:	e250a000 	subs	sl, r0, #0	; 0x0
  459208:	0a00005a 	beq	459378 <_ZN8SaveGame13TimeLauchGameEbRj+0x1c4>
  45920c:	e3a02000 	mov	r2, #0	; 0x0
  459210:	e1a01006 	mov	r1, r6
  459214:	e1a0000d 	mov	r0, sp
  459218:	e3a0a001 	mov	sl, #1	; 0x1
  45921c:	eb037012 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  459220:	e1a00007 	mov	r0, r7
  459224:	e1a0100d 	mov	r1, sp
  459228:	ebffe4a4 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45922c:	e59f3164 	ldr	r3, [pc, #356]	; 459398 <_ZN8SaveGame13TimeLauchGameEbRj+0x1e4>
  459230:	e5982000 	ldr	r2, [r8]
  459234:	e28d1010 	add	r1, sp, #16	; 0x10
  459238:	e1a00007 	mov	r0, r7
  45923c:	e58da014 	str	sl, [sp, #20]
  459240:	e7943003 	ldr	r3, [r4, r3]
  459244:	e58d201c 	str	r2, [sp, #28]
  459248:	e2833008 	add	r3, r3, #8	; 0x8
  45924c:	e58d3010 	str	r3, [sp, #16]
  459250:	ebffe49c 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  459254:	e3a01000 	mov	r1, #0	; 0x0
  459258:	e1a00007 	mov	r0, r7
  45925c:	ebffe497 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459260:	e1a00006 	mov	r0, r6
  459264:	eb0372cb 	bl	535d98 <_ZN10FileStream5CloseEv>
  459268:	e59f212c 	ldr	r2, [pc, #300]	; 45939c <_ZN8SaveGame13TimeLauchGameEbRj+0x1e8>
  45926c:	e59f312c 	ldr	r3, [pc, #300]	; 4593a0 <_ZN8SaveGame13TimeLauchGameEbRj+0x1ec>
  459270:	e1a00006 	mov	r0, r6
  459274:	e7942002 	ldr	r2, [r4, r2]
  459278:	e7943003 	ldr	r3, [r4, r3]
  45927c:	e2822008 	add	r2, r2, #8	; 0x8
  459280:	e58d2010 	str	r2, [sp, #16]
  459284:	e2833008 	add	r3, r3, #8	; 0x8
  459288:	e58d3000 	str	r3, [sp]
  45928c:	eb037255 	bl	535be8 <_ZN10FileStreamD1Ev>
  459290:	e1a0000a 	mov	r0, sl
  459294:	ea000030 	b	45935c <_ZN8SaveGame13TimeLauchGameEbRj+0x1a8>
  459298:	e59f1104 	ldr	r1, [pc, #260]	; 4593a4 <_ZN8SaveGame13TimeLauchGameEbRj+0x1f0>
  45929c:	e28d6020 	add	r6, sp, #32	; 0x20
  4592a0:	e3a02081 	mov	r2, #129	; 0x81
  4592a4:	e1a00006 	mov	r0, r6
  4592a8:	e08f1001 	add	r1, pc, r1
  4592ac:	eb037223 	bl	535b40 <_ZN10FileStreamC1EPKci>
  4592b0:	e1a00006 	mov	r0, r6
  4592b4:	eb0372fa 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  4592b8:	e250a000 	subs	sl, r0, #0	; 0x0
  4592bc:	0a00002d 	beq	459378 <_ZN8SaveGame13TimeLauchGameEbRj+0x1c4>
  4592c0:	e28da010 	add	sl, sp, #16	; 0x10
  4592c4:	e1a02009 	mov	r2, r9
  4592c8:	e1a01006 	mov	r1, r6
  4592cc:	e1a0000a 	mov	r0, sl
  4592d0:	eb036fe5 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  4592d4:	e1a00007 	mov	r0, r7
  4592d8:	e1a0100a 	mov	r1, sl
  4592dc:	ebffe477 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  4592e0:	e5889000 	str	r9, [r8]
  4592e4:	e1a00006 	mov	r0, r6
  4592e8:	eb037338 	bl	535fd0 <_ZN10FileStream4SizeEv>
  4592ec:	e3500000 	cmp	r0, #0	; 0x0
  4592f0:	da00000d 	ble	45932c <_ZN8SaveGame13TimeLauchGameEbRj+0x178>
  4592f4:	e59f309c 	ldr	r3, [pc, #156]	; 459398 <_ZN8SaveGame13TimeLauchGameEbRj+0x1e4>
  4592f8:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  4592fc:	e1a00007 	mov	r0, r7
  459300:	e7943003 	ldr	r3, [r4, r3]
  459304:	e2833008 	add	r3, r3, #8	; 0x8
  459308:	e52135a0 	str	r3, [r1, #-1440]!
  45930c:	e1a0100d 	mov	r1, sp
  459310:	ebffe4bb 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459314:	e59f3080 	ldr	r3, [pc, #128]	; 45939c <_ZN8SaveGame13TimeLauchGameEbRj+0x1e8>
  459318:	e59d200c 	ldr	r2, [sp, #12]
  45931c:	e7943003 	ldr	r3, [r4, r3]
  459320:	e5882000 	str	r2, [r8]
  459324:	e2833008 	add	r3, r3, #8	; 0x8
  459328:	e58d3000 	str	r3, [sp]
  45932c:	e3a01000 	mov	r1, #0	; 0x0
  459330:	e1a00007 	mov	r0, r7
  459334:	ebffe461 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459338:	e1a00006 	mov	r0, r6
  45933c:	eb037295 	bl	535d98 <_ZN10FileStream5CloseEv>
  459340:	e59f3058 	ldr	r3, [pc, #88]	; 4593a0 <_ZN8SaveGame13TimeLauchGameEbRj+0x1ec>
  459344:	e1a00006 	mov	r0, r6
  459348:	e7943003 	ldr	r3, [r4, r3]
  45934c:	e2833008 	add	r3, r3, #8	; 0x8
  459350:	e58d3010 	str	r3, [sp, #16]
  459354:	eb037223 	bl	535be8 <_ZN10FileStreamD1Ev>
  459358:	e3a00001 	mov	r0, #1	; 0x1
  45935c:	e7943005 	ldr	r3, [r4, r5]
  459360:	e59d259c 	ldr	r2, [sp, #1436]
  459364:	e5933000 	ldr	r3, [r3]
  459368:	e1520003 	cmp	r2, r3
  45936c:	1a000005 	bne	459388 <_ZN8SaveGame13TimeLauchGameEbRj+0x1d4>
  459370:	e28dde5a 	add	sp, sp, #1440	; 0x5a0
  459374:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  459378:	e1a00006 	mov	r0, r6
  45937c:	eb037219 	bl	535be8 <_ZN10FileStreamD1Ev>
  459380:	e1a0000a 	mov	r0, sl
  459384:	eafffff4 	b	45935c <_ZN8SaveGame13TimeLauchGameEbRj+0x1a8>
  459388:	ebfc5da7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45938c:	00a2c2e0 	.word	0x00a2c2e0
  459390:	00004038 	.word	0x00004038
  459394:	008de6b8 	.word	0x008de6b8
  459398:	000009d8 	.word	0x000009d8
  45939c:	00003e40 	.word	0x00003e40
  4593a0:	00003058 	.word	0x00003058
  4593a4:	008de604 	.word	0x008de604
