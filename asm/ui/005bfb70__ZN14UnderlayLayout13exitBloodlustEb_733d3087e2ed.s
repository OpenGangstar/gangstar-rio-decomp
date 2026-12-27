/* _ZN14UnderlayLayout13exitBloodlustEb
 * UnderlayLayout::exitBloodlust(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25405
 * Address: 0x005bfb70  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25405
 * Status: analysis listing
 */

005bfb70 <_ZN14UnderlayLayout13exitBloodlustEb>:
  5bfb70:	e59f307c 	ldr	r3, [pc, #124]	; 5bfbf4 <_ZN14UnderlayLayout13exitBloodlustEb+0x84>
  5bfb74:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5bfb78:	e79f5003 	ldr	r5, [pc, r3]
  5bfb7c:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5bfb80:	e3a07001 	mov	r7, #1	; 0x1
  5bfb84:	e3a03000 	mov	r3, #0	; 0x0
  5bfb88:	e28d4010 	add	r4, sp, #16	; 0x10
  5bfb8c:	e5cd1008 	strb	r1, [sp, #8]
  5bfb90:	e28d6004 	add	r6, sp, #4	; 0x4
  5bfb94:	e5cd3005 	strb	r3, [sp, #5]
  5bfb98:	e5cd7004 	strb	r7, [sp, #4]
  5bfb9c:	e5953000 	ldr	r3, [r5]
  5bfba0:	e58d3034 	str	r3, [sp, #52]
  5bfba4:	e5901004 	ldr	r1, [r0, #4]
  5bfba8:	e1a00004 	mov	r0, r4
  5bfbac:	eb117a15 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bfbb0:	e59f1040 	ldr	r1, [pc, #64]	; 5bfbf8 <_ZN14UnderlayLayout13exitBloodlustEb+0x88>
  5bfbb4:	e1a03007 	mov	r3, r7
  5bfbb8:	e1a02006 	mov	r2, r6
  5bfbbc:	e08f1001 	add	r1, pc, r1
  5bfbc0:	e1a00004 	mov	r0, r4
  5bfbc4:	eb0f6bd8 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bfbc8:	e1a00004 	mov	r0, r4
  5bfbcc:	eb0f6785 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bfbd0:	e1a00006 	mov	r0, r6
  5bfbd4:	eb11633b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bfbd8:	e59d2034 	ldr	r2, [sp, #52]
  5bfbdc:	e5953000 	ldr	r3, [r5]
  5bfbe0:	e1520003 	cmp	r2, r3
  5bfbe4:	1a000001 	bne	5bfbf0 <_ZN14UnderlayLayout13exitBloodlustEb+0x80>
  5bfbe8:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5bfbec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bfbf0:	ebf6c38d 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bfbf4:	008c9964 	.word	0x008c9964
  5bfbf8:	00791f84 	.word	0x00791f84
