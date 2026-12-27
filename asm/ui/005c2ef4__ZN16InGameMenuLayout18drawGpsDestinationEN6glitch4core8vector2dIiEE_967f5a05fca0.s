/* _ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE
 * InGameMenuLayout::drawGpsDestination(glitch::core::vector2d<int>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25170
 * Address: 0x005c2ef4  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25170
 * Status: analysis listing
 */

005c2ef4 <_ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE>:
  5c2ef4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c2ef8:	ed916a00 	flds	s12, [r1]
  5c2efc:	e59f30b0 	ldr	r3, [pc, #176]	; 5c2fb4 <_ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE+0xc0>
  5c2f00:	ed917a01 	flds	s14, [r1, #4]
  5c2f04:	eeb86bc6 	fsitod	d6, s12
  5c2f08:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5c2f0c:	e79f6003 	ldr	r6, [pc, r3]
  5c2f10:	e28dc018 	add	ip, sp, #24	; 0x18
  5c2f14:	e1a02000 	mov	r2, r0
  5c2f18:	e3a07002 	mov	r7, #2	; 0x2
  5c2f1c:	e5961000 	ldr	r1, [r6]
  5c2f20:	e28d3004 	add	r3, sp, #4	; 0x4
  5c2f24:	e5cd7000 	strb	r7, [sp]
  5c2f28:	e28d5020 	add	r5, sp, #32	; 0x20
  5c2f2c:	e5cd700c 	strb	r7, [sp, #12]
  5c2f30:	e1a0400d 	mov	r4, sp
  5c2f34:	e58d1044 	str	r1, [sp, #68]
  5c2f38:	e3a01000 	mov	r1, #0	; 0x0
  5c2f3c:	eeb87bc7 	fsitod	d7, s14
  5c2f40:	ed8d6b06 	vstr	d6, [sp, #24]
  5c2f44:	e5cd100d 	strb	r1, [sp, #13]
  5c2f48:	e5cd1001 	strb	r1, [sp, #1]
  5c2f4c:	e89c0003 	ldm	ip, {r0, r1}
  5c2f50:	e8830003 	stm	r3, {r0, r1}
  5c2f54:	e1a00005 	mov	r0, r5
  5c2f58:	e5921004 	ldr	r1, [r2, #4]
  5c2f5c:	ed8d7b04 	vstr	d7, [sp, #16]
  5c2f60:	ed8d7b06 	vstr	d7, [sp, #24]
  5c2f64:	eb116d27 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c2f68:	e59f1048 	ldr	r1, [pc, #72]	; 5c2fb8 <_ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE+0xc4>
  5c2f6c:	e1a03007 	mov	r3, r7
  5c2f70:	e1a0200d 	mov	r2, sp
  5c2f74:	e1a00005 	mov	r0, r5
  5c2f78:	e08f1001 	add	r1, pc, r1
  5c2f7c:	eb0f5eea 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c2f80:	e1a00005 	mov	r0, r5
  5c2f84:	eb0f5a97 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c2f88:	e28d000c 	add	r0, sp, #12	; 0xc
  5c2f8c:	eb11564d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c2f90:	e1a0000d 	mov	r0, sp
  5c2f94:	eb11564b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c2f98:	e59d2044 	ldr	r2, [sp, #68]
  5c2f9c:	e5963000 	ldr	r3, [r6]
  5c2fa0:	e1520003 	cmp	r2, r3
  5c2fa4:	1a000001 	bne	5c2fb0 <_ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE+0xbc>
  5c2fa8:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5c2fac:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c2fb0:	ebf6b69d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c2fb4:	008c65d0 	.word	0x008c65d0
  5c2fb8:	0078ed0c 	.word	0x0078ed0c
