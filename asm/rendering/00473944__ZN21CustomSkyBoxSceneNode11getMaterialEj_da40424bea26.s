/* _ZN21CustomSkyBoxSceneNode11getMaterialEj
 * CustomSkyBoxSceneNode::getMaterial(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21336
 * Address: 0x00473944  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 21336
 * Status: analysis listing
 */

00473944 <_ZN21CustomSkyBoxSceneNode11getMaterialEj>:
  473944:	e3510000 	cmp	r1, #0	; 0x0
  473948:	02800f59 	addeq	r0, r0, #356	; 0x164
  47394c:	12800e16 	addne	r0, r0, #352	; 0x160
  473950:	e12fff1e 	bx	lr
