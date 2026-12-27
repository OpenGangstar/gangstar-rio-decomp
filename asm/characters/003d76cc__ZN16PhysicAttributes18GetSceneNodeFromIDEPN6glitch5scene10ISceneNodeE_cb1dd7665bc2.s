/* _ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi
 * PhysicAttributes::GetSceneNodeFromID(glitch::scene::ISceneNode*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12633
 * Address: 0x003d76cc  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 12633
 * Status: analysis listing
 */

003d76cc <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi>:
  3d76cc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3d76d0:	e1a06000 	mov	r6, r0
  3d76d4:	e5913000 	ldr	r3, [r1]
  3d76d8:	e1a00001 	mov	r0, r1
  3d76dc:	e1a07001 	mov	r7, r1
  3d76e0:	e1a05002 	mov	r5, r2
  3d76e4:	e59140dc 	ldr	r4, [r1, #220]
  3d76e8:	e1a0e00f 	mov	lr, pc
  3d76ec:	e593f060 	ldr	pc, [r3, #96]
  3d76f0:	e1500005 	cmp	r0, r5
  3d76f4:	128770dc 	addne	r7, r7, #220	; 0xdc
  3d76f8:	1a000009 	bne	3d7724 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x58>
  3d76fc:	e1a00007 	mov	r0, r7
  3d7700:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3d7704:	e3540000 	cmp	r4, #0	; 0x0
  3d7708:	e1a00006 	mov	r0, r6
  3d770c:	01a01004 	moveq	r1, r4
  3d7710:	e1a02005 	mov	r2, r5
  3d7714:	ebffffec 	bl	3d76cc <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi>
  3d7718:	e3500000 	cmp	r0, #0	; 0x0
  3d771c:	1a000006 	bne	3d773c <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x70>
  3d7720:	e5944000 	ldr	r4, [r4]
  3d7724:	e1570004 	cmp	r7, r4
  3d7728:	e2441004 	sub	r1, r4, #4	; 0x4
  3d772c:	1afffff4 	bne	3d7704 <_ZN16PhysicAttributes18GetSceneNodeFromIDEPN6glitch5scene10ISceneNodeEi+0x38>
  3d7730:	e3a07000 	mov	r7, #0	; 0x0
  3d7734:	e1a00007 	mov	r0, r7
  3d7738:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3d773c:	e1a07000 	mov	r7, r0
  3d7740:	e1a00007 	mov	r0, r7
  3d7744:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
