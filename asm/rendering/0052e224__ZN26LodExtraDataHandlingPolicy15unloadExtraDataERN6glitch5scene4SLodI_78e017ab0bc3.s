/* _ZN26LodExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE
 * LodExtraDataHandlingPolicy::unloadExtraData(glitch::scene::SLod<SSegmentExtPtr>&, glitch::scene::CStreamedBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14572
 * Address: 0x0052e224  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LodExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14572
 * Status: analysis listing
 */

0052e224 <_ZN26LodExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>:
  52e224:	e92d4010 	push	{r4, lr}
  52e228:	e1a04000 	mov	r4, r0
  52e22c:	e5900000 	ldr	r0, [r0]
  52e230:	e3500000 	cmp	r0, #0	; 0x0
  52e234:	0a000005 	beq	52e250 <_ZN26LodExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE+0x2c>
  52e238:	e59f301c 	ldr	r3, [pc, #28]	; 52e25c <_ZN26LodExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE+0x38>
  52e23c:	e79f3003 	ldr	r3, [pc, r3]
  52e240:	e5932000 	ldr	r2, [r3]
  52e244:	e2422001 	sub	r2, r2, #1	; 0x1
  52e248:	e5832000 	str	r2, [r3]
  52e24c:	ebffff19 	bl	52deb8 <_ZN22ExtraDataHandlingThing16RemoveSegmentExtER11SSegmentExt>
  52e250:	e3a03000 	mov	r3, #0	; 0x0
  52e254:	e5843000 	str	r3, [r4]
  52e258:	e8bd8010 	pop	{r4, pc}
  52e25c:	00958d30 	.word	0x00958d30
