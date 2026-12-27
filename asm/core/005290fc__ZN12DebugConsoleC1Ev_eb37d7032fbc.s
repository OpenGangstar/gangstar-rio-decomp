/* _ZN12DebugConsoleC1Ev
 * DebugConsole::DebugConsole()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7280
 * Address: 0x005290fc  Size: 0x1e4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7280
 * Status: analysis listing
 */

005290fc <_ZN12DebugConsoleC1Ev>:
  5290fc:	e92d4070 	push	{r4, r5, r6, lr}
  529100:	e1a06000 	mov	r6, r0
  529104:	e24dd018 	sub	sp, sp, #24	; 0x18
  529108:	e3a0000c 	mov	r0, #12	; 0xc
  52910c:	ebf98d52 	bl	38c65c <_Znwj>
  529110:	e59f5190 	ldr	r5, [pc, #400]	; 5292a8 <_ZN12DebugConsoleC1Ev+0x1ac>
  529114:	e59f2190 	ldr	r2, [pc, #400]	; 5292ac <_ZN12DebugConsoleC1Ev+0x1b0>
  529118:	e3a04000 	mov	r4, #0	; 0x0
  52911c:	e08f5005 	add	r5, pc, r5
  529120:	e59f1188 	ldr	r1, [pc, #392]	; 5292b0 <_ZN12DebugConsoleC1Ev+0x1b4>
  529124:	e7952002 	ldr	r2, [r5, r2]
  529128:	e08f1001 	add	r1, pc, r1
  52912c:	e2822008 	add	r2, r2, #8	; 0x8
  529130:	e1a03000 	mov	r3, r0
  529134:	e28d0018 	add	r0, sp, #24	; 0x18
  529138:	e5c34004 	strb	r4, [r3, #4]
  52913c:	e5831008 	str	r1, [r3, #8]
  529140:	e5832000 	str	r2, [r3]
  529144:	e5203004 	str	r3, [r0, #-4]!
  529148:	eb009619 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  52914c:	e3a00018 	mov	r0, #24	; 0x18
  529150:	ebf98d41 	bl	38c65c <_Znwj>
  529154:	e59f2158 	ldr	r2, [pc, #344]	; 5292b4 <_ZN12DebugConsoleC1Ev+0x1b8>
  529158:	e59f1158 	ldr	r1, [pc, #344]	; 5292b8 <_ZN12DebugConsoleC1Ev+0x1bc>
  52915c:	eddf7a50 	flds	s15, [pc, #320]
  529160:	e7952002 	ldr	r2, [r5, r2]
  529164:	e08f1001 	add	r1, pc, r1
  529168:	e2822008 	add	r2, r2, #8	; 0x8
  52916c:	e1a03000 	mov	r3, r0
  529170:	e28d0018 	add	r0, sp, #24	; 0x18
  529174:	edc37a04 	fsts	s15, [r3, #16]
  529178:	edc37a03 	fsts	s15, [r3, #12]
  52917c:	e5c34004 	strb	r4, [r3, #4]
  529180:	e5831008 	str	r1, [r3, #8]
  529184:	e5832000 	str	r2, [r3]
  529188:	e5c34014 	strb	r4, [r3, #20]
  52918c:	e5203008 	str	r3, [r0, #-8]!
  529190:	eb009607 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  529194:	e3a00010 	mov	r0, #16	; 0x10
  529198:	ebf98d2f 	bl	38c65c <_Znwj>
  52919c:	e59f2118 	ldr	r2, [pc, #280]	; 5292bc <_ZN12DebugConsoleC1Ev+0x1c0>
  5291a0:	e59f1118 	ldr	r1, [pc, #280]	; 5292c0 <_ZN12DebugConsoleC1Ev+0x1c4>
  5291a4:	e3e0c000 	mvn	ip, #0	; 0x0
  5291a8:	e7952002 	ldr	r2, [r5, r2]
  5291ac:	e08f1001 	add	r1, pc, r1
  5291b0:	e2822008 	add	r2, r2, #8	; 0x8
  5291b4:	e1a03000 	mov	r3, r0
  5291b8:	e28d0018 	add	r0, sp, #24	; 0x18
  5291bc:	e583c00c 	str	ip, [r3, #12]
  5291c0:	e5831008 	str	r1, [r3, #8]
  5291c4:	e5c34004 	strb	r4, [r3, #4]
  5291c8:	e5832000 	str	r2, [r3]
  5291cc:	e520300c 	str	r3, [r0, #-12]!
  5291d0:	eb0095f7 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  5291d4:	e3a0001c 	mov	r0, #28	; 0x1c
  5291d8:	ebf98d1f 	bl	38c65c <_Znwj>
  5291dc:	e59f20e0 	ldr	r2, [pc, #224]	; 5292c4 <_ZN12DebugConsoleC1Ev+0x1c8>
  5291e0:	e59f10e0 	ldr	r1, [pc, #224]	; 5292c8 <_ZN12DebugConsoleC1Ev+0x1cc>
  5291e4:	e7952002 	ldr	r2, [r5, r2]
  5291e8:	e08f1001 	add	r1, pc, r1
  5291ec:	e2822008 	add	r2, r2, #8	; 0x8
  5291f0:	e1a03000 	mov	r3, r0
  5291f4:	e28d0018 	add	r0, sp, #24	; 0x18
  5291f8:	e5c34004 	strb	r4, [r3, #4]
  5291fc:	e5831008 	str	r1, [r3, #8]
  529200:	e5832000 	str	r2, [r3]
  529204:	e583400c 	str	r4, [r3, #12]
  529208:	e5203010 	str	r3, [r0, #-16]!
  52920c:	eb0095e8 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  529210:	e3a00010 	mov	r0, #16	; 0x10
  529214:	ebf98d10 	bl	38c65c <_Znwj>
  529218:	e59f20ac 	ldr	r2, [pc, #172]	; 5292cc <_ZN12DebugConsoleC1Ev+0x1d0>
  52921c:	e59f10ac 	ldr	r1, [pc, #172]	; 5292d0 <_ZN12DebugConsoleC1Ev+0x1d4>
  529220:	e7952002 	ldr	r2, [r5, r2]
  529224:	e08f1001 	add	r1, pc, r1
  529228:	e2822008 	add	r2, r2, #8	; 0x8
  52922c:	e1a03000 	mov	r3, r0
  529230:	e28d0018 	add	r0, sp, #24	; 0x18
  529234:	e5c34004 	strb	r4, [r3, #4]
  529238:	e5831008 	str	r1, [r3, #8]
  52923c:	e5832000 	str	r2, [r3]
  529240:	e583400c 	str	r4, [r3, #12]
  529244:	e5203014 	str	r3, [r0, #-20]!
  529248:	eb0095d9 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  52924c:	e3a0001c 	mov	r0, #28	; 0x1c
  529250:	ebf98d01 	bl	38c65c <_Znwj>
  529254:	e59f2078 	ldr	r2, [pc, #120]	; 5292d4 <_ZN12DebugConsoleC1Ev+0x1d8>
  529258:	e59f1078 	ldr	r1, [pc, #120]	; 5292d8 <_ZN12DebugConsoleC1Ev+0x1dc>
  52925c:	e7952002 	ldr	r2, [r5, r2]
  529260:	e08f1001 	add	r1, pc, r1
  529264:	e2822008 	add	r2, r2, #8	; 0x8
  529268:	e1a03000 	mov	r3, r0
  52926c:	e28d0018 	add	r0, sp, #24	; 0x18
  529270:	e5c34004 	strb	r4, [r3, #4]
  529274:	e5831008 	str	r1, [r3, #8]
  529278:	e5832000 	str	r2, [r3]
  52927c:	e583400c 	str	r4, [r3, #12]
  529280:	e5203018 	str	r3, [r0, #-24]!
  529284:	e1a0000d 	mov	r0, sp
  529288:	eb0095c9 	bl	54e9b4 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x618>
  52928c:	e59f3048 	ldr	r3, [pc, #72]	; 5292dc <_ZN12DebugConsoleC1Ev+0x1e0>
  529290:	e1a00006 	mov	r0, r6
  529294:	e7953003 	ldr	r3, [r5, r3]
  529298:	e5834000 	str	r4, [r3]
  52929c:	e28dd018 	add	sp, sp, #24	; 0x18
  5292a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5292a4:	00000000 	.word	0x00000000
  5292a8:	0095c388 	.word	0x0095c388
  5292ac:	0000334c 	.word	0x0000334c
  5292b0:	0081ccd0 	.word	0x0081ccd0
  5292b4:	000025d4 	.word	0x000025d4
  5292b8:	0081cc9c 	.word	0x0081cc9c
  5292bc:	00002a58 	.word	0x00002a58
  5292c0:	0081cc60 	.word	0x0081cc60
  5292c4:	00000f70 	.word	0x00000f70
  5292c8:	00824e9c 	.word	0x00824e9c
  5292cc:	00000858 	.word	0x00000858
  5292d0:	0080da10 	.word	0x0080da10
  5292d4:	00001e5c 	.word	0x00001e5c
  5292d8:	0081cbb4 	.word	0x0081cbb4
  5292dc:	0000459c 	.word	0x0000459c
