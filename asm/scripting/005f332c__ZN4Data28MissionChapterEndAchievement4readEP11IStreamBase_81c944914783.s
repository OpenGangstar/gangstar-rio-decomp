/* _ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase
 * Data::MissionChapterEndAchievement::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8467
 * Address: 0x005f332c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::MissionChapterEndAchievement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8467
 * Status: analysis listing
 */

005f332c <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase>:
  5f332c:	e92d4030 	push	{r4, r5, lr}
  5f3330:	e1a04001 	mov	r4, r1
  5f3334:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f3338:	e2801004 	add	r1, r0, #4	; 0x4
  5f333c:	e3a03000 	mov	r3, #0	; 0x0
  5f3340:	e1a05000 	mov	r5, r0
  5f3344:	e594c000 	ldr	ip, [r4]
  5f3348:	e1a00004 	mov	r0, r4
  5f334c:	e3a02004 	mov	r2, #4	; 0x4
  5f3350:	e1a0e00f 	mov	lr, pc
  5f3354:	e59cf014 	ldr	pc, [ip, #20]
  5f3358:	e3a03001 	mov	r3, #1	; 0x1
  5f335c:	e3530000 	cmp	r3, #0	; 0x0
  5f3360:	e58d3004 	str	r3, [sp, #4]
  5f3364:	1a00000f 	bne	5f33a8 <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase+0x7c>
  5f3368:	e2853005 	add	r3, r5, #5	; 0x5
  5f336c:	e2852006 	add	r2, r5, #6	; 0x6
  5f3370:	e5d20001 	ldrb	r0, [r2, #1]
  5f3374:	e1530002 	cmp	r3, r2
  5f3378:	e5531001 	ldrb	r1, [r3, #-1]
  5f337c:	e0201001 	eor	r1, r0, r1
  5f3380:	e5431001 	strb	r1, [r3, #-1]
  5f3384:	e5d20001 	ldrb	r0, [r2, #1]
  5f3388:	e0211000 	eor	r1, r1, r0
  5f338c:	e5c21001 	strb	r1, [r2, #1]
  5f3390:	e5530001 	ldrb	r0, [r3, #-1]
  5f3394:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3398:	e0211000 	eor	r1, r1, r0
  5f339c:	e5431001 	strb	r1, [r3, #-1]
  5f33a0:	e2833001 	add	r3, r3, #1	; 0x1
  5f33a4:	3afffff1 	bcc	5f3370 <_ZN4Data28MissionChapterEndAchievement4readEP11IStreamBase+0x44>
  5f33a8:	e2855008 	add	r5, r5, #8	; 0x8
  5f33ac:	e1a00004 	mov	r0, r4
  5f33b0:	e594c000 	ldr	ip, [r4]
  5f33b4:	e1a01005 	mov	r1, r5
  5f33b8:	e3a02004 	mov	r2, #4	; 0x4
  5f33bc:	e3a03000 	mov	r3, #0	; 0x0
  5f33c0:	e1a0e00f 	mov	lr, pc
  5f33c4:	e59cf014 	ldr	pc, [ip, #20]
  5f33c8:	e1a00005 	mov	r0, r5
  5f33cc:	ebfd52fd 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f33d0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f33d4:	e8bd8030 	pop	{r4, r5, pc}
