/* _ZN3NPC12isTargetableEv
 * NPC::isTargetable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18810
 * Address: 0x004a6b34  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18810
 * Status: analysis listing
 */

004a6b34 <_ZN3NPC12isTargetableEv>:
  4a6b34:	e92d40d0 	push	{r4, r6, r7, lr}
  4a6b38:	e5903000 	ldr	r3, [r0]
  4a6b3c:	e1a04000 	mov	r4, r0
  4a6b40:	e1a0e00f 	mov	lr, pc
  4a6b44:	e593f098 	ldr	pc, [r3, #152]
  4a6b48:	e3500000 	cmp	r0, #0	; 0x0
  4a6b4c:	0a000001 	beq	4a6b58 <_ZN3NPC12isTargetableEv+0x24>
  4a6b50:	e3a00000 	mov	r0, #0	; 0x0
  4a6b54:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4a6b58:	e1a00004 	mov	r0, r4
  4a6b5c:	eb04cf96 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  4a6b60:	e3500000 	cmp	r0, #0	; 0x0
  4a6b64:	0a00000d 	beq	4a6ba0 <_ZN3NPC12isTargetableEv+0x6c>
  4a6b68:	e5943884 	ldr	r3, [r4, #2180]
  4a6b6c:	e3530000 	cmp	r3, #0	; 0x0
  4a6b70:	0a000007 	beq	4a6b94 <_ZN3NPC12isTargetableEv+0x60>
  4a6b74:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a6b78:	e3a00c01 	mov	r0, #256	; 0x100
  4a6b7c:	e3a01000 	mov	r1, #0	; 0x0
  4a6b80:	e18460d3 	ldrd	r6, [r4, r3]
  4a6b84:	e0062000 	and	r2, r6, r0
  4a6b88:	e0073001 	and	r3, r7, r1
  4a6b8c:	e3520c01 	cmp	r2, #256	; 0x100
  4a6b90:	0a000008 	beq	4a6bb8 <_ZN3NPC12isTargetableEv+0x84>
  4a6b94:	e5940008 	ldr	r0, [r4, #8]
  4a6b98:	e7e00150 	ubfx	r0, r0, #2, #1
  4a6b9c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  4a6ba0:	e284006c 	add	r0, r4, #108	; 0x6c
  4a6ba4:	e3a0103e 	mov	r1, #62	; 0x3e
  4a6ba8:	eb0099f4 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4a6bac:	e3500000 	cmp	r0, #0	; 0x0
  4a6bb0:	1affffe6 	bne	4a6b50 <_ZN3NPC12isTargetableEv+0x1c>
  4a6bb4:	eaffffeb 	b	4a6b68 <_ZN3NPC12isTargetableEv+0x34>
  4a6bb8:	e3530000 	cmp	r3, #0	; 0x0
  4a6bbc:	1afffff4 	bne	4a6b94 <_ZN3NPC12isTargetableEv+0x60>
  4a6bc0:	eaffffe2 	b	4a6b50 <_ZN3NPC12isTargetableEv+0x1c>
