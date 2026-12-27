/* _Z11FindBipNodePN6glitch5scene10ISceneNodeE
 * FindBipNode(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7438
 * Address: 0x00559678  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:FindBipNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7438
 * Status: analysis listing
 */

00559678 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE>:
  559678:	e92d4070 	push	{r4, r5, r6, lr}
  55967c:	e5903000 	ldr	r3, [r0]
  559680:	e1a04000 	mov	r4, r0
  559684:	e1a0e00f 	mov	lr, pc
  559688:	e593f038 	ldr	pc, [r3, #56]
  55968c:	e59f104c 	ldr	r1, [pc, #76]	; 5596e0 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE+0x68>
  559690:	e08f1001 	add	r1, pc, r1
  559694:	ebf85f18 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  559698:	e3500000 	cmp	r0, #0	; 0x0
  55969c:	05b450dc 	ldreq	r5, [r4, #220]!
  5596a0:	0a000002 	beq	5596b0 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE+0x38>
  5596a4:	e1a00004 	mov	r0, r4
  5596a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5596ac:	e5955000 	ldr	r5, [r5]
  5596b0:	e1540005 	cmp	r4, r5
  5596b4:	e2450004 	sub	r0, r5, #4	; 0x4
  5596b8:	0a000006 	beq	5596d8 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE+0x60>
  5596bc:	e3550000 	cmp	r5, #0	; 0x0
  5596c0:	01a00005 	moveq	r0, r5
  5596c4:	ebffffeb 	bl	559678 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE>
  5596c8:	e3500000 	cmp	r0, #0	; 0x0
  5596cc:	0afffff6 	beq	5596ac <_Z11FindBipNodePN6glitch5scene10ISceneNodeE+0x34>
  5596d0:	e1a04000 	mov	r4, r0
  5596d4:	eafffff2 	b	5596a4 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE+0x2c>
  5596d8:	e3a04000 	mov	r4, #0	; 0x0
  5596dc:	eafffff0 	b	5596a4 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE+0x2c>
  5596e0:	007f2884 	.word	0x007f2884
