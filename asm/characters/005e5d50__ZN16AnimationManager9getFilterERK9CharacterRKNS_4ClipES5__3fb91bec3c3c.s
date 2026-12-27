/* _ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_
 * AnimationManager::getFilter(Character const&, AnimationManager::Clip const&, AnimationManager::Clip const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27067
 * Address: 0x005e5d50  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27067
 * Status: analysis listing
 */

005e5d50 <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_>:
  5e5d50:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  5e5d54:	e5923018 	ldr	r3, [r2, #24]
  5e5d58:	e1a04000 	mov	r4, r0
  5e5d5c:	e35300a9 	cmp	r3, #169	; 0xa9
  5e5d60:	03a00004 	moveq	r0, #4	; 0x4
  5e5d64:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  5e5d68:	e3530090 	cmp	r3, #144	; 0x90
  5e5d6c:	0a000006 	beq	5e5d8c <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_+0x3c>
  5e5d70:	e3530096 	cmp	r3, #150	; 0x96
  5e5d74:	0a000006 	beq	5e5d94 <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_+0x44>
  5e5d78:	e591000c 	ldr	r0, [r1, #12]
  5e5d7c:	ebffffc5 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  5e5d80:	e3500000 	cmp	r0, #0	; 0x0
  5e5d84:	13a00001 	movne	r0, #1	; 0x1
  5e5d88:	18bd83d0 	popne	{r4, r6, r7, r8, r9, pc}
  5e5d8c:	e3a00002 	mov	r0, #2	; 0x2
  5e5d90:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  5e5d94:	e30038b8 	movw	r3, #2232	; 0x8b8
  5e5d98:	e3a06001 	mov	r6, #1	; 0x1
  5e5d9c:	e3a07000 	mov	r7, #0	; 0x0
  5e5da0:	e18480d3 	ldrd	r8, [r4, r3]
  5e5da4:	e0082006 	and	r2, r8, r6
  5e5da8:	e0093007 	and	r3, r9, r7
  5e5dac:	e1921003 	orrs	r1, r2, r3
  5e5db0:	0afffff5 	beq	5e5d8c <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_+0x3c>
  5e5db4:	e5943000 	ldr	r3, [r4]
  5e5db8:	e1a0e00f 	mov	lr, pc
  5e5dbc:	e593f164 	ldr	pc, [r3, #356]
  5e5dc0:	e3500000 	cmp	r0, #0	; 0x0
  5e5dc4:	0afffff0 	beq	5e5d8c <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_+0x3c>
  5e5dc8:	e5943000 	ldr	r3, [r4]
  5e5dcc:	e1a00004 	mov	r0, r4
  5e5dd0:	e1a0e00f 	mov	lr, pc
  5e5dd4:	e593f164 	ldr	pc, [r3, #356]
  5e5dd8:	ebf98ffd 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  5e5ddc:	e3500000 	cmp	r0, #0	; 0x0
  5e5de0:	13a00010 	movne	r0, #16	; 0x10
  5e5de4:	18bd83d0 	popne	{r4, r6, r7, r8, r9, pc}
  5e5de8:	e5943000 	ldr	r3, [r4]
  5e5dec:	e1a00004 	mov	r0, r4
  5e5df0:	e1a0e00f 	mov	lr, pc
  5e5df4:	e593f164 	ldr	pc, [r3, #356]
  5e5df8:	ebf98ffb 	bl	449dec <_ZNK6Weapon11isTwoHandedEv>
  5e5dfc:	e3500000 	cmp	r0, #0	; 0x0
  5e5e00:	03a00008 	moveq	r0, #8	; 0x8
  5e5e04:	1affffe0 	bne	5e5d8c <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_+0x3c>
  5e5e08:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
