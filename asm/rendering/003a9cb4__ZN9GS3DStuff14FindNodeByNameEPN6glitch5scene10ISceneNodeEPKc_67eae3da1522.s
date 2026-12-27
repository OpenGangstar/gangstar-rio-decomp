/* _ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc
 * GS3DStuff::FindNodeByName(glitch::scene::ISceneNode*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34501
 * Address: 0x003a9cb4  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 34501
 * Status: analysis listing
 */

003a9cb4 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>:
  3a9cb4:	e92d4070 	push	{r4, r5, r6, lr}
  3a9cb8:	e2504000 	subs	r4, r0, #0	; 0x0
  3a9cbc:	e1a05001 	mov	r5, r1
  3a9cc0:	0a000007 	beq	3a9ce4 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x30>
  3a9cc4:	e5943000 	ldr	r3, [r4]
  3a9cc8:	e1a0e00f 	mov	lr, pc
  3a9ccc:	e593f068 	ldr	pc, [r3, #104]
  3a9cd0:	e1a01005 	mov	r1, r5
  3a9cd4:	ebff1d88 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3a9cd8:	e3500000 	cmp	r0, #0	; 0x0
  3a9cdc:	05b460dc 	ldreq	r6, [r4, #220]!
  3a9ce0:	0a000008 	beq	3a9d08 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x54>
  3a9ce4:	e1a00004 	mov	r0, r4
  3a9ce8:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a9cec:	e3560000 	cmp	r6, #0	; 0x0
  3a9cf0:	e1a01005 	mov	r1, r5
  3a9cf4:	01a00006 	moveq	r0, r6
  3a9cf8:	ebffffed 	bl	3a9cb4 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  3a9cfc:	e3500000 	cmp	r0, #0	; 0x0
  3a9d00:	1a000005 	bne	3a9d1c <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x68>
  3a9d04:	e5966000 	ldr	r6, [r6]
  3a9d08:	e1540006 	cmp	r4, r6
  3a9d0c:	e2460004 	sub	r0, r6, #4	; 0x4
  3a9d10:	1afffff5 	bne	3a9cec <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x38>
  3a9d14:	e3a04000 	mov	r4, #0	; 0x0
  3a9d18:	eafffff1 	b	3a9ce4 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x30>
  3a9d1c:	e1a04000 	mov	r4, r0
  3a9d20:	eaffffef 	b	3a9ce4 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x30>
