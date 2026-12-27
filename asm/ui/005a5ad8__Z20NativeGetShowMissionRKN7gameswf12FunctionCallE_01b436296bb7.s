/* _Z20NativeGetShowMissionRKN7gameswf12FunctionCallE
 * NativeGetShowMission(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21112
 * Address: 0x005a5ad8  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21112
 * Status: analysis listing
 */

005a5ad8 <_Z20NativeGetShowMissionRKN7gameswf12FunctionCallE>:
  5a5ad8:	e92d4010 	push	{r4, lr}
  5a5adc:	e24dd018 	sub	sp, sp, #24	; 0x18
  5a5ae0:	e1a04000 	mov	r4, r0
  5a5ae4:	ebfaecec 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a5ae8:	e5903004 	ldr	r3, [r0, #4]
  5a5aec:	e3530000 	cmp	r3, #0	; 0x0
  5a5af0:	0a000004 	beq	5a5b08 <_Z20NativeGetShowMissionRKN7gameswf12FunctionCallE+0x30>
  5a5af4:	ebfaece8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5a5af8:	e5900004 	ldr	r0, [r0, #4]
  5a5afc:	eb009d3a 	bl	5ccfec <_ZNK7Mission21isCurrentExtraMissionEv>
  5a5b00:	e3500000 	cmp	r0, #0	; 0x0
  5a5b04:	1a00000c 	bne	5a5b3c <_Z20NativeGetShowMissionRKN7gameswf12FunctionCallE+0x64>
  5a5b08:	e5940000 	ldr	r0, [r4]
  5a5b0c:	e1a0100d 	mov	r1, sp
  5a5b10:	e3a03001 	mov	r3, #1	; 0x1
  5a5b14:	e5cd3004 	strb	r3, [sp, #4]
  5a5b18:	e5cd3000 	strb	r3, [sp]
  5a5b1c:	e3a03000 	mov	r3, #0	; 0x0
  5a5b20:	e5cd3001 	strb	r3, [sp, #1]
  5a5b24:	eb11ca8c 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a5b28:	e1a0000d 	mov	r0, sp
  5a5b2c:	e1a0400d 	mov	r4, sp
  5a5b30:	eb11cb64 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5b34:	e28dd018 	add	sp, sp, #24	; 0x18
  5a5b38:	e8bd8010 	pop	{r4, pc}
  5a5b3c:	e5940000 	ldr	r0, [r4]
  5a5b40:	e28d400c 	add	r4, sp, #12	; 0xc
  5a5b44:	e1a01004 	mov	r1, r4
  5a5b48:	e3a03000 	mov	r3, #0	; 0x0
  5a5b4c:	e5cd3010 	strb	r3, [sp, #16]
  5a5b50:	e5cd300d 	strb	r3, [sp, #13]
  5a5b54:	e3a03001 	mov	r3, #1	; 0x1
  5a5b58:	e5cd300c 	strb	r3, [sp, #12]
  5a5b5c:	eb11ca7e 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5a5b60:	e1a00004 	mov	r0, r4
  5a5b64:	eb11cb57 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a5b68:	eafffff1 	b	5a5b34 <_Z20NativeGetShowMissionRKN7gameswf12FunctionCallE+0x5c>
