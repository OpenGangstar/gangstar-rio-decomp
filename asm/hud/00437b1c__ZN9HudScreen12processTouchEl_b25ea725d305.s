/* _ZN9HudScreen12processTouchEl
 * HudScreen::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8464
 * Address: 0x00437b1c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8464
 * Status: analysis listing
 */

00437b1c <_ZN9HudScreen12processTouchEl>:
  437b1c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  437b20:	e5d03068 	ldrb	r3, [r0, #104]
  437b24:	e24dd00c 	sub	sp, sp, #12	; 0xc
  437b28:	e1a04000 	mov	r4, r0
  437b2c:	e3530000 	cmp	r3, #0	; 0x0
  437b30:	e1a07001 	mov	r7, r1
  437b34:	0a000030 	beq	437bfc <_ZN9HudScreen12processTouchEl+0xe0>
  437b38:	e3710001 	cmn	r1, #1	; 0x1
  437b3c:	0a00002c 	beq	437bf4 <_ZN9HudScreen12processTouchEl+0xd8>
  437b40:	e59f3104 	ldr	r3, [pc, #260]	; 437c4c <_ZN9HudScreen12processTouchEl+0x130>
  437b44:	e79f6003 	ldr	r6, [pc, r3]
  437b48:	e5963000 	ldr	r3, [r6]
  437b4c:	e1a00003 	mov	r0, r3
  437b50:	e5933000 	ldr	r3, [r3]
  437b54:	e1a0e00f 	mov	lr, pc
  437b58:	e593f03c 	ldr	pc, [r3, #60]
  437b5c:	e5963000 	ldr	r3, [r6]
  437b60:	e1a01007 	mov	r1, r7
  437b64:	e1a05000 	mov	r5, r0
  437b68:	e1a00003 	mov	r0, r3
  437b6c:	e5933000 	ldr	r3, [r3]
  437b70:	e1a0e00f 	mov	lr, pc
  437b74:	e593f040 	ldr	pc, [r3, #64]
  437b78:	e1d530b2 	ldrh	r3, [r5, #2]
  437b7c:	e1d520b0 	ldrh	r2, [r5]
  437b80:	e28d0004 	add	r0, sp, #4	; 0x4
  437b84:	e1c437b6 	strh	r3, [r4, #118]
  437b88:	e1c427b4 	strh	r2, [r4, #116]
  437b8c:	e1a02007 	mov	r2, r7
  437b90:	e5963000 	ldr	r3, [r6]
  437b94:	e1a01003 	mov	r1, r3
  437b98:	e5933000 	ldr	r3, [r3]
  437b9c:	e1a0e00f 	mov	lr, pc
  437ba0:	e593f04c 	ldr	pc, [r3, #76]
  437ba4:	e1dd20b4 	ldrh	r2, [sp, #4]
  437ba8:	e1dd30b6 	ldrh	r3, [sp, #6]
  437bac:	e6bf1072 	sxth	r1, r2
  437bb0:	e1c427bc 	strh	r2, [r4, #124]
  437bb4:	e6bf0073 	sxth	r0, r3
  437bb8:	e0212fc1 	eor	r2, r1, r1, asr #31
  437bbc:	e0422fc1 	sub	r2, r2, r1, asr #31
  437bc0:	e0201fc0 	eor	r1, r0, r0, asr #31
  437bc4:	e0411fc0 	sub	r1, r1, r0, asr #31
  437bc8:	e1c437be 	strh	r3, [r4, #126]
  437bcc:	e0813002 	add	r3, r1, r2
  437bd0:	e3530009 	cmp	r3, #9	; 0x9
  437bd4:	ca000017 	bgt	437c38 <_ZN9HudScreen12processTouchEl+0x11c>
  437bd8:	e594306c 	ldr	r3, [r4, #108]
  437bdc:	e3530000 	cmp	r3, #0	; 0x0
  437be0:	0a000007 	beq	437c04 <_ZN9HudScreen12processTouchEl+0xe8>
  437be4:	e1d530b2 	ldrh	r3, [r5, #2]
  437be8:	e1d550b0 	ldrh	r5, [r5]
  437bec:	e1c437ba 	strh	r3, [r4, #122]
  437bf0:	e1c457b8 	strh	r5, [r4, #120]
  437bf4:	e3a03001 	mov	r3, #1	; 0x1
  437bf8:	e5c43069 	strb	r3, [r4, #105]
  437bfc:	e28dd00c 	add	sp, sp, #12	; 0xc
  437c00:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  437c04:	e59f2044 	ldr	r2, [pc, #68]	; 437c50 <_ZN9HudScreen12processTouchEl+0x134>
  437c08:	e3073abc 	movw	r3, #31420	; 0x7abc
  437c0c:	e3403001 	movt	r3, #1	; 0x1
  437c10:	e79f2002 	ldr	r2, [pc, r2]
  437c14:	e5922000 	ldr	r2, [r2]
  437c18:	e7923003 	ldr	r3, [r2, r3]
  437c1c:	e593301c 	ldr	r3, [r3, #28]
  437c20:	e1a00003 	mov	r0, r3
  437c24:	e5933000 	ldr	r3, [r3]
  437c28:	e1a0e00f 	mov	lr, pc
  437c2c:	e593f010 	ldr	pc, [r3, #16]
  437c30:	e5840070 	str	r0, [r4, #112]
  437c34:	eaffffea 	b	437be4 <_ZN9HudScreen12processTouchEl+0xc8>
  437c38:	e3a03001 	mov	r3, #1	; 0x1
  437c3c:	e1a00004 	mov	r0, r4
  437c40:	e5c4306a 	strb	r3, [r4, #106]
  437c44:	eb000573 	bl	439218 <_ZN9HudScreen4dragEv>
  437c48:	eaffffe5 	b	437be4 <_ZN9HudScreen12processTouchEl+0xc8>
  437c4c:	00a4dfb4 	.word	0x00a4dfb4
  437c50:	00a52074 	.word	0x00a52074
