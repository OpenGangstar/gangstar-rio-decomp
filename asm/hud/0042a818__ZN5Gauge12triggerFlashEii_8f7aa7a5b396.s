/* _ZN5Gauge12triggerFlashEii
 * Gauge::triggerFlash(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29577
 * Address: 0x0042a818  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29577
 * Status: analysis listing
 */

0042a818 <_ZN5Gauge12triggerFlashEii>:
  42a818:	e92d4010 	push	{r4, lr}
  42a81c:	e58020a8 	str	r2, [r0, #168]
  42a820:	e2512000 	subs	r2, r1, #0	; 0x0
  42a824:	13a02001 	movne	r2, #1	; 0x1
  42a828:	e5c020a1 	strb	r2, [r0, #161]
  42a82c:	e59f2034 	ldr	r2, [pc, #52]	; 42a868 <_ZN5Gauge12triggerFlashEii+0x50>
  42a830:	e3073abc 	movw	r3, #31420	; 0x7abc
  42a834:	e58010a4 	str	r1, [r0, #164]
  42a838:	e3403001 	movt	r3, #1	; 0x1
  42a83c:	e79f2002 	ldr	r2, [pc, r2]
  42a840:	e1a04000 	mov	r4, r0
  42a844:	e5922000 	ldr	r2, [r2]
  42a848:	e7923003 	ldr	r3, [r2, r3]
  42a84c:	e593301c 	ldr	r3, [r3, #28]
  42a850:	e1a00003 	mov	r0, r3
  42a854:	e5933000 	ldr	r3, [r3]
  42a858:	e1a0e00f 	mov	lr, pc
  42a85c:	e593f010 	ldr	pc, [r3, #16]
  42a860:	e58400ac 	str	r0, [r4, #172]
  42a864:	e8bd8010 	pop	{r4, pc}
  42a868:	00a5f448 	.word	0x00a5f448
