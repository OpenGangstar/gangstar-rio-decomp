/* _ZN23ExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEEPKvb
 * ExtraDataHandlingPolicy::loadExtraData(glitch::scene::SStreamBatchSegmentInternal<SSegmentExtPtr>&, unsigned int, glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>*, void const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7150
 * Address: 0x0052e2b8  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7150
 * Status: analysis listing
 */

0052e2b8 <_ZN23ExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEEPKvb>:
  52e2b8:	e92d4070 	push	{r4, r5, r6, lr}
  52e2bc:	e59f407c 	ldr	r4, [pc, #124]	; 52e340 <_ZN23ExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEEPKvb+0x88>
  52e2c0:	e24dd018 	sub	sp, sp, #24	; 0x18
  52e2c4:	e59fc078 	ldr	ip, [pc, #120]	; 52e344 <_ZN23ExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEEPKvb+0x8c>
  52e2c8:	e08f4004 	add	r4, pc, r4
  52e2cc:	e1a05001 	mov	r5, r1
  52e2d0:	e5dde02c 	ldrb	lr, [sp, #44]
  52e2d4:	e1a00001 	mov	r0, r1
  52e2d8:	e58d3008 	str	r3, [sp, #8]
  52e2dc:	e3a03000 	mov	r3, #0	; 0x0
  52e2e0:	e58d3010 	str	r3, [sp, #16]
  52e2e4:	e28d1004 	add	r1, sp, #4	; 0x4
  52e2e8:	e59d3028 	ldr	r3, [sp, #40]
  52e2ec:	e1a06002 	mov	r6, r2
  52e2f0:	e794c00c 	ldr	ip, [r4, ip]
  52e2f4:	e5cde00c 	strb	lr, [sp, #12]
  52e2f8:	e28cc008 	add	ip, ip, #8	; 0x8
  52e2fc:	e58d3014 	str	r3, [sp, #20]
  52e300:	e58dc004 	str	ip, [sp, #4]
  52e304:	ebffff05 	bl	52df20 <_ZN22ExtraDataHandlingThing13loadExtraDataER14SSegmentExtPtrR10ReadStreamj>
  52e308:	e5953000 	ldr	r3, [r5]
  52e30c:	e3530000 	cmp	r3, #0	; 0x0
  52e310:	0a000007 	beq	52e334 <_ZN23ExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEEPKvb+0x7c>
  52e314:	e1a00003 	mov	r0, r3
  52e318:	e5836014 	str	r6, [r3, #20]
  52e31c:	e59f3024 	ldr	r3, [pc, #36]	; 52e348 <_ZN23ExtraDataHandlingPolicy13loadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEEPKvb+0x90>
  52e320:	e7943003 	ldr	r3, [r4, r3]
  52e324:	e5932000 	ldr	r2, [r3]
  52e328:	e2822001 	add	r2, r2, #1	; 0x1
  52e32c:	e5832000 	str	r2, [r3]
  52e330:	ebfffed8 	bl	52de98 <_ZN22ExtraDataHandlingThing13AddSegmentExtER11SSegmentExt>
  52e334:	e59d0010 	ldr	r0, [sp, #16]
  52e338:	e28dd018 	add	sp, sp, #24	; 0x18
  52e33c:	e8bd8070 	pop	{r4, r5, r6, pc}
  52e340:	009571dc 	.word	0x009571dc
  52e344:	00004af4 	.word	0x00004af4
  52e348:	000038c0 	.word	0x000038c0
