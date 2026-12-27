/* _ZN28GroupExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE
 * GroupExtraDataHandlingPolicy::unloadExtraData(glitch::scene::SGroupInternal<SSegmentExtPtr, SSegmentExtPtr>&, glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35730
 * Address: 0x0052e0cc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GroupExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35730
 * Status: analysis listing
 */

0052e0cc <_ZN28GroupExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>:
  52e0cc:	e92d4010 	push	{r4, lr}
  52e0d0:	e1a04000 	mov	r4, r0
  52e0d4:	e5900000 	ldr	r0, [r0]
  52e0d8:	e3500000 	cmp	r0, #0	; 0x0
  52e0dc:	0a000005 	beq	52e0f8 <_ZN28GroupExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE+0x2c>
  52e0e0:	e59f301c 	ldr	r3, [pc, #28]	; 52e104 <_ZN28GroupExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE+0x38>
  52e0e4:	e79f3003 	ldr	r3, [pc, r3]
  52e0e8:	e5932000 	ldr	r2, [r3]
  52e0ec:	e2422001 	sub	r2, r2, #1	; 0x1
  52e0f0:	e5832000 	str	r2, [r3]
  52e0f4:	ebffff6f 	bl	52deb8 <_ZN22ExtraDataHandlingThing16RemoveSegmentExtER11SSegmentExt>
  52e0f8:	e3a03000 	mov	r3, #0	; 0x0
  52e0fc:	e5843000 	str	r3, [r4]
  52e100:	e8bd8010 	pop	{r4, pc}
  52e104:	0095a930 	.word	0x0095a930
