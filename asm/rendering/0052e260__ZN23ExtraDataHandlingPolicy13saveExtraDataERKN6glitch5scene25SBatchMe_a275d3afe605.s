/* _ZN23ExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene25SBatchMeshSegmentInternalI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb
 * ExtraDataHandlingPolicy::saveExtraData(glitch::scene::SBatchMeshSegmentInternal<SSegmentExtPtr> const&, unsigned int, glitch::scene::ISegmentedMesh*, boost::intrusive_ptr<glitch::io::IWriteFile> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35053
 * Address: 0x0052e260  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35053
 * Status: analysis listing
 */

0052e260 <_ZN23ExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene25SBatchMeshSegmentInternalI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb>:
  52e260:	e59f2048 	ldr	r2, [pc, #72]	; 52e2b0 <_ZN23ExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene25SBatchMeshSegmentInternalI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb+0x50>
  52e264:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  52e268:	e59fc044 	ldr	ip, [pc, #68]	; 52e2b4 <_ZN23ExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene25SBatchMeshSegmentInternalI14SSegmentExtPtrEEjPNS1_14ISegmentedMeshERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb+0x54>
  52e26c:	e24dd014 	sub	sp, sp, #20	; 0x14
  52e270:	e08f2002 	add	r2, pc, r2
  52e274:	e5933000 	ldr	r3, [r3]
  52e278:	e1a0100d 	mov	r1, sp
  52e27c:	e5dde018 	ldrb	lr, [sp, #24]
  52e280:	e792c00c 	ldr	ip, [r2, ip]
  52e284:	e3a02000 	mov	r2, #0	; 0x0
  52e288:	e58d300c 	str	r3, [sp, #12]
  52e28c:	e58d2008 	str	r2, [sp, #8]
  52e290:	e28cc008 	add	ip, ip, #8	; 0x8
  52e294:	e5cde004 	strb	lr, [sp, #4]
  52e298:	e58dc000 	str	ip, [sp]
  52e29c:	e5900000 	ldr	r0, [r0]
  52e2a0:	ebffff09 	bl	52decc <_ZN22ExtraDataHandlingThing13saveExtraDataEPK11SSegmentExtR15WriteFileStream>
  52e2a4:	e59d0008 	ldr	r0, [sp, #8]
  52e2a8:	e28dd014 	add	sp, sp, #20	; 0x14
  52e2ac:	e8bd8000 	pop	{pc}
  52e2b0:	00957234 	.word	0x00957234
  52e2b4:	000039f0 	.word	0x000039f0
