/* _ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi
 * LightZoneInfo::getLightValues(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >, long long, glitch::video::SColor&, glitch::video::SColor&, glitch::video::SColor&, glitch::core::vector3d<float>&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8160
 * Address: 0x00510638  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8160
 * Status: analysis listing
 */

00510638 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi>:
  510638:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  51063c:	e5918000 	ldr	r8, [r1]
  510640:	e1a07003 	mov	r7, r3
  510644:	e24dd020 	sub	sp, sp, #32	; 0x20
  510648:	e248800c 	sub	r8, r8, #12	; 0xc
  51064c:	e1a04000 	mov	r4, r0
  510650:	e1a06002 	mov	r6, r2
  510654:	e5983008 	ldr	r3, [r8, #8]
  510658:	e3530000 	cmp	r3, #0	; 0x0
  51065c:	ba00001d 	blt	5106d8 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0xa0>
  510660:	e59f30c4 	ldr	r3, [pc, #196]	; 51072c <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0xf4>
  510664:	e79f5003 	ldr	r5, [pc, r3]
  510668:	e1580005 	cmp	r8, r5
  51066c:	1a000021 	bne	5106f8 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0xc0>
  510670:	e288800c 	add	r8, r8, #12	; 0xc
  510674:	e28d1020 	add	r1, sp, #32	; 0x20
  510678:	e1a00004 	mov	r0, r4
  51067c:	e5218008 	str	r8, [r1, #-8]!
  510680:	ebffffcc 	bl	5105b8 <_ZN13LightZoneInfo13getIdFromNameESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  510684:	e59dc038 	ldr	ip, [sp, #56]
  510688:	e1a02006 	mov	r2, r6
  51068c:	e1a03007 	mov	r3, r7
  510690:	e58dc000 	str	ip, [sp]
  510694:	e59dc03c 	ldr	ip, [sp, #60]
  510698:	e58dc004 	str	ip, [sp, #4]
  51069c:	e59dc040 	ldr	ip, [sp, #64]
  5106a0:	e58dc008 	str	ip, [sp, #8]
  5106a4:	e59dc044 	ldr	ip, [sp, #68]
  5106a8:	e58dc00c 	str	ip, [sp, #12]
  5106ac:	e59dc048 	ldr	ip, [sp, #72]
  5106b0:	e58dc010 	str	ip, [sp, #16]
  5106b4:	e1a01000 	mov	r1, r0
  5106b8:	e1a00004 	mov	r0, r4
  5106bc:	eb00001c 	bl	510734 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi>
  5106c0:	e59d4018 	ldr	r4, [sp, #24]
  5106c4:	e244400c 	sub	r4, r4, #12	; 0xc
  5106c8:	e1540005 	cmp	r4, r5
  5106cc:	1a00000d 	bne	510708 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0xd0>
  5106d0:	e28dd020 	add	sp, sp, #32	; 0x20
  5106d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5106d8:	e1a00008 	mov	r0, r8
  5106dc:	e28d101c 	add	r1, sp, #28	; 0x1c
  5106e0:	e3a02000 	mov	r2, #0	; 0x0
  5106e4:	ebfbe7b5 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5106e8:	e59f3040 	ldr	r3, [pc, #64]	; 510730 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0xf8>
  5106ec:	e79f5003 	ldr	r5, [pc, r3]
  5106f0:	e1a08000 	mov	r8, r0
  5106f4:	eaffffde 	b	510674 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0x3c>
  5106f8:	e2880008 	add	r0, r8, #8	; 0x8
  5106fc:	e3a01001 	mov	r1, #1	; 0x1
  510700:	eb1dce3f 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  510704:	eaffffd9 	b	510670 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0x38>
  510708:	e2840008 	add	r0, r4, #8	; 0x8
  51070c:	e3e01000 	mvn	r1, #0	; 0x0
  510710:	eb1dcdf2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  510714:	e3500000 	cmp	r0, #0	; 0x0
  510718:	caffffec 	bgt	5106d0 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0x98>
  51071c:	e1a00004 	mov	r0, r4
  510720:	e3a01000 	mov	r1, #0	; 0x0
  510724:	ebf9ef15 	bl	38c380 <_Z10CustomFreePvi>
  510728:	eaffffe8 	b	5106d0 <_ZN13LightZoneInfo14getLightValuesESbIcSt11char_traitsIcE13GameAllocatorIcEExRN6glitch5video6SColorES8_S8_RNS5_4core8vector3dIfEEi+0x98>
  51072c:	00978ff8 	.word	0x00978ff8
  510730:	00978f70 	.word	0x00978f70
