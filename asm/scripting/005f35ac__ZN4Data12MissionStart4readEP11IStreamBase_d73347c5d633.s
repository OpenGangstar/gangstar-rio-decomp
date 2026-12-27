/* _ZN4Data12MissionStart4readEP11IStreamBase
 * Data::MissionStart::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31308
 * Address: 0x005f35ac  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::MissionStart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31308
 * Status: analysis listing
 */

005f35ac <_ZN4Data12MissionStart4readEP11IStreamBase>:
  5f35ac:	e92d4070 	push	{r4, r5, r6, lr}
  5f35b0:	e1a04001 	mov	r4, r1
  5f35b4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f35b8:	e2801004 	add	r1, r0, #4	; 0x4
  5f35bc:	e3a03000 	mov	r3, #0	; 0x0
  5f35c0:	e1a05000 	mov	r5, r0
  5f35c4:	e594c000 	ldr	ip, [r4]
  5f35c8:	e1a00004 	mov	r0, r4
  5f35cc:	e3a02004 	mov	r2, #4	; 0x4
  5f35d0:	e1a0e00f 	mov	lr, pc
  5f35d4:	e59cf014 	ldr	pc, [ip, #20]
  5f35d8:	e3a03001 	mov	r3, #1	; 0x1
  5f35dc:	e3530000 	cmp	r3, #0	; 0x0
  5f35e0:	e58d3004 	str	r3, [sp, #4]
  5f35e4:	1a00000f 	bne	5f3628 <_ZN4Data12MissionStart4readEP11IStreamBase+0x7c>
  5f35e8:	e2853005 	add	r3, r5, #5	; 0x5
  5f35ec:	e2852006 	add	r2, r5, #6	; 0x6
  5f35f0:	e5d20001 	ldrb	r0, [r2, #1]
  5f35f4:	e1530002 	cmp	r3, r2
  5f35f8:	e5531001 	ldrb	r1, [r3, #-1]
  5f35fc:	e0201001 	eor	r1, r0, r1
  5f3600:	e5431001 	strb	r1, [r3, #-1]
  5f3604:	e5d20001 	ldrb	r0, [r2, #1]
  5f3608:	e0211000 	eor	r1, r1, r0
  5f360c:	e5c21001 	strb	r1, [r2, #1]
  5f3610:	e5530001 	ldrb	r0, [r3, #-1]
  5f3614:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3618:	e0211000 	eor	r1, r1, r0
  5f361c:	e5431001 	strb	r1, [r3, #-1]
  5f3620:	e2833001 	add	r3, r3, #1	; 0x1
  5f3624:	3afffff1 	bcc	5f35f0 <_ZN4Data12MissionStart4readEP11IStreamBase+0x44>
  5f3628:	e2856008 	add	r6, r5, #8	; 0x8
  5f362c:	e594c000 	ldr	ip, [r4]
  5f3630:	e3a02004 	mov	r2, #4	; 0x4
  5f3634:	e3a03000 	mov	r3, #0	; 0x0
  5f3638:	e1a00004 	mov	r0, r4
  5f363c:	e1a01006 	mov	r1, r6
  5f3640:	e1a0e00f 	mov	lr, pc
  5f3644:	e59cf014 	ldr	pc, [ip, #20]
  5f3648:	e1a00006 	mov	r0, r6
  5f364c:	ebfd525d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3650:	e594c000 	ldr	ip, [r4]
  5f3654:	e3a02001 	mov	r2, #1	; 0x1
  5f3658:	e3a03000 	mov	r3, #0	; 0x0
  5f365c:	e1a00004 	mov	r0, r4
  5f3660:	e285100c 	add	r1, r5, #12	; 0xc
  5f3664:	e1a0e00f 	mov	lr, pc
  5f3668:	e59cf014 	ldr	pc, [ip, #20]
  5f366c:	e1a00004 	mov	r0, r4
  5f3670:	e285100d 	add	r1, r5, #13	; 0xd
  5f3674:	e594c000 	ldr	ip, [r4]
  5f3678:	e3a02001 	mov	r2, #1	; 0x1
  5f367c:	e3a03000 	mov	r3, #0	; 0x0
  5f3680:	e1a0e00f 	mov	lr, pc
  5f3684:	e59cf014 	ldr	pc, [ip, #20]
  5f3688:	e28dd008 	add	sp, sp, #8	; 0x8
  5f368c:	e8bd8070 	pop	{r4, r5, r6, pc}
