/* _Z14DrawCopyPlayerRN7gameswf11RenderStateEPv
 * DrawCopyPlayer(gameswf::RenderState&, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18862
 * Address: 0x005c209c  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:DrawCopyPlayer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18862
 * Status: analysis listing
 */

005c209c <_Z14DrawCopyPlayerRN7gameswf11RenderStateEPv>:
  5c209c:	e92d4070 	push	{r4, r5, r6, lr}
  5c20a0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5c20a4:	e1a05001 	mov	r5, r1
  5c20a8:	ebf73d3e 	bl	3915a8 <_Z9GetDevicev>
  5c20ac:	ebf73d45 	bl	3915c8 <_Z14GetVideoDriverv>
  5c20b0:	e5903000 	ldr	r3, [r0]
  5c20b4:	e1a04000 	mov	r4, r0
  5c20b8:	e1a0e00f 	mov	lr, pc
  5c20bc:	e593f018 	ldr	pc, [r3, #24]
  5c20c0:	e59f2080 	ldr	r2, [pc, #128]	; 5c2148 <_Z14DrawCopyPlayerRN7gameswf11RenderStateEPv+0xac>
  5c20c4:	e595300c 	ldr	r3, [r5, #12]
  5c20c8:	e79f2002 	ldr	r2, [pc, r2]
  5c20cc:	e5926000 	ldr	r6, [r2]
  5c20d0:	e5933024 	ldr	r3, [r3, #36]
  5c20d4:	e5962000 	ldr	r2, [r6]
  5c20d8:	e3530000 	cmp	r3, #0	; 0x0
  5c20dc:	e5925040 	ldr	r5, [r2, #64]
  5c20e0:	e58d3004 	str	r3, [sp, #4]
  5c20e4:	0a000005 	beq	5c2100 <_Z14DrawCopyPlayerRN7gameswf11RenderStateEPv+0x64>
  5c20e8:	e5932000 	ldr	r2, [r3]
  5c20ec:	e3a01001 	mov	r1, #1	; 0x1
  5c20f0:	e512000c 	ldr	r0, [r2, #-12]
  5c20f4:	e2800004 	add	r0, r0, #4	; 0x4
  5c20f8:	e0830000 	add	r0, r3, r0
  5c20fc:	ebf712cf 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c2100:	e3a03001 	mov	r3, #1	; 0x1
  5c2104:	e1a00006 	mov	r0, r6
  5c2108:	e28d1004 	add	r1, sp, #4	; 0x4
  5c210c:	e3a02000 	mov	r2, #0	; 0x0
  5c2110:	e12fff35 	blx	r5
  5c2114:	e59d3004 	ldr	r3, [sp, #4]
  5c2118:	e3530000 	cmp	r3, #0	; 0x0
  5c211c:	0a000003 	beq	5c2130 <_Z14DrawCopyPlayerRN7gameswf11RenderStateEPv+0x94>
  5c2120:	e5932000 	ldr	r2, [r3]
  5c2124:	e512000c 	ldr	r0, [r2, #-12]
  5c2128:	e0830000 	add	r0, r3, r0
  5c212c:	ebf71d2a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c2130:	e1a00004 	mov	r0, r4
  5c2134:	e5943000 	ldr	r3, [r4]
  5c2138:	e1a0e00f 	mov	lr, pc
  5c213c:	e593f014 	ldr	pc, [r3, #20]
  5c2140:	e28dd008 	add	sp, sp, #8	; 0x8
  5c2144:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c2148:	008c39f4 	.word	0x008c39f4
