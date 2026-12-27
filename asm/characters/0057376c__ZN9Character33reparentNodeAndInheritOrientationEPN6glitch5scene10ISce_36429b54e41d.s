/* _ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE
 * Character::reparentNodeAndInheritOrientation(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29025
 * Address: 0x0057376c  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29025
 * Status: analysis listing
 */

0057376c <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE>:
  57376c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  573770:	e5904024 	ldr	r4, [r0, #36]
  573774:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  573778:	e1a05001 	mov	r5, r1
  57377c:	e3540000 	cmp	r4, #0	; 0x0
  573780:	13510000 	cmpne	r1, #0	; 0x0
  573784:	1a000001 	bne	573790 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE+0x24>
  573788:	e28dd04c 	add	sp, sp, #76	; 0x4c
  57378c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  573790:	e5913000 	ldr	r3, [r1]
  573794:	e28d6048 	add	r6, sp, #72	; 0x48
  573798:	e3a01001 	mov	r1, #1	; 0x1
  57379c:	e5937070 	ldr	r7, [r3, #112]
  5737a0:	e5264004 	str	r4, [r6, #-4]!
  5737a4:	e5943000 	ldr	r3, [r4]
  5737a8:	e513000c 	ldr	r0, [r3, #-12]
  5737ac:	e2800004 	add	r0, r0, #4	; 0x4
  5737b0:	e0840000 	add	r0, r4, r0
  5737b4:	ebf84d21 	bl	386c40 <__aeabi_uwrite8+0x610>
  5737b8:	e1a00005 	mov	r0, r5
  5737bc:	e1a01006 	mov	r1, r6
  5737c0:	e12fff37 	blx	r7
  5737c4:	e59d3044 	ldr	r3, [sp, #68]
  5737c8:	e3530000 	cmp	r3, #0	; 0x0
  5737cc:	0a000003 	beq	5737e0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE+0x74>
  5737d0:	e5932000 	ldr	r2, [r3]
  5737d4:	e512000c 	ldr	r0, [r2, #-12]
  5737d8:	e0830000 	add	r0, r3, r0
  5737dc:	ebf8577e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5737e0:	e3a05000 	mov	r5, #0	; 0x0
  5737e4:	e3a02040 	mov	r2, #64	; 0x40
  5737e8:	e1a01005 	mov	r1, r5
  5737ec:	e1a0000d 	mov	r0, sp
  5737f0:	ebf7f4de 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5737f4:	eeb77a00 	fconsts	s14, #112
  5737f8:	e1a0100d 	mov	r1, sp
  5737fc:	e1a00004 	mov	r0, r4
  573800:	e5cd5040 	strb	r5, [sp, #64]
  573804:	e1a0600d 	mov	r6, sp
  573808:	eeff7a00 	fconsts	s15, #240
  57380c:	ed8d7a0f 	fsts	s14, [sp, #60]
  573810:	ed8d7a0a 	fsts	s14, [sp, #40]
  573814:	edcd7a05 	fsts	s15, [sp, #20]
  573818:	edcd7a00 	fsts	s15, [sp]
  57381c:	eb049188 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  573820:	e1a00004 	mov	r0, r4
  573824:	e1a01005 	mov	r1, r5
  573828:	eb049534 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  57382c:	eaffffd5 	b	573788 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE+0x1c>
