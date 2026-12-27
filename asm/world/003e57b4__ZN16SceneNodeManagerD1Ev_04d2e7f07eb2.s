/* _ZN16SceneNodeManagerD1Ev
 * SceneNodeManager::~SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10851
 * Address: 0x003e57b4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 10851
 * Status: analysis listing
 */

003e57b4 <_ZN16SceneNodeManagerD1Ev>:
  3e57b4:	e92d4010 	push	{r4, lr}
  3e57b8:	e1a04000 	mov	r4, r0
  3e57bc:	eb000048 	bl	3e58e4 <_ZN16SceneNodeManager8tearDownEv>
  3e57c0:	e5940018 	ldr	r0, [r4, #24]
  3e57c4:	e3500000 	cmp	r0, #0	; 0x0
  3e57c8:	0a000001 	beq	3e57d4 <_ZN16SceneNodeManagerD1Ev+0x20>
  3e57cc:	e3a01000 	mov	r1, #0	; 0x0
  3e57d0:	ebfe9aea 	bl	38c380 <_Z10CustomFreePvi>
  3e57d4:	e1a00004 	mov	r0, r4
  3e57d8:	e5941008 	ldr	r1, [r4, #8]
  3e57dc:	eb008268 	bl	406184 <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E>
  3e57e0:	e1a00004 	mov	r0, r4
  3e57e4:	e8bd8010 	pop	{r4, pc}
