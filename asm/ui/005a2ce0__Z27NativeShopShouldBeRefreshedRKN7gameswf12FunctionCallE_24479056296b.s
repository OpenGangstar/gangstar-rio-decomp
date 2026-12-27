/* _Z27NativeShopShouldBeRefreshedRKN7gameswf12FunctionCallE
 * NativeShopShouldBeRefreshed(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30990
 * Address: 0x005a2ce0  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30990
 * Status: analysis listing
 */

005a2ce0 <_Z27NativeShopShouldBeRefreshedRKN7gameswf12FunctionCallE>:
  5a2ce0:	e59f2068 	ldr	r2, [pc, #104]	; 5a2d50 <_Z27NativeShopShouldBeRefreshedRKN7gameswf12FunctionCallE+0x70>
  5a2ce4:	e3073afc 	movw	r3, #31484	; 0x7afc
  5a2ce8:	e92d4010 	push	{r4, lr}
  5a2cec:	e79f2002 	ldr	r2, [pc, r2]
  5a2cf0:	e3403001 	movt	r3, #1	; 0x1
  5a2cf4:	e24dd010 	sub	sp, sp, #16	; 0x10
  5a2cf8:	e5922000 	ldr	r2, [r2]
  5a2cfc:	e5900000 	ldr	r0, [r0]
  5a2d00:	e7923003 	ldr	r3, [r2, r3]
  5a2d04:	e593300c 	ldr	r3, [r3, #12]
  5a2d08:	e3730001 	cmn	r3, #1	; 0x1
  5a2d0c:	b3a03000 	movlt	r3, #0	; 0x0
  5a2d10:	ba000002 	blt	5a2d20 <_Z27NativeShopShouldBeRefreshedRKN7gameswf12FunctionCallE+0x40>
  5a2d14:	e3530002 	cmp	r3, #2	; 0x2
  5a2d18:	c3a03000 	movgt	r3, #0	; 0x0
  5a2d1c:	d3a03001 	movle	r3, #1	; 0x1
  5a2d20:	e28d4004 	add	r4, sp, #4	; 0x4
  5a2d24:	e5cd3008 	strb	r3, [sp, #8]
  5a2d28:	e1a01004 	mov	r1, r4
  5a2d2c:	e3a03001 	mov	r3, #1	; 0x1
  5a2d30:	e5cd3004 	strb	r3, [sp, #4]
  5a2d34:	e3a03000 	mov	r3, #0	; 0x0
  5a2d38:	e5cd3005 	strb	r3, [sp, #5]
  5a2d3c:	eb11d606 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a2d40:	e1a00004 	mov	r0, r4
  5a2d44:	eb11d6df 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a2d48:	e28dd010 	add	sp, sp, #16	; 0x10
  5a2d4c:	e8bd8010 	pop	{r4, pc}
  5a2d50:	008e6f98 	.word	0x008e6f98
