/* _ZN4Data9PropShoot4readEP11IStreamBase
 * Data::PropShoot::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21556
 * Address: 0x005f65c0  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PropShoot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21556
 * Status: analysis listing
 */

005f65c0 <_ZN4Data9PropShoot4readEP11IStreamBase>:
  5f65c0:	e92d4070 	push	{r4, r5, r6, lr}
  5f65c4:	e1a04001 	mov	r4, r1
  5f65c8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f65cc:	e2801004 	add	r1, r0, #4	; 0x4
  5f65d0:	e3a03000 	mov	r3, #0	; 0x0
  5f65d4:	e1a05000 	mov	r5, r0
  5f65d8:	e594c000 	ldr	ip, [r4]
  5f65dc:	e1a00004 	mov	r0, r4
  5f65e0:	e3a02004 	mov	r2, #4	; 0x4
  5f65e4:	e1a0e00f 	mov	lr, pc
  5f65e8:	e59cf014 	ldr	pc, [ip, #20]
  5f65ec:	e3a03001 	mov	r3, #1	; 0x1
  5f65f0:	e3530000 	cmp	r3, #0	; 0x0
  5f65f4:	e58d3000 	str	r3, [sp]
  5f65f8:	1a00000f 	bne	5f663c <_ZN4Data9PropShoot4readEP11IStreamBase+0x7c>
  5f65fc:	e2853005 	add	r3, r5, #5	; 0x5
  5f6600:	e2852006 	add	r2, r5, #6	; 0x6
  5f6604:	e5d20001 	ldrb	r0, [r2, #1]
  5f6608:	e1530002 	cmp	r3, r2
  5f660c:	e5531001 	ldrb	r1, [r3, #-1]
  5f6610:	e0201001 	eor	r1, r0, r1
  5f6614:	e5431001 	strb	r1, [r3, #-1]
  5f6618:	e5d20001 	ldrb	r0, [r2, #1]
  5f661c:	e0211000 	eor	r1, r1, r0
  5f6620:	e5c21001 	strb	r1, [r2, #1]
  5f6624:	e5530001 	ldrb	r0, [r3, #-1]
  5f6628:	e2422001 	sub	r2, r2, #1	; 0x1
  5f662c:	e0211000 	eor	r1, r1, r0
  5f6630:	e5431001 	strb	r1, [r3, #-1]
  5f6634:	e2833001 	add	r3, r3, #1	; 0x1
  5f6638:	3afffff1 	bcc	5f6604 <_ZN4Data9PropShoot4readEP11IStreamBase+0x44>
  5f663c:	e28d6004 	add	r6, sp, #4	; 0x4
  5f6640:	e3a02004 	mov	r2, #4	; 0x4
  5f6644:	e3a03000 	mov	r3, #0	; 0x0
  5f6648:	e594c000 	ldr	ip, [r4]
  5f664c:	e1a00004 	mov	r0, r4
  5f6650:	e1a01006 	mov	r1, r6
  5f6654:	e1a0e00f 	mov	lr, pc
  5f6658:	e59cf014 	ldr	pc, [ip, #20]
  5f665c:	e2855008 	add	r5, r5, #8	; 0x8
  5f6660:	e1a00006 	mov	r0, r6
  5f6664:	eb007ecd 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6668:	e59d1004 	ldr	r1, [sp, #4]
  5f666c:	e1a00005 	mov	r0, r5
  5f6670:	ebfd48ac 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f6674:	e1a00005 	mov	r0, r5
  5f6678:	eb008619 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f667c:	e59d2004 	ldr	r2, [sp, #4]
  5f6680:	e3a03000 	mov	r3, #0	; 0x0
  5f6684:	e1a01000 	mov	r1, r0
  5f6688:	e1a00004 	mov	r0, r4
  5f668c:	ebf66363 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f6690:	e28dd008 	add	sp, sp, #8	; 0x8
  5f6694:	e8bd8070 	pop	{r4, r5, r6, pc}
