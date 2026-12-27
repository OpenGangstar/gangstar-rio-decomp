/* _ZN9Character5DressEPN6glitch5scene10ISceneNodeE
 * Character::Dress(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18046
 * Address: 0x0056378c  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 18046
 * Status: analysis listing
 */

0056378c <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE>:
  56378c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  563790:	e1a06001 	mov	r6, r1
  563794:	ebfffffa 	bl	563784 <_ZN9Character18GetModularSkinMeshEv>
  563798:	e3a04000 	mov	r4, #0	; 0x0
  56379c:	e1a05000 	mov	r5, r0
  5637a0:	e1a00006 	mov	r0, r6
  5637a4:	ebffffa5 	bl	563640 <_Z18GetModularSkinMeshPN6glitch5scene10ISceneNodeE>
  5637a8:	e1a06000 	mov	r6, r0
  5637ac:	e1a00005 	mov	r0, r5
  5637b0:	eb09a4d8 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  5637b4:	e1a01004 	mov	r1, r4
  5637b8:	e1540000 	cmp	r4, r0
  5637bc:	e1a00005 	mov	r0, r5
  5637c0:	e2844001 	add	r4, r4, #1	; 0x1
  5637c4:	2a000024 	bcs	56385c <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE+0xd0>
  5637c8:	eb09a4c8 	bl	7ccaf0 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode15getCategoryNameEi>
  5637cc:	e1a07000 	mov	r7, r0
  5637d0:	e1a00005 	mov	r0, r5
  5637d4:	e1a01007 	mov	r1, r7
  5637d8:	eb09a4c2 	bl	7ccae8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getCategoryIdEPKc>
  5637dc:	e1a01007 	mov	r1, r7
  5637e0:	e1a08000 	mov	r8, r0
  5637e4:	e1a00006 	mov	r0, r6
  5637e8:	eb09a4be 	bl	7ccae8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getCategoryIdEPKc>
  5637ec:	e3500000 	cmp	r0, #0	; 0x0
  5637f0:	a3580000 	cmpge	r8, #0	; 0x0
  5637f4:	e1a07000 	mov	r7, r0
  5637f8:	baffffeb 	blt	5637ac <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE+0x20>
  5637fc:	e1a01008 	mov	r1, r8
  563800:	e1a00005 	mov	r0, r5
  563804:	eb09a4bd 	bl	7ccb00 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode18getCurrentModuleIdEi>
  563808:	e1a01008 	mov	r1, r8
  56380c:	e2502000 	subs	r2, r0, #0	; 0x0
  563810:	e1a00005 	mov	r0, r5
  563814:	baffffe4 	blt	5637ac <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE+0x20>
  563818:	eb09a4bc 	bl	7ccb10 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode13getModuleNameEii>
  56381c:	e1a01000 	mov	r1, r0
  563820:	e1a00006 	mov	r0, r6
  563824:	eb09a4b3 	bl	7ccaf8 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode11getModuleIdEPKc>
  563828:	e1a01007 	mov	r1, r7
  56382c:	e3a03001 	mov	r3, #1	; 0x1
  563830:	e2502000 	subs	r2, r0, #0	; 0x0
  563834:	e1a00006 	mov	r0, r6
  563838:	baffffdb 	blt	5637ac <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE+0x20>
  56383c:	eb09a4b9 	bl	7ccb28 <_ZN6glitch7collada28CModularSkinnedMeshSceneNode17setCategoryModuleEiib>
  563840:	e1a00005 	mov	r0, r5
  563844:	eb09a4b3 	bl	7ccb18 <_ZNK6glitch7collada28CModularSkinnedMeshSceneNode16getCategoryCountEv>
  563848:	e1a01004 	mov	r1, r4
  56384c:	e1540000 	cmp	r4, r0
  563850:	e1a00005 	mov	r0, r5
  563854:	e2844001 	add	r4, r4, #1	; 0x1
  563858:	3affffda 	bcc	5637c8 <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE+0x3c>
  56385c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
