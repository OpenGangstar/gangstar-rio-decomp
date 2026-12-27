/* _ZN11CHudManagerD1Ev
 * CHudManager::~CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16849
 * Address: 0x00420494  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 16849
 * Status: analysis listing
 */

00420494 <_ZN11CHudManagerD1Ev>:
  420494:	e59f3034 	ldr	r3, [pc, #52]	; 4204d0 <_ZN11CHudManagerD1Ev+0x3c>
  420498:	e59f2034 	ldr	r2, [pc, #52]	; 4204d4 <_ZN11CHudManagerD1Ev+0x40>
  42049c:	e92d4010 	push	{r4, lr}
  4204a0:	e08f3003 	add	r3, pc, r3
  4204a4:	e1a04000 	mov	r4, r0
  4204a8:	e5900100 	ldr	r0, [r0, #256]
  4204ac:	e7932002 	ldr	r2, [r3, r2]
  4204b0:	e3500000 	cmp	r0, #0	; 0x0
  4204b4:	e2822008 	add	r2, r2, #8	; 0x8
  4204b8:	e5842000 	str	r2, [r4]
  4204bc:	0a000001 	beq	4204c8 <_ZN11CHudManagerD1Ev+0x34>
  4204c0:	e3a01000 	mov	r1, #0	; 0x0
  4204c4:	ebfdafad 	bl	38c380 <_Z10CustomFreePvi>
  4204c8:	e1a00004 	mov	r0, r4
  4204cc:	e8bd8010 	pop	{r4, pc}
  4204d0:	00a65004 	.word	0x00a65004
  4204d4:	00001624 	.word	0x00001624
