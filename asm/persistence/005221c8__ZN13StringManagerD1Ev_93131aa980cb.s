/* _ZN13StringManagerD1Ev
 * StringManager::~StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15016
 * Address: 0x005221c8  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15016
 * Status: analysis listing
 */

005221c8 <_ZN13StringManagerD1Ev>:
  5221c8:	e59f2174 	ldr	r2, [pc, #372]	; 522344 <_ZN13StringManagerD1Ev+0x17c>
  5221cc:	e59f3174 	ldr	r3, [pc, #372]	; 522348 <_ZN13StringManagerD1Ev+0x180>
  5221d0:	e08f2002 	add	r2, pc, r2
  5221d4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5221d8:	e7923003 	ldr	r3, [r2, r3]
  5221dc:	e24dd014 	sub	sp, sp, #20	; 0x14
  5221e0:	e1a0b000 	mov	fp, r0
  5221e4:	e3a04000 	mov	r4, #0	; 0x0
  5221e8:	e2833008 	add	r3, r3, #8	; 0x8
  5221ec:	e58d2004 	str	r2, [sp, #4]
  5221f0:	e5803000 	str	r3, [r0]
  5221f4:	e1a01004 	mov	r1, r4
  5221f8:	e1a0000b 	mov	r0, fp
  5221fc:	e2844001 	add	r4, r4, #1	; 0x1
  522200:	eb000708 	bl	523e28 <_ZN13StringManager10unloadPackEj>
  522204:	e354000a 	cmp	r4, #10	; 0xa
  522208:	1afffff9 	bne	5221f4 <_ZN13StringManagerD1Ev+0x2c>
  52220c:	e59ba010 	ldr	sl, [fp, #16]
  522210:	e59b3014 	ldr	r3, [fp, #20]
  522214:	e15a0003 	cmp	sl, r3
  522218:	e58d3008 	str	r3, [sp, #8]
  52221c:	0a000024 	beq	5222b4 <_ZN13StringManagerD1Ev+0xec>
  522220:	e59f2124 	ldr	r2, [pc, #292]	; 52234c <_ZN13StringManagerD1Ev+0x184>
  522224:	e59f3124 	ldr	r3, [pc, #292]	; 522350 <_ZN13StringManagerD1Ev+0x188>
  522228:	e58d200c 	str	r2, [sp, #12]
  52222c:	e59d2004 	ldr	r2, [sp, #4]
  522230:	e7927003 	ldr	r7, [r2, r3]
  522234:	e59a4008 	ldr	r4, [sl, #8]
  522238:	e28a9008 	add	r9, sl, #8	; 0x8
  52223c:	e59a600c 	ldr	r6, [sl, #12]
  522240:	e1540006 	cmp	r4, r6
  522244:	0a00000d 	beq	522280 <_ZN13StringManagerD1Ev+0xb8>
  522248:	e59d2004 	ldr	r2, [sp, #4]
  52224c:	e59d300c 	ldr	r3, [sp, #12]
  522250:	e7928003 	ldr	r8, [r2, r3]
  522254:	e5945004 	ldr	r5, [r4, #4]
  522258:	e245500c 	sub	r5, r5, #12	; 0xc
  52225c:	e1580005 	cmp	r8, r5
  522260:	1a00001d 	bne	5222dc <_ZN13StringManagerD1Ev+0x114>
  522264:	e5945000 	ldr	r5, [r4]
  522268:	e2844008 	add	r4, r4, #8	; 0x8
  52226c:	e245500c 	sub	r5, r5, #12	; 0xc
  522270:	e1550007 	cmp	r5, r7
  522274:	1a000020 	bne	5222fc <_ZN13StringManagerD1Ev+0x134>
  522278:	e1560004 	cmp	r6, r4
  52227c:	1afffff4 	bne	522254 <_ZN13StringManagerD1Ev+0x8c>
  522280:	e5990000 	ldr	r0, [r9]
  522284:	e3500000 	cmp	r0, #0	; 0x0
  522288:	0a000001 	beq	522294 <_ZN13StringManagerD1Ev+0xcc>
  52228c:	e3a01000 	mov	r1, #0	; 0x0
  522290:	ebf9a83a 	bl	38c380 <_Z10CustomFreePvi>
  522294:	e59a4004 	ldr	r4, [sl, #4]
  522298:	e244400c 	sub	r4, r4, #12	; 0xc
  52229c:	e1540007 	cmp	r4, r7
  5222a0:	1a00001e 	bne	522320 <_ZN13StringManagerD1Ev+0x158>
  5222a4:	e59d3008 	ldr	r3, [sp, #8]
  5222a8:	e28aa014 	add	sl, sl, #20	; 0x14
  5222ac:	e153000a 	cmp	r3, sl
  5222b0:	1affffdf 	bne	522234 <_ZN13StringManagerD1Ev+0x6c>
  5222b4:	e59b0010 	ldr	r0, [fp, #16]
  5222b8:	e3500000 	cmp	r0, #0	; 0x0
  5222bc:	0a000001 	beq	5222c8 <_ZN13StringManagerD1Ev+0x100>
  5222c0:	e3a01000 	mov	r1, #0	; 0x0
  5222c4:	ebf9a82d 	bl	38c380 <_Z10CustomFreePvi>
  5222c8:	e28b0004 	add	r0, fp, #4	; 0x4
  5222cc:	ebfb4ea1 	bl	3f5d58 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EED1Ev>
  5222d0:	e1a0000b 	mov	r0, fp
  5222d4:	e28dd014 	add	sp, sp, #20	; 0x14
  5222d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5222dc:	e3e01000 	mvn	r1, #0	; 0x0
  5222e0:	e2850008 	add	r0, r5, #8	; 0x8
  5222e4:	eb1d86fd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5222e8:	e3500000 	cmp	r0, #0	; 0x0
  5222ec:	caffffdc 	bgt	522264 <_ZN13StringManagerD1Ev+0x9c>
  5222f0:	e1a00005 	mov	r0, r5
  5222f4:	ebf9a8da 	bl	38c664 <_ZdlPv>
  5222f8:	eaffffd9 	b	522264 <_ZN13StringManagerD1Ev+0x9c>
  5222fc:	e3e01000 	mvn	r1, #0	; 0x0
  522300:	e2850008 	add	r0, r5, #8	; 0x8
  522304:	eb1d86f5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  522308:	e3500000 	cmp	r0, #0	; 0x0
  52230c:	caffffd9 	bgt	522278 <_ZN13StringManagerD1Ev+0xb0>
  522310:	e1a00005 	mov	r0, r5
  522314:	e3a01000 	mov	r1, #0	; 0x0
  522318:	ebf9a818 	bl	38c380 <_Z10CustomFreePvi>
  52231c:	eaffffd5 	b	522278 <_ZN13StringManagerD1Ev+0xb0>
  522320:	e2840008 	add	r0, r4, #8	; 0x8
  522324:	e3e01000 	mvn	r1, #0	; 0x0
  522328:	eb1d86ec 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  52232c:	e3500000 	cmp	r0, #0	; 0x0
  522330:	caffffdb 	bgt	5222a4 <_ZN13StringManagerD1Ev+0xdc>
  522334:	e1a00004 	mov	r0, r4
  522338:	e3a01000 	mov	r1, #0	; 0x0
  52233c:	ebf9a80f 	bl	38c380 <_Z10CustomFreePvi>
  522340:	eaffffd7 	b	5222a4 <_ZN13StringManagerD1Ev+0xdc>
  522344:	009632d4 	.word	0x009632d4
  522348:	00000a48 	.word	0x00000a48
  52234c:	00000918 	.word	0x00000918
  522350:	000041b8 	.word	0x000041b8
