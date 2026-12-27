/* _ZN16InGameTextLayout12setDebugTextESbIcSt11char_traitsIcE13GameAllocatorIcEE
 * InGameTextLayout::setDebugText(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32585
 * Address: 0x005bee08  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32585
 * Status: analysis listing
 */

005bee08 <_ZN16InGameTextLayout12setDebugTextESbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5bee08:	e59f3084 	ldr	r3, [pc, #132]	; 5bee94 <_ZN16InGameTextLayout12setDebugTextESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c>
  5bee0c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5bee10:	e79f6003 	ldr	r6, [pc, r3]
  5bee14:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5bee18:	e1a07000 	mov	r7, r0
  5bee1c:	e5962000 	ldr	r2, [r6]
  5bee20:	e28d4004 	add	r4, sp, #4	; 0x4
  5bee24:	e28d5010 	add	r5, sp, #16	; 0x10
  5bee28:	e1a00004 	mov	r0, r4
  5bee2c:	e3a03000 	mov	r3, #0	; 0x0
  5bee30:	e58d2034 	str	r2, [sp, #52]
  5bee34:	e5911000 	ldr	r1, [r1]
  5bee38:	e5cd3005 	strb	r3, [sp, #5]
  5bee3c:	e5cd3004 	strb	r3, [sp, #4]
  5bee40:	eb116919 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bee44:	e5971004 	ldr	r1, [r7, #4]
  5bee48:	e1a00005 	mov	r0, r5
  5bee4c:	eb117d6d 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bee50:	e59f1040 	ldr	r1, [pc, #64]	; 5bee98 <_ZN16InGameTextLayout12setDebugTextESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  5bee54:	e1a02004 	mov	r2, r4
  5bee58:	e3a03001 	mov	r3, #1	; 0x1
  5bee5c:	e08f1001 	add	r1, pc, r1
  5bee60:	e1a00005 	mov	r0, r5
  5bee64:	eb0f6f30 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bee68:	e1a00005 	mov	r0, r5
  5bee6c:	eb0f6add 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bee70:	e1a00004 	mov	r0, r4
  5bee74:	eb116693 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bee78:	e59d2034 	ldr	r2, [sp, #52]
  5bee7c:	e5963000 	ldr	r3, [r6]
  5bee80:	e1520003 	cmp	r2, r3
  5bee84:	1a000001 	bne	5bee90 <_ZN16InGameTextLayout12setDebugTextESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x88>
  5bee88:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5bee8c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bee90:	ebf6c6e5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bee94:	008ca6cc 	.word	0x008ca6cc
  5bee98:	00792c2c 	.word	0x00792c2c
