/* _Z25NativeGetMissionTabIsOpenRKN7gameswf12FunctionCallE
 * NativeGetMissionTabIsOpen(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23833
 * Address: 0x005af8d8  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23833
 * Status: analysis listing
 */

005af8d8 <_Z25NativeGetMissionTabIsOpenRKN7gameswf12FunctionCallE>:
  5af8d8:	e92d4030 	push	{r4, r5, lr}
  5af8dc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5af8e0:	e1a04000 	mov	r4, r0
  5af8e4:	ebfac56c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5af8e8:	e5903004 	ldr	r3, [r0, #4]
  5af8ec:	e3530000 	cmp	r3, #0	; 0x0
  5af8f0:	0a000004 	beq	5af908 <_Z25NativeGetMissionTabIsOpenRKN7gameswf12FunctionCallE+0x30>
  5af8f4:	ebfac568 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5af8f8:	e5900004 	ldr	r0, [r0, #4]
  5af8fc:	eb0075ba 	bl	5ccfec <_ZNK7Mission21isCurrentExtraMissionEv>
  5af900:	e3500000 	cmp	r0, #0	; 0x0
  5af904:	1a00000f 	bne	5af948 <_Z25NativeGetMissionTabIsOpenRKN7gameswf12FunctionCallE+0x70>
  5af908:	e5945000 	ldr	r5, [r4]
  5af90c:	ebf7843e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5af910:	e1a0100d 	mov	r1, sp
  5af914:	e3a02001 	mov	r2, #1	; 0x1
  5af918:	e1a0400d 	mov	r4, sp
  5af91c:	e5d030c5 	ldrb	r3, [r0, #197]
  5af920:	e1a00005 	mov	r0, r5
  5af924:	e5cd2000 	strb	r2, [sp]
  5af928:	e3a02000 	mov	r2, #0	; 0x0
  5af92c:	e5cd2001 	strb	r2, [sp, #1]
  5af930:	e5cd3004 	strb	r3, [sp, #4]
  5af934:	eb11a308 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5af938:	e1a0000d 	mov	r0, sp
  5af93c:	eb11a3e1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af940:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5af944:	e8bd8030 	pop	{r4, r5, pc}
  5af948:	e5940000 	ldr	r0, [r4]
  5af94c:	e28d400c 	add	r4, sp, #12	; 0xc
  5af950:	e1a01004 	mov	r1, r4
  5af954:	e3a03000 	mov	r3, #0	; 0x0
  5af958:	e5cd3010 	strb	r3, [sp, #16]
  5af95c:	e5cd300d 	strb	r3, [sp, #13]
  5af960:	e3a03001 	mov	r3, #1	; 0x1
  5af964:	e5cd300c 	strb	r3, [sp, #12]
  5af968:	eb11a2fb 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5af96c:	e1a00004 	mov	r0, r4
  5af970:	eb11a3d4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af974:	eafffff1 	b	5af940 <_Z25NativeGetMissionTabIsOpenRKN7gameswf12FunctionCallE+0x68>
