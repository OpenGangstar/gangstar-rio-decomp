/* _ZN26LodExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb
 * LodExtraDataHandlingPolicy::saveExtraData(glitch::scene::SLod<SSegmentExtPtr> const&, unsigned int, glitch::scene::ISegmentedMesh*, boost::intrusive_ptr<glitch::io::IWriteFile> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2579
 * Address: 0x0052e108  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LodExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2579
 * Status: analysis listing
 */

0052e108 <_ZN26LodExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb>:
  52e108:	e59f2048 	ldr	r2, [pc, #72]	; 52e158 <_ZN26LodExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb+0x50>
  52e10c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  52e110:	e59fc044 	ldr	ip, [pc, #68]	; 52e15c <_ZN26LodExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene4SLodI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb+0x54>
  52e114:	e24dd014 	sub	sp, sp, #20	; 0x14
  52e118:	e08f2002 	add	r2, pc, r2
  52e11c:	e5933000 	ldr	r3, [r3]
  52e120:	e1a0100d 	mov	r1, sp
  52e124:	e5dde018 	ldrb	lr, [sp, #24]
  52e128:	e792c00c 	ldr	ip, [r2, ip]
  52e12c:	e3a02000 	mov	r2, #0	; 0x0
  52e130:	e58d300c 	str	r3, [sp, #12]
  52e134:	e58d2008 	str	r2, [sp, #8]
  52e138:	e28cc008 	add	ip, ip, #8	; 0x8
  52e13c:	e5cde004 	strb	lr, [sp, #4]
  52e140:	e58dc000 	str	ip, [sp]
  52e144:	e5900000 	ldr	r0, [r0]
  52e148:	ebffff5f 	bl	52decc <_ZN22ExtraDataHandlingThing13saveExtraDataEPK11SSegmentExtR15WriteFileStream>
  52e14c:	e59d0008 	ldr	r0, [sp, #8]
  52e150:	e28dd014 	add	sp, sp, #20	; 0x14
  52e154:	e8bd8000 	pop	{pc}
  52e158:	0095738c 	.word	0x0095738c
  52e15c:	000039f0 	.word	0x000039f0
