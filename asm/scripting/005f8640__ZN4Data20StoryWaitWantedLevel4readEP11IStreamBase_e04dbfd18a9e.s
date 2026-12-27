/* _ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase
 * Data::StoryWaitWantedLevel::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15343
 * Address: 0x005f8640  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitWantedLevel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15343
 * Status: analysis listing
 */

005f8640 <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase>:
  5f8640:	e92d4070 	push	{r4, r5, r6, lr}
  5f8644:	e1a04001 	mov	r4, r1
  5f8648:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f864c:	e2801004 	add	r1, r0, #4	; 0x4
  5f8650:	e3a03000 	mov	r3, #0	; 0x0
  5f8654:	e1a05000 	mov	r5, r0
  5f8658:	e594c000 	ldr	ip, [r4]
  5f865c:	e1a00004 	mov	r0, r4
  5f8660:	e3a02004 	mov	r2, #4	; 0x4
  5f8664:	e1a0e00f 	mov	lr, pc
  5f8668:	e59cf014 	ldr	pc, [ip, #20]
  5f866c:	e3a03001 	mov	r3, #1	; 0x1
  5f8670:	e3530000 	cmp	r3, #0	; 0x0
  5f8674:	e58d3004 	str	r3, [sp, #4]
  5f8678:	1a00000f 	bne	5f86bc <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase+0x7c>
  5f867c:	e2853005 	add	r3, r5, #5	; 0x5
  5f8680:	e2852006 	add	r2, r5, #6	; 0x6
  5f8684:	e5d20001 	ldrb	r0, [r2, #1]
  5f8688:	e1530002 	cmp	r3, r2
  5f868c:	e5531001 	ldrb	r1, [r3, #-1]
  5f8690:	e0201001 	eor	r1, r0, r1
  5f8694:	e5431001 	strb	r1, [r3, #-1]
  5f8698:	e5d20001 	ldrb	r0, [r2, #1]
  5f869c:	e0211000 	eor	r1, r1, r0
  5f86a0:	e5c21001 	strb	r1, [r2, #1]
  5f86a4:	e5530001 	ldrb	r0, [r3, #-1]
  5f86a8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f86ac:	e0211000 	eor	r1, r1, r0
  5f86b0:	e5431001 	strb	r1, [r3, #-1]
  5f86b4:	e2833001 	add	r3, r3, #1	; 0x1
  5f86b8:	3afffff1 	bcc	5f8684 <_ZN4Data20StoryWaitWantedLevel4readEP11IStreamBase+0x44>
  5f86bc:	e285600c 	add	r6, r5, #12	; 0xc
  5f86c0:	e594c000 	ldr	ip, [r4]
  5f86c4:	e3a02001 	mov	r2, #1	; 0x1
  5f86c8:	e3a03000 	mov	r3, #0	; 0x0
  5f86cc:	e1a00004 	mov	r0, r4
  5f86d0:	e2851008 	add	r1, r5, #8	; 0x8
  5f86d4:	e1a0e00f 	mov	lr, pc
  5f86d8:	e59cf014 	ldr	pc, [ip, #20]
  5f86dc:	e1a00004 	mov	r0, r4
  5f86e0:	e594c000 	ldr	ip, [r4]
  5f86e4:	e1a01006 	mov	r1, r6
  5f86e8:	e3a02004 	mov	r2, #4	; 0x4
  5f86ec:	e3a03000 	mov	r3, #0	; 0x0
  5f86f0:	e1a0e00f 	mov	lr, pc
  5f86f4:	e59cf014 	ldr	pc, [ip, #20]
  5f86f8:	e1a00006 	mov	r0, r6
  5f86fc:	ebfd3e31 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8700:	e28dd008 	add	sp, sp, #8	; 0x8
  5f8704:	e8bd8070 	pop	{r4, r5, r6, pc}
