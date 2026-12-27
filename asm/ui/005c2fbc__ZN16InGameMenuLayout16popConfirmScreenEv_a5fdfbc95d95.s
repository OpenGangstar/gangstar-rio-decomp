/* _ZN16InGameMenuLayout16popConfirmScreenEv
 * InGameMenuLayout::popConfirmScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8350
 * Address: 0x005c2fbc  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8350
 * Status: analysis listing
 */

005c2fbc <_ZN16InGameMenuLayout16popConfirmScreenEv>:
  5c2fbc:	e59f3068 	ldr	r3, [pc, #104]	; 5c302c <_ZN16InGameMenuLayout16popConfirmScreenEv+0x70>
  5c2fc0:	e92d4030 	push	{r4, r5, lr}
  5c2fc4:	e79f5003 	ldr	r5, [pc, r3]
  5c2fc8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5c2fcc:	e5953000 	ldr	r3, [r5]
  5c2fd0:	e1a0400d 	mov	r4, sp
  5c2fd4:	e58d3024 	str	r3, [sp, #36]
  5c2fd8:	e5901004 	ldr	r1, [r0, #4]
  5c2fdc:	e1a0000d 	mov	r0, sp
  5c2fe0:	eb116d08 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c2fe4:	e59f1044 	ldr	r1, [pc, #68]	; 5c3030 <_ZN16InGameMenuLayout16popConfirmScreenEv+0x74>
  5c2fe8:	e3a02000 	mov	r2, #0	; 0x0
  5c2fec:	e1a0000d 	mov	r0, sp
  5c2ff0:	e1a03002 	mov	r3, r2
  5c2ff4:	e08f1001 	add	r1, pc, r1
  5c2ff8:	eb0f5ecb 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c2ffc:	e1a0000d 	mov	r0, sp
  5c3000:	eb0f5a78 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c3004:	ebf73680 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c3008:	e3a03001 	mov	r3, #1	; 0x1
  5c300c:	e5c030f8 	strb	r3, [r0, #248]
  5c3010:	e59d2024 	ldr	r2, [sp, #36]
  5c3014:	e5953000 	ldr	r3, [r5]
  5c3018:	e1520003 	cmp	r2, r3
  5c301c:	1a000001 	bne	5c3028 <_ZN16InGameMenuLayout16popConfirmScreenEv+0x6c>
  5c3020:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5c3024:	e8bd8030 	pop	{r4, r5, pc}
  5c3028:	ebf6b67f 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c302c:	008c6518 	.word	0x008c6518
  5c3030:	007676c4 	.word	0x007676c4
