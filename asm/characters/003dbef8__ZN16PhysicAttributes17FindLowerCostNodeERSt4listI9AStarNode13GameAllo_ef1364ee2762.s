/* _ZN16PhysicAttributes17FindLowerCostNodeERSt4listI9AStarNode13GameAllocatorIS1_EEPSt14_List_iteratorIS1_E
 * PhysicAttributes::FindLowerCostNode(std::list<AStarNode, GameAllocator<AStarNode> >&, std::_List_iterator<AStarNode>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8622
 * Address: 0x003dbef8  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 8622
 * Status: analysis listing
 */

003dbef8 <_ZN16PhysicAttributes17FindLowerCostNodeERSt4listI9AStarNode13GameAllocatorIS1_EEPSt14_List_iteratorIS1_E>:
  3dbef8:	e1a01000 	mov	r1, r0
  3dbefc:	ed9f7a1b 	flds	s14, [pc, #108]
  3dbf00:	e5920000 	ldr	r0, [r2]
  3dbf04:	ea000006 	b	3dbf24 <_ZN16PhysicAttributes17FindLowerCostNodeERSt4listI9AStarNode13GameAllocatorIS1_EEPSt14_List_iteratorIS1_E+0x2c>
  3dbf08:	edd07a04 	flds	s15, [r0, #16]
  3dbf0c:	eef47ac7 	fcmpes	s15, s14
  3dbf10:	eef1fa10 	fmstat
  3dbf14:	5ef07a47 	fcpyspl	s15, s14
  3dbf18:	45830000 	strmi	r0, [r3]
  3dbf1c:	e5900000 	ldr	r0, [r0]
  3dbf20:	eeb07a67 	fcpys	s14, s15
  3dbf24:	e1500002 	cmp	r0, r2
  3dbf28:	1afffff6 	bne	3dbf08 <_ZN16PhysicAttributes17FindLowerCostNodeERSt4listI9AStarNode13GameAllocatorIS1_EEPSt14_List_iteratorIS1_E+0x10>
  3dbf2c:	e5933000 	ldr	r3, [r3]
  3dbf30:	e1a00001 	mov	r0, r1
  3dbf34:	e5932008 	ldr	r2, [r3, #8]
  3dbf38:	e5812000 	str	r2, [r1]
  3dbf3c:	e593200c 	ldr	r2, [r3, #12]
  3dbf40:	e5812004 	str	r2, [r1, #4]
  3dbf44:	edd37a04 	flds	s15, [r3, #16]
  3dbf48:	edc17a02 	fsts	s15, [r1, #8]
  3dbf4c:	edd37a05 	flds	s15, [r3, #20]
  3dbf50:	edc17a03 	fsts	s15, [r1, #12]
  3dbf54:	e1d321b8 	ldrh	r2, [r3, #24]
  3dbf58:	e1c121b0 	strh	r2, [r1, #16]
  3dbf5c:	e1d321ba 	ldrh	r2, [r3, #26]
  3dbf60:	e1c121b2 	strh	r2, [r1, #18]
  3dbf64:	e1d331bc 	ldrh	r3, [r3, #28]
  3dbf68:	e1c131b4 	strh	r3, [r1, #20]
  3dbf6c:	e12fff1e 	bx	lr
  3dbf70:	7f7fffff 	.word	0x7f7fffff
