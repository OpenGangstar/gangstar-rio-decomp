/* _ZN14CStreamTexture15findTexturePathERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSbIcS1_N6glitch4core10SAllocatorIcLNS7_6memory13E_MEMORY_HINTE0EEEE
 * CStreamTexture::findTexturePath(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13587
 * Address: 0x004770c4  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 13587
 * Status: analysis listing
 */

004770c4 <_ZN14CStreamTexture15findTexturePathERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSbIcS1_N6glitch4core10SAllocatorIcLNS7_6memory13E_MEMORY_HINTE0EEEE>:
  4770c4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4770c8:	e1a04000 	mov	r4, r0
  4770cc:	e5910000 	ldr	r0, [r1]
  4770d0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4770d4:	e5943078 	ldr	r3, [r4, #120]
  4770d8:	e1a06002 	mov	r6, r2
  4770dc:	e1530000 	cmp	r3, r0
  4770e0:	0a00000a 	beq	477110 <_ZN14CStreamTexture15findTexturePathERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSbIcS1_N6glitch4core10SAllocatorIcLNS7_6memory13E_MEMORY_HINTE0EEEE+0x4c>
  4770e4:	e28d5004 	add	r5, sp, #4	; 0x4
  4770e8:	e1a0200d 	mov	r2, sp
  4770ec:	e1a01005 	mov	r1, r5
  4770f0:	e240000c 	sub	r0, r0, #12	; 0xc
  4770f4:	ebfe37e9 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  4770f8:	e1a01005 	mov	r1, r5
  4770fc:	e1a07000 	mov	r7, r0
  477100:	e5940078 	ldr	r0, [r4, #120]
  477104:	e240000c 	sub	r0, r0, #12	; 0xc
  477108:	ebfe37d4 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47710c:	e5847078 	str	r7, [r4, #120]
  477110:	e59f1020 	ldr	r1, [pc, #32]	; 477138 <_ZN14CStreamTexture15findTexturePathERKSbIcSt11char_traitsIcE13GameAllocatorIcEERKSbIcS1_N6glitch4core10SAllocatorIcLNS7_6memory13E_MEMORY_HINTE0EEEE+0x74>
  477114:	e2844078 	add	r4, r4, #120	; 0x78
  477118:	e1a00004 	mov	r0, r4
  47711c:	e08f1001 	add	r1, pc, r1
  477120:	eb00a942 	bl	4a1630 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3b90>
  477124:	e1a00004 	mov	r0, r4
  477128:	e5961000 	ldr	r1, [r6]
  47712c:	eb00a93f 	bl	4a1630 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3b90>
  477130:	e28dd00c 	add	sp, sp, #12	; 0xc
  477134:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  477138:	0091f6c0 	.word	0x0091f6c0
