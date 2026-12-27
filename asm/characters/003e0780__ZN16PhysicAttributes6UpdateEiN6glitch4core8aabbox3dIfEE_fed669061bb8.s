/* _ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE
 * PhysicAttributes::Update(int, glitch::core::aabbox3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4495
 * Address: 0x003e0780  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 4495
 * Status: analysis listing
 */

003e0780 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE>:
  3e0780:	e590309c 	ldr	r3, [r0, #156]
  3e0784:	e3530000 	cmp	r3, #0	; 0x0
  3e0788:	c0611003 	rsbgt	r1, r1, r3
  3e078c:	e59f307c 	ldr	r3, [pc, #124]	; 3e0810 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE+0x90>
  3e0790:	c580109c 	strgt	r1, [r0, #156]
  3e0794:	ed927a00 	flds	s14, [r2]
  3e0798:	e59f1074 	ldr	r1, [pc, #116]	; 3e0814 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE+0x94>
  3e079c:	e79f3003 	ldr	r3, [pc, r3]
  3e07a0:	ed837a00 	fsts	s14, [r3]
  3e07a4:	e79f1001 	ldr	r1, [pc, r1]
  3e07a8:	edd17a00 	flds	s15, [r1]
  3e07ac:	ee774a67 	fsubs	s9, s14, s15
  3e07b0:	ed927a01 	flds	s14, [r2, #4]
  3e07b4:	ed837a01 	fsts	s14, [r3, #4]
  3e07b8:	edd25a02 	flds	s11, [r2, #8]
  3e07bc:	edc35a02 	fsts	s11, [r3, #8]
  3e07c0:	ed926a03 	flds	s12, [r2, #12]
  3e07c4:	ed836a03 	fsts	s12, [r3, #12]
  3e07c8:	edd26a04 	flds	s13, [r2, #16]
  3e07cc:	edc36a04 	fsts	s13, [r3, #16]
  3e07d0:	ed925a05 	flds	s10, [r2, #20]
  3e07d4:	e59f203c 	ldr	r2, [pc, #60]	; 3e0818 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE+0x98>
  3e07d8:	e79f2002 	ldr	r2, [pc, r2]
  3e07dc:	e5920000 	ldr	r0, [r2]
  3e07e0:	ee376a86 	fadds	s12, s15, s12
  3e07e4:	edc34a00 	fsts	s9, [r3]
  3e07e8:	ee755ae7 	fsubs	s11, s11, s15
  3e07ec:	ed836a03 	fsts	s12, [r3, #12]
  3e07f0:	ee776aa6 	fadds	s13, s15, s13
  3e07f4:	edc35a02 	fsts	s11, [r3, #8]
  3e07f8:	ee376a85 	fadds	s12, s15, s10
  3e07fc:	edc36a04 	fsts	s13, [r3, #16]
  3e0800:	ee777a67 	fsubs	s15, s14, s15
  3e0804:	ed836a05 	fsts	s12, [r3, #20]
  3e0808:	edc37a01 	fsts	s15, [r3, #4]
  3e080c:	ea000276 	b	3e11ec <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode>
  3e0810:	00aa9150 	.word	0x00aa9150
  3e0814:	00aa90d4 	.word	0x00aa90d4
  3e0818:	00aa7930 	.word	0x00aa7930
