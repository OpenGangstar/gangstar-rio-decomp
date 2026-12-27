/* _ZN14MainMenuLayout14isAlertVisibleEv
 * MainMenuLayout::isAlertVisible()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18538
 * Address: 0x005c02b0  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18538
 * Status: analysis listing
 */

005c02b0 <_ZN14MainMenuLayout14isAlertVisibleEv>:
  5c02b0:	e59f307c 	ldr	r3, [pc, #124]	; 5c0334 <_ZN14MainMenuLayout14isAlertVisibleEv+0x84>
  5c02b4:	e3a01000 	mov	r1, #0	; 0x0
  5c02b8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c02bc:	e79f6003 	ldr	r6, [pc, r3]
  5c02c0:	e24dd054 	sub	sp, sp, #84	; 0x54
  5c02c4:	e5963000 	ldr	r3, [r6]
  5c02c8:	e28d4028 	add	r4, sp, #40	; 0x28
  5c02cc:	e28d5004 	add	r5, sp, #4	; 0x4
  5c02d0:	e58d304c 	str	r3, [sp, #76]
  5c02d4:	e5907004 	ldr	r7, [r0, #4]
  5c02d8:	e1a00004 	mov	r0, r4
  5c02dc:	eb0f6599 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c02e0:	e59f2050 	ldr	r2, [pc, #80]	; 5c0338 <_ZN14MainMenuLayout14isAlertVisibleEv+0x88>
  5c02e4:	e1a01007 	mov	r1, r7
  5c02e8:	e1a03004 	mov	r3, r4
  5c02ec:	e08f2002 	add	r2, pc, r2
  5c02f0:	e1a00005 	mov	r0, r5
  5c02f4:	eb1179e5 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c02f8:	e1a00005 	mov	r0, r5
  5c02fc:	eb0f6b99 	bl	99b168 <_ZNK7gameswf15CharacterHandle9isVisibleEv>
  5c0300:	e1a07000 	mov	r7, r0
  5c0304:	e1a00005 	mov	r0, r5
  5c0308:	eb0f65b6 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c030c:	e1a00004 	mov	r0, r4
  5c0310:	eb0f65b4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c0314:	e59d204c 	ldr	r2, [sp, #76]
  5c0318:	e5963000 	ldr	r3, [r6]
  5c031c:	e1a00007 	mov	r0, r7
  5c0320:	e1520003 	cmp	r2, r3
  5c0324:	1a000001 	bne	5c0330 <_ZN14MainMenuLayout14isAlertVisibleEv+0x80>
  5c0328:	e28dd054 	add	sp, sp, #84	; 0x54
  5c032c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c0330:	ebf6c1bd 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c0334:	008c9220 	.word	0x008c9220
  5c0338:	00791888 	.word	0x00791888
