/* _Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi
 * ParseSceneNodeList(glitch::scene::ISceneNode&, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31827
 * Address: 0x005d6e7c  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParseSceneNodeList
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31827
 * Status: analysis listing
 */

005d6e7c <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi>:
  5d6e7c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5d6e80:	e1a07000 	mov	r7, r0
  5d6e84:	e59fa080 	ldr	sl, [pc, #128]	; 5d6f0c <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x90>
  5d6e88:	e1a08001 	mov	r8, r1
  5d6e8c:	e5b740dc 	ldr	r4, [r7, #220]!
  5d6e90:	e08fa00a 	add	sl, pc, sl
  5d6e94:	e1570004 	cmp	r7, r4
  5d6e98:	e2445004 	sub	r5, r4, #4	; 0x4
  5d6e9c:	0a000014 	beq	5d6ef4 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x78>
  5d6ea0:	e3540000 	cmp	r4, #0	; 0x0
  5d6ea4:	01a05004 	moveq	r5, r4
  5d6ea8:	e1a00005 	mov	r0, r5
  5d6eac:	e5953000 	ldr	r3, [r5]
  5d6eb0:	e1a0e00f 	mov	lr, pc
  5d6eb4:	e593f038 	ldr	pc, [r3, #56]
  5d6eb8:	e1a0100a 	mov	r1, sl
  5d6ebc:	ebf6690e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5d6ec0:	e3500000 	cmp	r0, #0	; 0x0
  5d6ec4:	e1a00008 	mov	r0, r8
  5d6ec8:	0a00000a 	beq	5d6ef8 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x7c>
  5d6ecc:	e5953000 	ldr	r3, [r5]
  5d6ed0:	e5936054 	ldr	r6, [r3, #84]
  5d6ed4:	ebffffd5 	bl	5d6e30 <_Z13IsNeonVisibleRi>
  5d6ed8:	e1a01000 	mov	r1, r0
  5d6edc:	e1a00005 	mov	r0, r5
  5d6ee0:	e12fff36 	blx	r6
  5d6ee4:	e5944000 	ldr	r4, [r4]
  5d6ee8:	e1570004 	cmp	r7, r4
  5d6eec:	e2445004 	sub	r5, r4, #4	; 0x4
  5d6ef0:	1affffea 	bne	5d6ea0 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x24>
  5d6ef4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5d6ef8:	e1a00005 	mov	r0, r5
  5d6efc:	e1a01008 	mov	r1, r8
  5d6f00:	ebffffdd 	bl	5d6e7c <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi>
  5d6f04:	e5944000 	ldr	r4, [r4]
  5d6f08:	eafffff6 	b	5d6ee8 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x6c>
  5d6f0c:	0076effc 	.word	0x0076effc
