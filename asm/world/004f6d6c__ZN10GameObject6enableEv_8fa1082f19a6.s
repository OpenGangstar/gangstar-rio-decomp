/* _ZN10GameObject6enableEv
 * GameObject::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24436
 * Address: 0x004f6d6c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 24436
 * Status: analysis listing
 */

004f6d6c <_ZN10GameObject6enableEv>:
  4f6d6c:	e92d4070 	push	{r4, r5, r6, lr}
  4f6d70:	e1a04000 	mov	r4, r0
  4f6d74:	ebfb551e 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4f6d78:	e1a05000 	mov	r5, r0
  4f6d7c:	e1a00004 	mov	r0, r4
  4f6d80:	ebfb54af 	bl	3cc044 <_ZN11LevelObject6enableEv>
  4f6d84:	e3550000 	cmp	r5, #0	; 0x0
  4f6d88:	0a000005 	beq	4f6da4 <_ZN10GameObject6enableEv+0x38>
  4f6d8c:	e1a00004 	mov	r0, r4
  4f6d90:	e5943000 	ldr	r3, [r4]
  4f6d94:	e3a01000 	mov	r1, #0	; 0x0
  4f6d98:	e1a0e00f 	mov	lr, pc
  4f6d9c:	e593f13c 	ldr	pc, [r3, #316]
  4f6da0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f6da4:	e5943000 	ldr	r3, [r4]
  4f6da8:	e1a00004 	mov	r0, r4
  4f6dac:	e1a0e00f 	mov	lr, pc
  4f6db0:	e593f0c8 	ldr	pc, [r3, #200]
  4f6db4:	e5d430ee 	ldrb	r3, [r4, #238]
  4f6db8:	e3530000 	cmp	r3, #0	; 0x0
  4f6dbc:	0afffff2 	beq	4f6d8c <_ZN10GameObject6enableEv+0x20>
  4f6dc0:	e59400b0 	ldr	r0, [r4, #176]
  4f6dc4:	e3500000 	cmp	r0, #0	; 0x0
  4f6dc8:	0affffef 	beq	4f6d8c <_ZN10GameObject6enableEv+0x20>
  4f6dcc:	e1d030b4 	ldrh	r3, [r0, #4]
  4f6dd0:	e3130901 	tst	r3, #16384	; 0x4000
  4f6dd4:	1affffec 	bne	4f6d8c <_ZN10GameObject6enableEv+0x20>
  4f6dd8:	e3a01001 	mov	r1, #1	; 0x1
  4f6ddc:	eb11cd9c 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f6de0:	eaffffe9 	b	4f6d8c <_ZN10GameObject6enableEv+0x20>
