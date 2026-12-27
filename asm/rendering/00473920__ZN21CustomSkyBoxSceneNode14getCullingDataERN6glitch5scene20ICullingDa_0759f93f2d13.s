/* _ZN21CustomSkyBoxSceneNode14getCullingDataERN6glitch5scene20ICullingDataConsumerE
 * CustomSkyBoxSceneNode::getCullingData(glitch::scene::ICullingDataConsumer&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19701
 * Address: 0x00473920  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 19701
 * Status: analysis listing
 */

00473920 <_ZN21CustomSkyBoxSceneNode14getCullingDataERN6glitch5scene20ICullingDataConsumerE>:
  473920:	e1a03001 	mov	r3, r1
  473924:	e3a02000 	mov	r2, #0	; 0x0
  473928:	e92d4010 	push	{r4, lr}
  47392c:	e1a01000 	mov	r1, r0
  473930:	e1a00003 	mov	r0, r3
  473934:	e5933000 	ldr	r3, [r3]
  473938:	e1a0e00f 	mov	lr, pc
  47393c:	e593f008 	ldr	pc, [r3, #8]
  473940:	e8bd8010 	pop	{r4, pc}
