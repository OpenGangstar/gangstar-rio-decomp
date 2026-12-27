/* _ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE
 * Application::ReInitRenderTarget(glitch::core::dimension2d<int> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23500
 * Address: 0x0039f8a8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 23500
 * Status: analysis listing
 */

0039f8a8 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE>:
  39f8a8:	e92d4070 	push	{r4, r5, r6, lr}
  39f8ac:	e59f40ac 	ldr	r4, [pc, #172]	; 39f960 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE+0xb8>
  39f8b0:	e59f60ac 	ldr	r6, [pc, #172]	; 39f964 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE+0xbc>
  39f8b4:	e24dd020 	sub	sp, sp, #32	; 0x20
  39f8b8:	e08f4004 	add	r4, pc, r4
  39f8bc:	e1a05001 	mov	r5, r1
  39f8c0:	e7943006 	ldr	r3, [r4, r6]
  39f8c4:	e5930000 	ldr	r0, [r3]
  39f8c8:	e3500000 	cmp	r0, #0	; 0x0
  39f8cc:	0a00000b 	beq	39f900 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE+0x58>
  39f8d0:	e5903000 	ldr	r3, [r0]
  39f8d4:	e3a02000 	mov	r2, #0	; 0x0
  39f8d8:	e591e000 	ldr	lr, [r1]
  39f8dc:	e591c004 	ldr	ip, [r1, #4]
  39f8e0:	e28d1010 	add	r1, sp, #16	; 0x10
  39f8e4:	e593300c 	ldr	r3, [r3, #12]
  39f8e8:	e58d2014 	str	r2, [sp, #20]
  39f8ec:	e58de018 	str	lr, [sp, #24]
  39f8f0:	e58dc01c 	str	ip, [sp, #28]
  39f8f4:	e58d2010 	str	r2, [sp, #16]
  39f8f8:	e12fff33 	blx	r3
  39f8fc:	e7943006 	ldr	r3, [r4, r6]
  39f900:	e5930004 	ldr	r0, [r3, #4]
  39f904:	e3500000 	cmp	r0, #0	; 0x0
  39f908:	0a000009 	beq	39f934 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE+0x8c>
  39f90c:	e5903000 	ldr	r3, [r0]
  39f910:	e3a02000 	mov	r2, #0	; 0x0
  39f914:	e595e000 	ldr	lr, [r5]
  39f918:	e1a0100d 	mov	r1, sp
  39f91c:	e595c004 	ldr	ip, [r5, #4]
  39f920:	e593300c 	ldr	r3, [r3, #12]
  39f924:	e98d4004 	stmib	sp, {r2, lr}
  39f928:	e58dc00c 	str	ip, [sp, #12]
  39f92c:	e58d2000 	str	r2, [sp]
  39f930:	e12fff33 	blx	r3
  39f934:	e59f302c 	ldr	r3, [pc, #44]	; 39f968 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE+0xc0>
  39f938:	e3a02000 	mov	r2, #0	; 0x0
  39f93c:	e7943003 	ldr	r3, [r4, r3]
  39f940:	e5832004 	str	r2, [r3, #4]
  39f944:	e5832000 	str	r2, [r3]
  39f948:	e5952000 	ldr	r2, [r5]
  39f94c:	e5832008 	str	r2, [r3, #8]
  39f950:	e5952004 	ldr	r2, [r5, #4]
  39f954:	e583200c 	str	r2, [r3, #12]
  39f958:	e28dd020 	add	sp, sp, #32	; 0x20
  39f95c:	e8bd8070 	pop	{r4, r5, r6, pc}
  39f960:	00ae5bec 	.word	0x00ae5bec
  39f964:	000028e4 	.word	0x000028e4
  39f968:	00003af4 	.word	0x00003af4
