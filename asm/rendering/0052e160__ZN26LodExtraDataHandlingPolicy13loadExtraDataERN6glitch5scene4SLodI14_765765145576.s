/* _ZN26LodExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb
 * LodExtraDataHandlingPolicy::loadExtraData(glitch::scene::SLod<SSegmentExtPtr>&, unsigned int, glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>*, boost::intrusive_ptr<glitch::io::IReadFile> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3852
 * Address: 0x0052e160  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LodExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3852
 * Status: analysis listing
 */

0052e160 <_ZN26LodExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb>:
  52e160:	e92d4070 	push	{r4, r5, r6, lr}
  52e164:	e59f40a8 	ldr	r4, [pc, #168]	; 52e214 <_ZN26LodExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xb4>
  52e168:	e24dd018 	sub	sp, sp, #24	; 0x18
  52e16c:	e59fc0a4 	ldr	ip, [pc, #164]	; 52e218 <_ZN26LodExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xb8>
  52e170:	e08f4004 	add	r4, pc, r4
  52e174:	e593e000 	ldr	lr, [r3]
  52e178:	e5dd3028 	ldrb	r3, [sp, #40]
  52e17c:	e1a05000 	mov	r5, r0
  52e180:	e794c00c 	ldr	ip, [r4, ip]
  52e184:	e1a06002 	mov	r6, r2
  52e188:	e28d1004 	add	r1, sp, #4	; 0x4
  52e18c:	e3e02000 	mvn	r2, #0	; 0x0
  52e190:	e5cd300c 	strb	r3, [sp, #12]
  52e194:	e28cc008 	add	ip, ip, #8	; 0x8
  52e198:	e3a03000 	mov	r3, #0	; 0x0
  52e19c:	e58de014 	str	lr, [sp, #20]
  52e1a0:	e58d3010 	str	r3, [sp, #16]
  52e1a4:	e58dc004 	str	ip, [sp, #4]
  52e1a8:	e58d6008 	str	r6, [sp, #8]
  52e1ac:	ebffff5b 	bl	52df20 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj>
  52e1b0:	e5953000 	ldr	r3, [r5]
  52e1b4:	e3530000 	cmp	r3, #0	; 0x0
  52e1b8:	0a000012 	beq	52e208 <_ZN26LodExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xa8>
  52e1bc:	e5836010 	str	r6, [r3, #16]
  52e1c0:	e5953004 	ldr	r3, [r5, #4]
  52e1c4:	e5952008 	ldr	r2, [r5, #8]
  52e1c8:	e1530002 	cmp	r3, r2
  52e1cc:	15932000 	ldrne	r2, [r3]
  52e1d0:	15953000 	ldrne	r3, [r5]
  52e1d4:	15832014 	strne	r2, [r3, #20]
  52e1d8:	e59f303c 	ldr	r3, [pc, #60]	; 52e21c <_ZN26LodExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xbc>
  52e1dc:	e5952000 	ldr	r2, [r5]
  52e1e0:	e7941003 	ldr	r1, [r4, r3]
  52e1e4:	e59f3034 	ldr	r3, [pc, #52]	; 52e220 <_ZN26LodExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEERKN5boost13intrusive_ptrINS0_2io9IReadFileEEEb+0xc0>
  52e1e8:	e5911000 	ldr	r1, [r1]
  52e1ec:	e7943003 	ldr	r3, [r4, r3]
  52e1f0:	e5821024 	str	r1, [r2, #36]
  52e1f4:	e5932000 	ldr	r2, [r3]
  52e1f8:	e2822001 	add	r2, r2, #1	; 0x1
  52e1fc:	e5832000 	str	r2, [r3]
  52e200:	e5950000 	ldr	r0, [r5]
  52e204:	ebffff23 	bl	52de98 <_ZN22ExtraDataHandlingThing13AddSegmentExtER11SSegmentExt>
  52e208:	e59d0010 	ldr	r0, [sp, #16]
  52e20c:	e28dd018 	add	sp, sp, #24	; 0x18
  52e210:	e8bd8070 	pop	{r4, r5, r6, pc}
  52e214:	00957334 	.word	0x00957334
  52e218:	00001d64 	.word	0x00001d64
  52e21c:	00001e78 	.word	0x00001e78
  52e220:	00001ac8 	.word	0x00001ac8
