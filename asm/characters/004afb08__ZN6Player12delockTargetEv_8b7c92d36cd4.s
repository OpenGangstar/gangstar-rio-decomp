/* _ZN6Player12delockTargetEv
 * Player::delockTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22060
 * Address: 0x004afb08  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 22060
 * Status: analysis listing
 */

004afb08 <_ZN6Player12delockTargetEv>:
  4afb08:	e92d4070 	push	{r4, r5, r6, lr}
  4afb0c:	e5d039b4 	ldrb	r3, [r0, #2484]
  4afb10:	e1a04000 	mov	r4, r0
  4afb14:	e3530000 	cmp	r3, #0	; 0x0
  4afb18:	0a000013 	beq	4afb6c <_ZN6Player12delockTargetEv+0x64>
  4afb1c:	e5903960 	ldr	r3, [r0, #2400]
  4afb20:	e3530000 	cmp	r3, #0	; 0x0
  4afb24:	0a000010 	beq	4afb6c <_ZN6Player12delockTargetEv+0x64>
  4afb28:	e1a00003 	mov	r0, r3
  4afb2c:	e3a01000 	mov	r1, #0	; 0x0
  4afb30:	e5933000 	ldr	r3, [r3]
  4afb34:	e1a02004 	mov	r2, r4
  4afb38:	e1a0e00f 	mov	lr, pc
  4afb3c:	e593f0b4 	ldr	pc, [r3, #180]
  4afb40:	e3a05000 	mov	r5, #0	; 0x0
  4afb44:	e5845960 	str	r5, [r4, #2400]
  4afb48:	e5c459b4 	strb	r5, [r4, #2484]
  4afb4c:	e5c459b3 	strb	r5, [r4, #2483]
  4afb50:	ebffd4e2 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  4afb54:	e1a01005 	mov	r1, r5
  4afb58:	e3a02001 	mov	r2, #1	; 0x1
  4afb5c:	ebffd8d1 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  4afb60:	e3a03001 	mov	r3, #1	; 0x1
  4afb64:	e5c439b2 	strb	r3, [r4, #2482]
  4afb68:	e8bd8070 	pop	{r4, r5, r6, pc}
  4afb6c:	e5d439b3 	ldrb	r3, [r4, #2483]
  4afb70:	e3530000 	cmp	r3, #0	; 0x0
  4afb74:	0afffff1 	beq	4afb40 <_ZN6Player12delockTargetEv+0x38>
  4afb78:	e59f202c 	ldr	r2, [pc, #44]	; 4afbac <_ZN6Player12delockTargetEv+0xa4>
  4afb7c:	e3073abc 	movw	r3, #31420	; 0x7abc
  4afb80:	e3403001 	movt	r3, #1	; 0x1
  4afb84:	e79f2002 	ldr	r2, [pc, r2]
  4afb88:	e5922000 	ldr	r2, [r2]
  4afb8c:	e7923003 	ldr	r3, [r2, r3]
  4afb90:	e593301c 	ldr	r3, [r3, #28]
  4afb94:	e1a00003 	mov	r0, r3
  4afb98:	e5933000 	ldr	r3, [r3]
  4afb9c:	e1a0e00f 	mov	lr, pc
  4afba0:	e593f010 	ldr	pc, [r3, #16]
  4afba4:	e58409e4 	str	r0, [r4, #2532]
  4afba8:	eaffffe4 	b	4afb40 <_ZN6Player12delockTargetEv+0x38>
  4afbac:	009da100 	.word	0x009da100
