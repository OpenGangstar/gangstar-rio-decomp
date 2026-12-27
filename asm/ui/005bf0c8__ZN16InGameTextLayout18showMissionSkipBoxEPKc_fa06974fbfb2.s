/* _ZN16InGameTextLayout18showMissionSkipBoxEPKc
 * InGameTextLayout::showMissionSkipBox(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18826
 * Address: 0x005bf0c8  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18826
 * Status: analysis listing
 */

005bf0c8 <_ZN16InGameTextLayout18showMissionSkipBoxEPKc>:
  5bf0c8:	e59f3080 	ldr	r3, [pc, #128]	; 5bf150 <_ZN16InGameTextLayout18showMissionSkipBoxEPKc+0x88>
  5bf0cc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5bf0d0:	e79f6003 	ldr	r6, [pc, r3]
  5bf0d4:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5bf0d8:	e3a03000 	mov	r3, #0	; 0x0
  5bf0dc:	e28d4004 	add	r4, sp, #4	; 0x4
  5bf0e0:	e1a07000 	mov	r7, r0
  5bf0e4:	e5cd3005 	strb	r3, [sp, #5]
  5bf0e8:	e28d5010 	add	r5, sp, #16	; 0x10
  5bf0ec:	e5962000 	ldr	r2, [r6]
  5bf0f0:	e1a00004 	mov	r0, r4
  5bf0f4:	e5cd3004 	strb	r3, [sp, #4]
  5bf0f8:	e58d2034 	str	r2, [sp, #52]
  5bf0fc:	eb11686a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bf100:	e5971004 	ldr	r1, [r7, #4]
  5bf104:	e1a00005 	mov	r0, r5
  5bf108:	eb117cbe 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bf10c:	e59f1040 	ldr	r1, [pc, #64]	; 5bf154 <_ZN16InGameTextLayout18showMissionSkipBoxEPKc+0x8c>
  5bf110:	e1a02004 	mov	r2, r4
  5bf114:	e3a03001 	mov	r3, #1	; 0x1
  5bf118:	e08f1001 	add	r1, pc, r1
  5bf11c:	e1a00005 	mov	r0, r5
  5bf120:	eb0f6e81 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bf124:	e1a00005 	mov	r0, r5
  5bf128:	eb0f6a2e 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bf12c:	e1a00004 	mov	r0, r4
  5bf130:	eb1165e4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bf134:	e59d2034 	ldr	r2, [sp, #52]
  5bf138:	e5963000 	ldr	r3, [r6]
  5bf13c:	e1520003 	cmp	r2, r3
  5bf140:	1a000001 	bne	5bf14c <_ZN16InGameTextLayout18showMissionSkipBoxEPKc+0x84>
  5bf144:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5bf148:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bf14c:	ebf6c636 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bf150:	008ca40c 	.word	0x008ca40c
  5bf154:	00792998 	.word	0x00792998
