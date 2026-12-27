/* _Z27NativeGetObjectiveTabIsOpenRKN7gameswf12FunctionCallE
 * NativeGetObjectiveTabIsOpen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34078
 * Address: 0x005af978  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34078
 * Status: analysis listing
 */

005af978 <_Z27NativeGetObjectiveTabIsOpenRKN7gameswf12FunctionCallE>:
  5af978:	e92d4030 	push	{r4, r5, lr}
  5af97c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5af980:	e1a04000 	mov	r4, r0
  5af984:	ebfac544 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5af988:	e5903004 	ldr	r3, [r0, #4]
  5af98c:	e3530000 	cmp	r3, #0	; 0x0
  5af990:	0a000004 	beq	5af9a8 <_Z27NativeGetObjectiveTabIsOpenRKN7gameswf12FunctionCallE+0x30>
  5af994:	ebfac540 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5af998:	e5900004 	ldr	r0, [r0, #4]
  5af99c:	eb007592 	bl	5ccfec <_ZNK7Mission21isCurrentExtraMissionEv>
  5af9a0:	e3500000 	cmp	r0, #0	; 0x0
  5af9a4:	1a00000f 	bne	5af9e8 <_Z27NativeGetObjectiveTabIsOpenRKN7gameswf12FunctionCallE+0x70>
  5af9a8:	e5945000 	ldr	r5, [r4]
  5af9ac:	ebf78416 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5af9b0:	e1a0100d 	mov	r1, sp
  5af9b4:	e3a02001 	mov	r2, #1	; 0x1
  5af9b8:	e1a0400d 	mov	r4, sp
  5af9bc:	e5d030c6 	ldrb	r3, [r0, #198]
  5af9c0:	e1a00005 	mov	r0, r5
  5af9c4:	e5cd2000 	strb	r2, [sp]
  5af9c8:	e3a02000 	mov	r2, #0	; 0x0
  5af9cc:	e5cd2001 	strb	r2, [sp, #1]
  5af9d0:	e5cd3004 	strb	r3, [sp, #4]
  5af9d4:	eb11a2e0 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5af9d8:	e1a0000d 	mov	r0, sp
  5af9dc:	eb11a3b9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af9e0:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5af9e4:	e8bd8030 	pop	{r4, r5, pc}
  5af9e8:	e5940000 	ldr	r0, [r4]
  5af9ec:	e28d400c 	add	r4, sp, #12	; 0xc
  5af9f0:	e1a01004 	mov	r1, r4
  5af9f4:	e3a03000 	mov	r3, #0	; 0x0
  5af9f8:	e5cd3010 	strb	r3, [sp, #16]
  5af9fc:	e5cd300d 	strb	r3, [sp, #13]
  5afa00:	e3a03001 	mov	r3, #1	; 0x1
  5afa04:	e5cd300c 	strb	r3, [sp, #12]
  5afa08:	eb11a2d3 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5afa0c:	e1a00004 	mov	r0, r4
  5afa10:	eb11a3ac 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5afa14:	eafffff1 	b	5af9e0 <_Z27NativeGetObjectiveTabIsOpenRKN7gameswf12FunctionCallE+0x68>
