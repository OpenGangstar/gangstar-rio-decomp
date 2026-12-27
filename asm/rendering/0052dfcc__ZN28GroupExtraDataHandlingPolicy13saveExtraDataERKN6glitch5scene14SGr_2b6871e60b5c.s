/* _ZN28GroupExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPKNS1_10CBatchMeshIS3_23ExtraDataHandlingPolicyEERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb
 * GroupExtraDataHandlingPolicy::saveExtraData(glitch::scene::SGroupInternal<SSegmentExtPtr, SSegmentExtPtr> const&, glitch::scene::CBatchMesh<SSegmentExtPtr, ExtraDataHandlingPolicy> const*, boost::intrusive_ptr<glitch::io::IWriteFile> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32023
 * Address: 0x0052dfcc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GroupExtraDataHandlingPolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32023
 * Status: analysis listing
 */

0052dfcc <_ZN28GroupExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPKNS1_10CBatchMeshIS3_23ExtraDataHandlingPolicyEERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb>:
  52dfcc:	e59fc044 	ldr	ip, [pc, #68]	; 52e018 <_ZN28GroupExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPKNS1_10CBatchMeshIS3_23ExtraDataHandlingPolicyEERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb+0x4c>
  52dfd0:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  52dfd4:	e59fe040 	ldr	lr, [pc, #64]	; 52e01c <_ZN28GroupExtraDataHandlingPolicy13saveExtraDataERKN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPKNS1_10CBatchMeshIS3_23ExtraDataHandlingPolicyEERKN5boost13intrusive_ptrINS0_2io10IWriteFileEEEb+0x50>
  52dfd8:	e08fc00c 	add	ip, pc, ip
  52dfdc:	e5922000 	ldr	r2, [r2]
  52dfe0:	e24dd014 	sub	sp, sp, #20	; 0x14
  52dfe4:	e79ce00e 	ldr	lr, [ip, lr]
  52dfe8:	e1a0100d 	mov	r1, sp
  52dfec:	e5cd3004 	strb	r3, [sp, #4]
  52dff0:	e3a03000 	mov	r3, #0	; 0x0
  52dff4:	e58d200c 	str	r2, [sp, #12]
  52dff8:	e28ee008 	add	lr, lr, #8	; 0x8
  52dffc:	e58d3008 	str	r3, [sp, #8]
  52e000:	e58de000 	str	lr, [sp]
  52e004:	e5900000 	ldr	r0, [r0]
  52e008:	ebffffaf 	bl	52decc <_ZN22ExtraDataHandlingThing13saveExtraDataEPK11SSegmentExtR15WriteFileStream>
  52e00c:	e59d0008 	ldr	r0, [sp, #8]
  52e010:	e28dd014 	add	sp, sp, #20	; 0x14
  52e014:	e8bd8000 	pop	{pc}
  52e018:	009574cc 	.word	0x009574cc
  52e01c:	000039f0 	.word	0x000039f0
