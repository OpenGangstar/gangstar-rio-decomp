/* _ZN24CustomBillboardSceneNodeC2ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE
 * CustomBillboardSceneNode::CustomBillboardSceneNode(glitch::collada::CColladaDatabase const&, glitch::collada::SNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9277
 * Address: 0x0046d3cc  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9277
 * Status: analysis listing
 */

0046d3cc <_ZN24CustomBillboardSceneNodeC2ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE>:
  46d3cc:	e92d4070 	push	{r4, r5, r6, lr}
  46d3d0:	e1a04001 	mov	r4, r1
  46d3d4:	e2811004 	add	r1, r1, #4	; 0x4
  46d3d8:	e1a05000 	mov	r5, r0
  46d3dc:	e1a06003 	mov	r6, r3
  46d3e0:	eb0d802b 	bl	7cd494 <_ZN6glitch7collada14CRootSceneNodeC2ERKNS0_16CColladaDatabaseE>
  46d3e4:	e5942000 	ldr	r2, [r4]
  46d3e8:	e3a03000 	mov	r3, #0	; 0x0
  46d3ec:	e1a00005 	mov	r0, r5
  46d3f0:	e1a01003 	mov	r1, r3
  46d3f4:	e5852000 	str	r2, [r5]
  46d3f8:	e594c034 	ldr	ip, [r4, #52]
  46d3fc:	e512201c 	ldr	r2, [r2, #-28]
  46d400:	e785c002 	str	ip, [r5, r2]
  46d404:	e5952000 	ldr	r2, [r5]
  46d408:	e594c038 	ldr	ip, [r4, #56]
  46d40c:	e512200c 	ldr	r2, [r2, #-12]
  46d410:	e785c002 	str	ip, [r5, r2]
  46d414:	e5856138 	str	r6, [r5, #312]
  46d418:	e5c531b0 	strb	r3, [r5, #432]
  46d41c:	e5c531b1 	strb	r3, [r5, #433]
  46d420:	e58531b4 	str	r3, [r5, #436]
  46d424:	e58531b8 	str	r3, [r5, #440]
  46d428:	e58531bc 	str	r3, [r5, #444]
  46d42c:	e58531c0 	str	r3, [r5, #448]
  46d430:	eb00002e 	bl	46d4f0 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE>
  46d434:	e1a00005 	mov	r0, r5
  46d438:	e8bd8070 	pop	{r4, r5, r6, pc}
