/* _Z23NativeShopFromIGMToOpenRKN7gameswf12FunctionCallE
 * NativeShopFromIGMToOpen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17128
 * Address: 0x005ab134  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17128
 * Status: analysis listing
 */

005ab134 <_Z23NativeShopFromIGMToOpenRKN7gameswf12FunctionCallE>:
  5ab134:	e92d4030 	push	{r4, r5, lr}
  5ab138:	ed2d8b02 	vstmdb	sp!, {d8}
  5ab13c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5ab140:	e1a05000 	mov	r5, r0
  5ab144:	ebf79630 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab148:	e59030e4 	ldr	r3, [r0, #228]
  5ab14c:	e3730001 	cmn	r3, #1	; 0x1
  5ab150:	0d9f8a18 	fldseq	s16, [pc, #96]
  5ab154:	0a000001 	beq	5ab160 <_Z23NativeShopFromIGMToOpenRKN7gameswf12FunctionCallE+0x2c>
  5ab158:	ebf7962b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab15c:	ed908a39 	flds	s16, [r0, #228]
  5ab160:	ebf79629 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5ab164:	eeb88bc8 	fsitod	d8, s16
  5ab168:	e28d1010 	add	r1, sp, #16	; 0x10
  5ab16c:	e28d4004 	add	r4, sp, #4	; 0x4
  5ab170:	e3a0c000 	mov	ip, #0	; 0x0
  5ab174:	e2843004 	add	r3, r4, #4	; 0x4
  5ab178:	e5c0c0c8 	strb	ip, [r0, #200]
  5ab17c:	e3a00002 	mov	r0, #2	; 0x2
  5ab180:	e5952000 	ldr	r2, [r5]
  5ab184:	ed8d8b04 	vstr	d8, [sp, #16]
  5ab188:	e5cdc005 	strb	ip, [sp, #5]
  5ab18c:	e5cd0004 	strb	r0, [sp, #4]
  5ab190:	e8910003 	ldm	r1, {r0, r1}
  5ab194:	e8830003 	stm	r3, {r0, r1}
  5ab198:	e1a00002 	mov	r0, r2
  5ab19c:	e1a01004 	mov	r1, r4
  5ab1a0:	eb11b4ed 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5ab1a4:	e1a00004 	mov	r0, r4
  5ab1a8:	eb11b5c6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5ab1ac:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5ab1b0:	ecbd8b02 	vldmia	sp!, {d8}
  5ab1b4:	e8bd8030 	pop	{r4, r5, pc}
  5ab1b8:	00000004 	.word	0x00000004
