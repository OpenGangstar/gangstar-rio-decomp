/* _Z17NativeGetShopTypeRKN7gameswf12FunctionCallE
 * NativeGetShopType(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36178
 * Address: 0x0059ebf0  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36178
 * Status: analysis listing
 */

0059ebf0 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE>:
  59ebf0:	e59f20f8 	ldr	r2, [pc, #248]	; 59ecf0 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x100>
  59ebf4:	e1a03000 	mov	r3, r0
  59ebf8:	e59f00f4 	ldr	r0, [pc, #244]	; 59ecf4 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x104>
  59ebfc:	e3071af0 	movw	r1, #31472	; 0x7af0
  59ec00:	e08f2002 	add	r2, pc, r2
  59ec04:	e3401001 	movt	r1, #1	; 0x1
  59ec08:	e92d4010 	push	{r4, lr}
  59ec0c:	e7920000 	ldr	r0, [r2, r0]
  59ec10:	e24dd020 	sub	sp, sp, #32	; 0x20
  59ec14:	e5900000 	ldr	r0, [r0]
  59ec18:	e7901001 	ldr	r1, [r0, r1]
  59ec1c:	e5911010 	ldr	r1, [r1, #16]
  59ec20:	e3510000 	cmp	r1, #0	; 0x0
  59ec24:	0a000029 	beq	59ecd0 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0xe0>
  59ec28:	e59f00c8 	ldr	r0, [pc, #200]	; 59ecf8 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x108>
  59ec2c:	e7922000 	ldr	r2, [r2, r0]
  59ec30:	e5d20000 	ldrb	r0, [r2]
  59ec34:	e3500000 	cmp	r0, #0	; 0x0
  59ec38:	0a000012 	beq	59ec88 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x98>
  59ec3c:	ed9f7b29 	vldr	d7, [pc, #164]	; 59ece8 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0xf8>
  59ec40:	e28d2018 	add	r2, sp, #24	; 0x18
  59ec44:	e3a0c002 	mov	ip, #2	; 0x2
  59ec48:	e1a0400d 	mov	r4, sp
  59ec4c:	ed8d7b06 	vstr	d7, [sp, #24]
  59ec50:	e8920003 	ldm	r2, {r0, r1}
  59ec54:	e28d2004 	add	r2, sp, #4	; 0x4
  59ec58:	e5933000 	ldr	r3, [r3]
  59ec5c:	e5cdc000 	strb	ip, [sp]
  59ec60:	e8820003 	stm	r2, {r0, r1}
  59ec64:	e1a00003 	mov	r0, r3
  59ec68:	e1a0100d 	mov	r1, sp
  59ec6c:	e3a03000 	mov	r3, #0	; 0x0
  59ec70:	e5cd3001 	strb	r3, [sp, #1]
  59ec74:	eb11e638 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59ec78:	e1a0000d 	mov	r0, sp
  59ec7c:	eb11e711 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ec80:	e28dd020 	add	sp, sp, #32	; 0x20
  59ec84:	e8bd8010 	pop	{r4, pc}
  59ec88:	ed917a02 	flds	s14, [r1, #8]
  59ec8c:	eeb87bc7 	fsitod	d7, s14
  59ec90:	e28d1018 	add	r1, sp, #24	; 0x18
  59ec94:	e5932000 	ldr	r2, [r3]
  59ec98:	e28d400c 	add	r4, sp, #12	; 0xc
  59ec9c:	e5cd000d 	strb	r0, [sp, #13]
  59eca0:	e3a00002 	mov	r0, #2	; 0x2
  59eca4:	e5cd000c 	strb	r0, [sp, #12]
  59eca8:	e2843004 	add	r3, r4, #4	; 0x4
  59ecac:	ed8d7b06 	vstr	d7, [sp, #24]
  59ecb0:	e8910003 	ldm	r1, {r0, r1}
  59ecb4:	e8830003 	stm	r3, {r0, r1}
  59ecb8:	e1a00002 	mov	r0, r2
  59ecbc:	e1a01004 	mov	r1, r4
  59ecc0:	eb11e625 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59ecc4:	e1a00004 	mov	r0, r4
  59ecc8:	eb11e6fe 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59eccc:	eaffffeb 	b	59ec80 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x90>
  59ecd0:	e59f1020 	ldr	r1, [pc, #32]	; 59ecf8 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x108>
  59ecd4:	e7922001 	ldr	r2, [r2, r1]
  59ecd8:	e5d22000 	ldrb	r2, [r2]
  59ecdc:	e3520000 	cmp	r2, #0	; 0x0
  59ece0:	0affffe6 	beq	59ec80 <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x90>
  59ece4:	eaffffd4 	b	59ec3c <_Z17NativeGetShopTypeRKN7gameswf12FunctionCallE+0x4c>
  59ece8:	00000000 	.word	0x00000000
  59ecec:	00000000 	.word	0x00000000
  59ecf0:	008e68a4 	.word	0x008e68a4
  59ecf4:	000047e0 	.word	0x000047e0
  59ecf8:	00003d30 	.word	0x00003d30
