/* _ZN9HudScreen6updateEd
 * HudScreen::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 121
 * Address: 0x00437cbc  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 121
 * Status: analysis listing
 */

00437cbc <_ZN9HudScreen6updateEd>:
  437cbc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  437cc0:	e5d03068 	ldrb	r3, [r0, #104]
  437cc4:	e59f5170 	ldr	r5, [pc, #368]	; 437e3c <_ZN9HudScreen6updateEd+0x180>
  437cc8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  437ccc:	e3530000 	cmp	r3, #0	; 0x0
  437cd0:	e1a06000 	mov	r6, r0
  437cd4:	e08f5005 	add	r5, pc, r5
  437cd8:	0a000052 	beq	437e28 <_ZN9HudScreen6updateEd+0x16c>
  437cdc:	e590306c 	ldr	r3, [r0, #108]
  437ce0:	e3530000 	cmp	r3, #0	; 0x0
  437ce4:	da000015 	ble	437d40 <_ZN9HudScreen6updateEd+0x84>
  437ce8:	e59f2150 	ldr	r2, [pc, #336]	; 437e40 <_ZN9HudScreen6updateEd+0x184>
  437cec:	e3073abc 	movw	r3, #31420	; 0x7abc
  437cf0:	e3403001 	movt	r3, #1	; 0x1
  437cf4:	e7952002 	ldr	r2, [r5, r2]
  437cf8:	e5922000 	ldr	r2, [r2]
  437cfc:	e7923003 	ldr	r3, [r2, r3]
  437d00:	e593301c 	ldr	r3, [r3, #28]
  437d04:	e1a00003 	mov	r0, r3
  437d08:	e5933000 	ldr	r3, [r3]
  437d0c:	e1a0e00f 	mov	lr, pc
  437d10:	e593f010 	ldr	pc, [r3, #16]
  437d14:	e5963070 	ldr	r3, [r6, #112]
  437d18:	e0633000 	rsb	r3, r3, r0
  437d1c:	e35300e1 	cmp	r3, #225	; 0xe1
  437d20:	9a000006 	bls	437d40 <_ZN9HudScreen6updateEd+0x84>
  437d24:	e596306c 	ldr	r3, [r6, #108]
  437d28:	e3530001 	cmp	r3, #1	; 0x1
  437d2c:	da00003f 	ble	437e30 <_ZN9HudScreen6updateEd+0x174>
  437d30:	e1a00006 	mov	r0, r6
  437d34:	eb00063f 	bl	439638 <_ZN9HudScreen9doubleTapEv>
  437d38:	e3a03000 	mov	r3, #0	; 0x0
  437d3c:	e586306c 	str	r3, [r6, #108]
  437d40:	e59f30fc 	ldr	r3, [pc, #252]	; 437e44 <_ZN9HudScreen6updateEd+0x188>
  437d44:	e7953003 	ldr	r3, [r5, r3]
  437d48:	e5d33000 	ldrb	r3, [r3]
  437d4c:	e3530000 	cmp	r3, #0	; 0x0
  437d50:	0a000034 	beq	437e28 <_ZN9HudScreen6updateEd+0x16c>
  437d54:	e59f30ec 	ldr	r3, [pc, #236]	; 437e48 <_ZN9HudScreen6updateEd+0x18c>
  437d58:	e3e02000 	mvn	r2, #0	; 0x0
  437d5c:	e59f60e8 	ldr	r6, [pc, #232]	; 437e4c <_ZN9HudScreen6updateEd+0x190>
  437d60:	e7950003 	ldr	r0, [r5, r3]
  437d64:	e280100c 	add	r1, r0, #12	; 0xc
  437d68:	ebfdeda5 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  437d6c:	e7952006 	ldr	r2, [r5, r6]
  437d70:	e8920009 	ldm	r2, {r0, r3}
  437d74:	e0603003 	rsb	r3, r0, r3
  437d78:	e1a031c3 	asr	r3, r3, #3
  437d7c:	e0832103 	add	r2, r3, r3, lsl #2
  437d80:	e0822202 	add	r2, r2, r2, lsl #4
  437d84:	e0822402 	add	r2, r2, r2, lsl #8
  437d88:	e0822802 	add	r2, r2, r2, lsl #16
  437d8c:	e0833082 	add	r3, r3, r2, lsl #1
  437d90:	e3530000 	cmp	r3, #0	; 0x0
  437d94:	0a000023 	beq	437e28 <_ZN9HudScreen6updateEd+0x16c>
  437d98:	e3a08000 	mov	r8, #0	; 0x0
  437d9c:	e59fb0ac 	ldr	fp, [pc, #172]	; 437e50 <_ZN9HudScreen6updateEd+0x194>
  437da0:	e1a07008 	mov	r7, r8
  437da4:	e3e09000 	mvn	r9, #0	; 0x0
  437da8:	e1a0a008 	mov	sl, r8
  437dac:	e0888088 	add	r8, r8, r8, lsl #1
  437db0:	e5cd9004 	strb	r9, [sp, #4]
  437db4:	e5cda005 	strb	sl, [sp, #5]
  437db8:	e7c7401f 	bfc	r4, #0, #8
  437dbc:	e1a08188 	lsl	r8, r8, #3
  437dc0:	e5cda006 	strb	sl, [sp, #6]
  437dc4:	e5cd9007 	strb	r9, [sp, #7]
  437dc8:	e0800008 	add	r0, r0, r8
  437dcc:	e59d1004 	ldr	r1, [sp, #4]
  437dd0:	e7cf441f 	bfc	r4, #8, #8
  437dd4:	ebfdedd4 	bl	3b352c <_ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>
  437dd8:	e795300b 	ldr	r3, [r5, fp]
  437ddc:	e38448ff 	orr	r4, r4, #16711680	; 0xff0000
  437de0:	e2877001 	add	r7, r7, #1	; 0x1
  437de4:	e38444ff 	orr	r4, r4, #-16777216	; 0xff000000
  437de8:	e5930000 	ldr	r0, [r3]
  437dec:	e1a01004 	mov	r1, r4
  437df0:	e0800008 	add	r0, r0, r8
  437df4:	e1a08007 	mov	r8, r7
  437df8:	ebfdedcb 	bl	3b352c <_ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>
  437dfc:	e7952006 	ldr	r2, [r5, r6]
  437e00:	e8920009 	ldm	r2, {r0, r3}
  437e04:	e0603003 	rsb	r3, r0, r3
  437e08:	e1a031c3 	asr	r3, r3, #3
  437e0c:	e0832103 	add	r2, r3, r3, lsl #2
  437e10:	e0822202 	add	r2, r2, r2, lsl #4
  437e14:	e0822402 	add	r2, r2, r2, lsl #8
  437e18:	e0822802 	add	r2, r2, r2, lsl #16
  437e1c:	e0833082 	add	r3, r3, r2, lsl #1
  437e20:	e1530007 	cmp	r3, r7
  437e24:	8affffe0 	bhi	437dac <_ZN9HudScreen6updateEd+0xf0>
  437e28:	e28dd00c 	add	sp, sp, #12	; 0xc
  437e2c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  437e30:	e1a00006 	mov	r0, r6
  437e34:	eb00054c 	bl	43936c <_ZN9HudScreen9singleTapEv>
  437e38:	eaffffbe 	b	437d38 <_ZN9HudScreen6updateEd+0x7c>
  437e3c:	00a4d7d0 	.word	0x00a4d7d0
  437e40:	000047e0 	.word	0x000047e0
  437e44:	000016ac 	.word	0x000016ac
  437e48:	000033a0 	.word	0x000033a0
  437e4c:	00002014 	.word	0x00002014
  437e50:	0000173c 	.word	0x0000173c
