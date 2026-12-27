/* _ZN23ExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEE
 * ExtraDataHandlingPolicy::unloadExtraData(glitch::scene::SStreamBatchSegmentInternal<SSegmentExtPtr>&, unsigned int, glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23201
 * Address: 0x0052e34c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23201
 * Status: analysis listing
 */

0052e34c <_ZN23ExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEE>:
  52e34c:	e5910000 	ldr	r0, [r1]
  52e350:	e92d4010 	push	{r4, lr}
  52e354:	e3500000 	cmp	r0, #0	; 0x0
  52e358:	e1a04001 	mov	r4, r1
  52e35c:	0a000005 	beq	52e378 <_ZN23ExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEE+0x2c>
  52e360:	e59f301c 	ldr	r3, [pc, #28]	; 52e384 <_ZN23ExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene27SStreamBatchSegmentInternalI14SSegmentExtPtrEEjPNS1_18CStreamedBatchMeshIS3_S_NS1_25SProactiveMemoryAllocatorEEE+0x38>
  52e364:	e79f3003 	ldr	r3, [pc, r3]
  52e368:	e5932000 	ldr	r2, [r3]
  52e36c:	e2422001 	sub	r2, r2, #1	; 0x1
  52e370:	e5832000 	str	r2, [r3]
  52e374:	ebfffecf 	bl	52deb8 <_ZN22ExtraDataHandlingThing16RemoveSegmentExtER11SSegmentExt>
  52e378:	e3a03000 	mov	r3, #0	; 0x0
  52e37c:	e5843000 	str	r3, [r4]
  52e380:	e8bd8010 	pop	{r4, pc}
  52e384:	0095aa00 	.word	0x0095aa00
