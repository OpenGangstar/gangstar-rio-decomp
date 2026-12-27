/* _ZN4Data14StoryWaitLevel4readEP11IStreamBase
 * Data::StoryWaitLevel::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29975
 * Address: 0x005f8290  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29975
 * Status: analysis listing
 */

005f8290 <_ZN4Data14StoryWaitLevel4readEP11IStreamBase>:
  5f8290:	e92d4030 	push	{r4, r5, lr}
  5f8294:	e1a04001 	mov	r4, r1
  5f8298:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f829c:	e2801004 	add	r1, r0, #4	; 0x4
  5f82a0:	e3a03000 	mov	r3, #0	; 0x0
  5f82a4:	e1a05000 	mov	r5, r0
  5f82a8:	e594c000 	ldr	ip, [r4]
  5f82ac:	e1a00004 	mov	r0, r4
  5f82b0:	e3a02004 	mov	r2, #4	; 0x4
  5f82b4:	e1a0e00f 	mov	lr, pc
  5f82b8:	e59cf014 	ldr	pc, [ip, #20]
  5f82bc:	e3a03001 	mov	r3, #1	; 0x1
  5f82c0:	e3530000 	cmp	r3, #0	; 0x0
  5f82c4:	e58d3004 	str	r3, [sp, #4]
  5f82c8:	1a00000f 	bne	5f830c <_ZN4Data14StoryWaitLevel4readEP11IStreamBase+0x7c>
  5f82cc:	e2853005 	add	r3, r5, #5	; 0x5
  5f82d0:	e2852006 	add	r2, r5, #6	; 0x6
  5f82d4:	e5d20001 	ldrb	r0, [r2, #1]
  5f82d8:	e1530002 	cmp	r3, r2
  5f82dc:	e5531001 	ldrb	r1, [r3, #-1]
  5f82e0:	e0201001 	eor	r1, r0, r1
  5f82e4:	e5431001 	strb	r1, [r3, #-1]
  5f82e8:	e5d20001 	ldrb	r0, [r2, #1]
  5f82ec:	e0211000 	eor	r1, r1, r0
  5f82f0:	e5c21001 	strb	r1, [r2, #1]
  5f82f4:	e5530001 	ldrb	r0, [r3, #-1]
  5f82f8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f82fc:	e0211000 	eor	r1, r1, r0
  5f8300:	e5431001 	strb	r1, [r3, #-1]
  5f8304:	e2833001 	add	r3, r3, #1	; 0x1
  5f8308:	3afffff1 	bcc	5f82d4 <_ZN4Data14StoryWaitLevel4readEP11IStreamBase+0x44>
  5f830c:	e2855008 	add	r5, r5, #8	; 0x8
  5f8310:	e1a00004 	mov	r0, r4
  5f8314:	e594c000 	ldr	ip, [r4]
  5f8318:	e1a01005 	mov	r1, r5
  5f831c:	e3a02004 	mov	r2, #4	; 0x4
  5f8320:	e3a03000 	mov	r3, #0	; 0x0
  5f8324:	e1a0e00f 	mov	lr, pc
  5f8328:	e59cf014 	ldr	pc, [ip, #20]
  5f832c:	e1a00005 	mov	r0, r5
  5f8330:	ebfd3f24 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8334:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f8338:	e8bd8030 	pop	{r4, r5, pc}
