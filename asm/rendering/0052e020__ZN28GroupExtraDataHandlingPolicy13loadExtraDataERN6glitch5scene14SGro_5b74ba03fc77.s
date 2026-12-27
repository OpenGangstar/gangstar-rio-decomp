/* _ZN28GroupExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb
 * GroupExtraDataHandlingPolicy::loadExtraData(glitch::scene::SGroupInternal<SSegmentExtPtr, SSegmentExtPtr>&, glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>*, boost::intrusive_ptr<glitch::io::IReadFile> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8505
 * Address: 0x0052e020  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GroupExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8505
 * Status: analysis listing
 */

0052e020 <_ZN28GroupExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb>:
  52e020:	e92d4030 	push	{r4, r5, lr}
  52e024:	e59f4090 	ldr	r4, [pc, #144]	; 52e0bc <_ZN28GroupExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0x9c>
  52e028:	e59fc090 	ldr	ip, [pc, #144]	; 52e0c0 <_ZN28GroupExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xa0>
  52e02c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  52e030:	e08f4004 	add	r4, pc, r4
  52e034:	e592e000 	ldr	lr, [r2]
  52e038:	e58d1008 	str	r1, [sp, #8]
  52e03c:	e3e02000 	mvn	r2, #0	; 0x0
  52e040:	e794c00c 	ldr	ip, [r4, ip]
  52e044:	e28d1004 	add	r1, sp, #4	; 0x4
  52e048:	e1a05000 	mov	r5, r0
  52e04c:	e5cd300c 	strb	r3, [sp, #12]
  52e050:	e28cc008 	add	ip, ip, #8	; 0x8
  52e054:	e3a03000 	mov	r3, #0	; 0x0
  52e058:	e58de014 	str	lr, [sp, #20]
  52e05c:	e58d3010 	str	r3, [sp, #16]
  52e060:	e58dc004 	str	ip, [sp, #4]
  52e064:	ebffffad 	bl	52df20 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj>
  52e068:	e59f2054 	ldr	r2, [pc, #84]	; 52e0c4 <_ZN28GroupExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xa4>
  52e06c:	e5953000 	ldr	r3, [r5]
  52e070:	e595101c 	ldr	r1, [r5, #28]
  52e074:	e7942002 	ldr	r2, [r4, r2]
  52e078:	e3530000 	cmp	r3, #0	; 0x0
  52e07c:	e5821000 	str	r1, [r2]
  52e080:	0a00000a 	beq	52e0b0 <_ZN28GroupExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0x90>
  52e084:	e5831024 	str	r1, [r3, #36]
  52e088:	e1a00003 	mov	r0, r3
  52e08c:	e59f1034 	ldr	r1, [pc, #52]	; 52e0c8 <_ZN28GroupExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xa8>
  52e090:	e595c01c 	ldr	ip, [r5, #28]
  52e094:	e7941001 	ldr	r1, [r4, r1]
  52e098:	e583c024 	str	ip, [r3, #36]
  52e09c:	e582c000 	str	ip, [r2]
  52e0a0:	e5913000 	ldr	r3, [r1]
  52e0a4:	e2833001 	add	r3, r3, #1	; 0x1
  52e0a8:	e5813000 	str	r3, [r1]
  52e0ac:	ebffff79 	bl	52de98 <_ZN22ExtraDataHandlingThing13AddSegmentExtER11SSegmentExt>
  52e0b0:	e59d0010 	ldr	r0, [sp, #16]
  52e0b4:	e28dd01c 	add	sp, sp, #28	; 0x1c
  52e0b8:	e8bd8030 	pop	{r4, r5, pc}
  52e0bc:	00957474 	.word	0x00957474
  52e0c0:	00001d64 	.word	0x00001d64
  52e0c4:	00001e78 	.word	0x00001e78
  52e0c8:	00003570 	.word	0x00003570
