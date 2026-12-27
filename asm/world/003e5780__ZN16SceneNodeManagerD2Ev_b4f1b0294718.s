/* _ZN16SceneNodeManagerD2Ev
 * SceneNodeManager::~SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7900
 * Address: 0x003e5780  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 7900
 * Status: analysis listing
 */

003e5780 <_ZN16SceneNodeManagerD2Ev>:
  3e5780:	e92d4010 	push	{r4, lr}
  3e5784:	e1a04000 	mov	r4, r0
  3e5788:	eb000055 	bl	3e58e4 <_ZN16SceneNodeManager8tearDownEv>
  3e578c:	e5940018 	ldr	r0, [r4, #24]
  3e5790:	e3500000 	cmp	r0, #0	; 0x0
  3e5794:	0a000001 	beq	3e57a0 <_ZN16SceneNodeManagerD2Ev+0x20>
  3e5798:	e3a01000 	mov	r1, #0	; 0x0
  3e579c:	ebfe9af7 	bl	38c380 <_Z10CustomFreePvi>
  3e57a0:	e1a00004 	mov	r0, r4
  3e57a4:	e5941008 	ldr	r1, [r4, #8]
  3e57a8:	eb008275 	bl	406184 <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E>
  3e57ac:	e1a00004 	mov	r0, r4
  3e57b0:	e8bd8010 	pop	{r4, pc}
