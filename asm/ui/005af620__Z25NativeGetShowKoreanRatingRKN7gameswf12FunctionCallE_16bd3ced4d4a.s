/* _Z25NativeGetShowKoreanRatingRKN7gameswf12FunctionCallE
 * NativeGetShowKoreanRating(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22456
 * Address: 0x005af620  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22456
 * Status: analysis listing
 */

005af620 <_Z25NativeGetShowKoreanRatingRKN7gameswf12FunctionCallE>:
  5af620:	e59f2058 	ldr	r2, [pc, #88]	; 5af680 <_Z25NativeGetShowKoreanRatingRKN7gameswf12FunctionCallE+0x60>
  5af624:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5af628:	e92d4030 	push	{r4, r5, lr}
  5af62c:	e79f2002 	ldr	r2, [pc, r2]
  5af630:	e3403001 	movt	r3, #1	; 0x1
  5af634:	e24dd014 	sub	sp, sp, #20	; 0x14
  5af638:	e5922000 	ldr	r2, [r2]
  5af63c:	e28d4004 	add	r4, sp, #4	; 0x4
  5af640:	e5905000 	ldr	r5, [r0]
  5af644:	e7923003 	ldr	r3, [r2, r3]
  5af648:	e593001c 	ldr	r0, [r3, #28]
  5af64c:	ebfdcb90 	bl	522494 <_ZN13StringManager8isKoreanEi>
  5af650:	e1a01004 	mov	r1, r4
  5af654:	e3a03001 	mov	r3, #1	; 0x1
  5af658:	e5cd3004 	strb	r3, [sp, #4]
  5af65c:	e3a03000 	mov	r3, #0	; 0x0
  5af660:	e5cd3005 	strb	r3, [sp, #5]
  5af664:	e5cd0008 	strb	r0, [sp, #8]
  5af668:	e1a00005 	mov	r0, r5
  5af66c:	eb11a3ba 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5af670:	e1a00004 	mov	r0, r4
  5af674:	eb11a493 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5af678:	e28dd014 	add	sp, sp, #20	; 0x14
  5af67c:	e8bd8030 	pop	{r4, r5, pc}
  5af680:	008da658 	.word	0x008da658
