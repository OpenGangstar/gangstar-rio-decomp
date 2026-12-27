/* _ZN4Data10CamDefault4readEP11IStreamBase
 * Data::CamDefault::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3231
 * Address: 0x005f2264  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CamDefault
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3231
 * Status: analysis listing
 */

005f2264 <_ZN4Data10CamDefault4readEP11IStreamBase>:
  5f2264:	e92d4030 	push	{r4, r5, lr}
  5f2268:	e1a04001 	mov	r4, r1
  5f226c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f2270:	e2801004 	add	r1, r0, #4	; 0x4
  5f2274:	e3a03000 	mov	r3, #0	; 0x0
  5f2278:	e1a05000 	mov	r5, r0
  5f227c:	e594c000 	ldr	ip, [r4]
  5f2280:	e1a00004 	mov	r0, r4
  5f2284:	e3a02004 	mov	r2, #4	; 0x4
  5f2288:	e1a0e00f 	mov	lr, pc
  5f228c:	e59cf014 	ldr	pc, [ip, #20]
  5f2290:	e3a03001 	mov	r3, #1	; 0x1
  5f2294:	e3530000 	cmp	r3, #0	; 0x0
  5f2298:	e58d3004 	str	r3, [sp, #4]
  5f229c:	1a00000f 	bne	5f22e0 <_ZN4Data10CamDefault4readEP11IStreamBase+0x7c>
  5f22a0:	e2853005 	add	r3, r5, #5	; 0x5
  5f22a4:	e2852006 	add	r2, r5, #6	; 0x6
  5f22a8:	e5d20001 	ldrb	r0, [r2, #1]
  5f22ac:	e1530002 	cmp	r3, r2
  5f22b0:	e5531001 	ldrb	r1, [r3, #-1]
  5f22b4:	e0201001 	eor	r1, r0, r1
  5f22b8:	e5431001 	strb	r1, [r3, #-1]
  5f22bc:	e5d20001 	ldrb	r0, [r2, #1]
  5f22c0:	e0211000 	eor	r1, r1, r0
  5f22c4:	e5c21001 	strb	r1, [r2, #1]
  5f22c8:	e5530001 	ldrb	r0, [r3, #-1]
  5f22cc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f22d0:	e0211000 	eor	r1, r1, r0
  5f22d4:	e5431001 	strb	r1, [r3, #-1]
  5f22d8:	e2833001 	add	r3, r3, #1	; 0x1
  5f22dc:	3afffff1 	bcc	5f22a8 <_ZN4Data10CamDefault4readEP11IStreamBase+0x44>
  5f22e0:	e2855008 	add	r5, r5, #8	; 0x8
  5f22e4:	e1a00004 	mov	r0, r4
  5f22e8:	e594c000 	ldr	ip, [r4]
  5f22ec:	e1a01005 	mov	r1, r5
  5f22f0:	e3a02004 	mov	r2, #4	; 0x4
  5f22f4:	e3a03000 	mov	r3, #0	; 0x0
  5f22f8:	e1a0e00f 	mov	lr, pc
  5f22fc:	e59cf014 	ldr	pc, [ip, #20]
  5f2300:	e1a00005 	mov	r0, r5
  5f2304:	ebfd572f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2308:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f230c:	e8bd8030 	pop	{r4, r5, pc}
