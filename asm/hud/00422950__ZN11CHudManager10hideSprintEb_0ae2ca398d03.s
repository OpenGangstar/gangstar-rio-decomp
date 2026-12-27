/* _ZN11CHudManager10hideSprintEb
 * CHudManager::hideSprint(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12842
 * Address: 0x00422950  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 12842
 * Status: analysis listing
 */

00422950 <_ZN11CHudManager10hideSprintEb>:
  422950:	e92d4070 	push	{r4, r5, r6, lr}
  422954:	e5903004 	ldr	r3, [r0, #4]
  422958:	e1a04000 	mov	r4, r0
  42295c:	e1a05001 	mov	r5, r1
  422960:	e1a00003 	mov	r0, r3
  422964:	e5933000 	ldr	r3, [r3]
  422968:	e1a0e00f 	mov	lr, pc
  42296c:	e593f00c 	ldr	pc, [r3, #12]
  422970:	e3500000 	cmp	r0, #0	; 0x0
  422974:	08bd8070 	popeq	{r4, r5, r6, pc}
  422978:	e5940004 	ldr	r0, [r4, #4]
  42297c:	e3a01000 	mov	r1, #0	; 0x0
  422980:	eb00100c 	bl	4269b8 <_ZN11CWalkingHud10showSprintEb>
  422984:	e3550000 	cmp	r5, #0	; 0x0
  422988:	08bd8070 	popeq	{r4, r5, r6, pc}
  42298c:	e59f202c 	ldr	r2, [pc, #44]	; 4229c0 <_ZN11CHudManager10hideSprintEb+0x70>
  422990:	e3073abc 	movw	r3, #31420	; 0x7abc
  422994:	e3403001 	movt	r3, #1	; 0x1
  422998:	e79f2002 	ldr	r2, [pc, r2]
  42299c:	e5922000 	ldr	r2, [r2]
  4229a0:	e7923003 	ldr	r3, [r2, r3]
  4229a4:	e593301c 	ldr	r3, [r3, #28]
  4229a8:	e1a00003 	mov	r0, r3
  4229ac:	e5933000 	ldr	r3, [r3]
  4229b0:	e1a0e00f 	mov	lr, pc
  4229b4:	e593f010 	ldr	pc, [r3, #16]
  4229b8:	e5840110 	str	r0, [r4, #272]
  4229bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4229c0:	00a672ec 	.word	0x00a672ec
