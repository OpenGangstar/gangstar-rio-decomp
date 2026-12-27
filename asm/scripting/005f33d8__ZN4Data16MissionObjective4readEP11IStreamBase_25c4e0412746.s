/* _ZN4Data16MissionObjective4readEP11IStreamBase
 * Data::MissionObjective::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27592
 * Address: 0x005f33d8  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::MissionObjective
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27592
 * Status: analysis listing
 */

005f33d8 <_ZN4Data16MissionObjective4readEP11IStreamBase>:
  5f33d8:	e92d4030 	push	{r4, r5, lr}
  5f33dc:	e1a04001 	mov	r4, r1
  5f33e0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f33e4:	e2801004 	add	r1, r0, #4	; 0x4
  5f33e8:	e3a03000 	mov	r3, #0	; 0x0
  5f33ec:	e1a05000 	mov	r5, r0
  5f33f0:	e594c000 	ldr	ip, [r4]
  5f33f4:	e1a00004 	mov	r0, r4
  5f33f8:	e3a02004 	mov	r2, #4	; 0x4
  5f33fc:	e1a0e00f 	mov	lr, pc
  5f3400:	e59cf014 	ldr	pc, [ip, #20]
  5f3404:	e3a03001 	mov	r3, #1	; 0x1
  5f3408:	e3530000 	cmp	r3, #0	; 0x0
  5f340c:	e58d3004 	str	r3, [sp, #4]
  5f3410:	1a00000f 	bne	5f3454 <_ZN4Data16MissionObjective4readEP11IStreamBase+0x7c>
  5f3414:	e2853005 	add	r3, r5, #5	; 0x5
  5f3418:	e2852006 	add	r2, r5, #6	; 0x6
  5f341c:	e5d20001 	ldrb	r0, [r2, #1]
  5f3420:	e1530002 	cmp	r3, r2
  5f3424:	e5531001 	ldrb	r1, [r3, #-1]
  5f3428:	e0201001 	eor	r1, r0, r1
  5f342c:	e5431001 	strb	r1, [r3, #-1]
  5f3430:	e5d20001 	ldrb	r0, [r2, #1]
  5f3434:	e0211000 	eor	r1, r1, r0
  5f3438:	e5c21001 	strb	r1, [r2, #1]
  5f343c:	e5530001 	ldrb	r0, [r3, #-1]
  5f3440:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3444:	e0211000 	eor	r1, r1, r0
  5f3448:	e5431001 	strb	r1, [r3, #-1]
  5f344c:	e2833001 	add	r3, r3, #1	; 0x1
  5f3450:	3afffff1 	bcc	5f341c <_ZN4Data16MissionObjective4readEP11IStreamBase+0x44>
  5f3454:	e2855008 	add	r5, r5, #8	; 0x8
  5f3458:	e1a00004 	mov	r0, r4
  5f345c:	e594c000 	ldr	ip, [r4]
  5f3460:	e1a01005 	mov	r1, r5
  5f3464:	e3a02004 	mov	r2, #4	; 0x4
  5f3468:	e3a03000 	mov	r3, #0	; 0x0
  5f346c:	e1a0e00f 	mov	lr, pc
  5f3470:	e59cf014 	ldr	pc, [ip, #20]
  5f3474:	e1a00005 	mov	r0, r5
  5f3478:	ebfd52d2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f347c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f3480:	e8bd8030 	pop	{r4, r5, pc}
