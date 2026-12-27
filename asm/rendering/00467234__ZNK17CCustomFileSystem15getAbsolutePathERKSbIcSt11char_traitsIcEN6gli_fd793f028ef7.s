/* _ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE
 * CCustomFileSystem::getAbsolutePath(std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23093
 * Address: 0x00467234  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomFileSystem; source candidate from embedded path
 * Source file candidate: CCustomFileSystem.cpp
 * Section: .text
 * Alias symbol indices: 23093
 * Status: analysis listing
 */

00467234 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE>:
  467234:	e59f10c4 	ldr	r1, [pc, #196]	; 467300 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xcc>
  467238:	e92d4030 	push	{r4, r5, lr}
  46723c:	e08f1001 	add	r1, pc, r1
  467240:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  467244:	e1a04000 	mov	r4, r0
  467248:	e1a00002 	mov	r0, r2
  46724c:	e1a05002 	mov	r5, r2
  467250:	eb00e28b 	bl	49fc84 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x21e4>
  467254:	e3700001 	cmn	r0, #1	; 0x1
  467258:	0a00001c 	beq	4672d0 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x9c>
  46725c:	e5950000 	ldr	r0, [r5]
  467260:	e510e00c 	ldr	lr, [r0, #-12]
  467264:	e35e0000 	cmp	lr, #0	; 0x0
  467268:	01a0300e 	moveq	r3, lr
  46726c:	01a01000 	moveq	r1, r0
  467270:	0a000007 	beq	467294 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x60>
  467274:	e080100e 	add	r1, r0, lr
  467278:	e1a0300e 	mov	r3, lr
  46727c:	e1a02001 	mov	r2, r1
  467280:	e572c001 	ldrb	ip, [r2, #-1]!
  467284:	e35c002f 	cmp	ip, #47	; 0x2f
  467288:	0a000017 	beq	4672ec <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xb8>
  46728c:	e2533001 	subs	r3, r3, #1	; 0x1
  467290:	1afffffa 	bne	467280 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x4c>
  467294:	e0800003 	add	r0, r0, r3
  467298:	e28d2014 	add	r2, sp, #20	; 0x14
  46729c:	eb00aa7e 	bl	491c9c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE12_S_constructIPcEES9_T_SA_RKS6_>
  4672a0:	e28d100c 	add	r1, sp, #12	; 0xc
  4672a4:	e28d2010 	add	r2, sp, #16	; 0x10
  4672a8:	e240500c 	sub	r5, r0, #12	; 0xc
  4672ac:	e1a00005 	mov	r0, r5
  4672b0:	eb00a80a 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  4672b4:	e28d1008 	add	r1, sp, #8	; 0x8
  4672b8:	e5840000 	str	r0, [r4]
  4672bc:	e1a00005 	mov	r0, r5
  4672c0:	ebfe7732 	bl	404f90 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep10_M_disposeERKS6_>
  4672c4:	e1a00004 	mov	r0, r4
  4672c8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4672cc:	e8bd8030 	pop	{r4, r5, pc}
  4672d0:	e5950000 	ldr	r0, [r5]
  4672d4:	e1a0100d 	mov	r1, sp
  4672d8:	e28d2004 	add	r2, sp, #4	; 0x4
  4672dc:	e240000c 	sub	r0, r0, #12	; 0xc
  4672e0:	eb00a7fe 	bl	4912e0 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep7_M_grabERKS6_SA_>
  4672e4:	e5840000 	str	r0, [r4]
  4672e8:	eafffff5 	b	4672c4 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x90>
  4672ec:	e15e0003 	cmp	lr, r3
  4672f0:	2affffe7 	bcs	467294 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0x60>
  4672f4:	e59f0008 	ldr	r0, [pc, #8]	; 467304 <_ZNK17CCustomFileSystem15getAbsolutePathERKSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEE+0xd0>
  4672f8:	e08f0000 	add	r0, pc, r0
  4672fc:	eb1f4957 	bl	c39860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1724>
  467300:	008d099c 	.word	0x008d099c
  467304:	008d08e8 	.word	0x008d08e8
