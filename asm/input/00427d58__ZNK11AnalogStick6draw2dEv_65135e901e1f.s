/* _ZNK11AnalogStick6draw2dEv
 * AnalogStick::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4672
 * Address: 0x00427d58  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4672
 * Status: analysis listing
 */

00427d58 <_ZNK11AnalogStick6draw2dEv>:
  427d58:	e92d4070 	push	{r4, r5, r6, lr}
  427d5c:	e5903024 	ldr	r3, [r0, #36]
  427d60:	e24dd008 	sub	sp, sp, #8	; 0x8
  427d64:	e1a04000 	mov	r4, r0
  427d68:	e3130001 	tst	r3, #1	; 0x1
  427d6c:	1a000001 	bne	427d78 <_ZNK11AnalogStick6draw2dEv+0x20>
  427d70:	e28dd008 	add	sp, sp, #8	; 0x8
  427d74:	e8bd8070 	pop	{r4, r5, r6, pc}
  427d78:	eb002a54 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  427d7c:	e59f3060 	ldr	r3, [pc, #96]	; 427de4 <_ZNK11AnalogStick6draw2dEv+0x8c>
  427d80:	e3a05000 	mov	r5, #0	; 0x0
  427d84:	e594002c 	ldr	r0, [r4, #44]
  427d88:	e79f6003 	ldr	r6, [pc, r3]
  427d8c:	e5941030 	ldr	r1, [r4, #48]
  427d90:	e1a02005 	mov	r2, r5
  427d94:	e5963000 	ldr	r3, [r6]
  427d98:	e58d5000 	str	r5, [sp]
  427d9c:	eb070f18 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  427da0:	edd67a00 	flds	s15, [r6]
  427da4:	eef87ae7 	fsitos	s15, s15
  427da8:	edd46a20 	flds	s13, [r4, #128]
  427dac:	ed947a1f 	flds	s14, [r4, #124]
  427db0:	e594002c 	ldr	r0, [r4, #44]
  427db4:	e5941098 	ldr	r1, [r4, #152]
  427db8:	e58d5000 	str	r5, [sp]
  427dbc:	ee777aa6 	fadds	s15, s15, s13
  427dc0:	eebd7ac7 	ftosizs	s14, s14
  427dc4:	eefd7ae7 	ftosizs	s15, s15
  427dc8:	ee172a10 	fmrs	r2, s14
  427dcc:	ee173a90 	fmrs	r3, s15
  427dd0:	eb070f0b 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  427dd4:	e1a00004 	mov	r0, r4
  427dd8:	e28dd008 	add	sp, sp, #8	; 0x8
  427ddc:	e8bd4070 	pop	{r4, r5, r6, lr}
  427de0:	ea002adf 	b	432964 <_ZNK10HudElement10resetAlphaEv>
  427de4:	00a5f4dc 	.word	0x00a5f4dc
