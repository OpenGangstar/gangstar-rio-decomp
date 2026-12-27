/* _Z7getMeshPN6glitch5scene10ISceneNodeE
 * getMesh(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72
 * Address: 0x004f6960  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:getMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 72
 * Status: analysis listing
 */

004f6960 <_Z7getMeshPN6glitch5scene10ISceneNodeE>:
  4f6960:	e59f20a0 	ldr	r2, [pc, #160]	; 4f6a08 <_Z7getMeshPN6glitch5scene10ISceneNodeE+0xa8>
  4f6964:	e3500000 	cmp	r0, #0	; 0x0
  4f6968:	e92d4070 	push	{r4, r5, r6, lr}
  4f696c:	e08f2002 	add	r2, pc, r2
  4f6970:	e1a04000 	mov	r4, r0
  4f6974:	e24dd010 	sub	sp, sp, #16	; 0x10
  4f6978:	e8920007 	ldm	r2, {r0, r1, r2}
  4f697c:	e1a0300d 	mov	r3, sp
  4f6980:	e8830007 	stm	r3, {r0, r1, r2}
  4f6984:	1a000002 	bne	4f6994 <_Z7getMeshPN6glitch5scene10ISceneNodeE+0x34>
  4f6988:	e3a00000 	mov	r0, #0	; 0x0
  4f698c:	e28dd010 	add	sp, sp, #16	; 0x10
  4f6990:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f6994:	e28d500c 	add	r5, sp, #12	; 0xc
  4f6998:	e1a01004 	mov	r1, r4
  4f699c:	e1a00005 	mov	r0, r5
  4f69a0:	e59d2000 	ldr	r2, [sp]
  4f69a4:	eb068813 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  4f69a8:	e59d600c 	ldr	r6, [sp, #12]
  4f69ac:	e3560000 	cmp	r6, #0	; 0x0
  4f69b0:	0a000005 	beq	4f69cc <_Z7getMeshPN6glitch5scene10ISceneNodeE+0x6c>
  4f69b4:	e5963000 	ldr	r3, [r6]
  4f69b8:	e513000c 	ldr	r0, [r3, #-12]
  4f69bc:	e0860000 	add	r0, r6, r0
  4f69c0:	ebfa4b05 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f69c4:	e1a00006 	mov	r0, r6
  4f69c8:	eaffffef 	b	4f698c <_Z7getMeshPN6glitch5scene10ISceneNodeE+0x2c>
  4f69cc:	e1a00005 	mov	r0, r5
  4f69d0:	e1a01004 	mov	r1, r4
  4f69d4:	e59d2004 	ldr	r2, [sp, #4]
  4f69d8:	eb068806 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  4f69dc:	e59d600c 	ldr	r6, [sp, #12]
  4f69e0:	e3560000 	cmp	r6, #0	; 0x0
  4f69e4:	1afffff2 	bne	4f69b4 <_Z7getMeshPN6glitch5scene10ISceneNodeE+0x54>
  4f69e8:	e1a00005 	mov	r0, r5
  4f69ec:	e1a01004 	mov	r1, r4
  4f69f0:	e59d2008 	ldr	r2, [sp, #8]
  4f69f4:	eb0687ff 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  4f69f8:	e59d600c 	ldr	r6, [sp, #12]
  4f69fc:	e3560000 	cmp	r6, #0	; 0x0
  4f6a00:	1affffeb 	bne	4f69b4 <_Z7getMeshPN6glitch5scene10ISceneNodeE+0x54>
  4f6a04:	eaffffdf 	b	4f6988 <_Z7getMeshPN6glitch5scene10ISceneNodeE+0x28>
  4f6a08:	0084e370 	.word	0x0084e370
