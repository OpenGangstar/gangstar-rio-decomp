/* _ZN8TeleportD0Ev
 * Teleport::~Teleport()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21644
 * Address: 0x0051a9bc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21644
 * Status: analysis listing
 */

0051a9bc <_ZN8TeleportD0Ev>:
  51a9bc:	e59f2034 	ldr	r2, [pc, #52]	; 51a9f8 <_ZN8TeleportD0Ev+0x3c>
  51a9c0:	e59f3034 	ldr	r3, [pc, #52]	; 51a9fc <_ZN8TeleportD0Ev+0x40>
  51a9c4:	e08f2002 	add	r2, pc, r2
  51a9c8:	e92d4010 	push	{r4, lr}
  51a9cc:	e7923003 	ldr	r3, [r2, r3]
  51a9d0:	e1a04000 	mov	r4, r0
  51a9d4:	e2832f45 	add	r2, r3, #276	; 0x114
  51a9d8:	e2833008 	add	r3, r3, #8	; 0x8
  51a9dc:	e5802004 	str	r2, [r0, #4]
  51a9e0:	e5803000 	str	r3, [r0]
  51a9e4:	ebfabfde 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  51a9e8:	e1a00004 	mov	r0, r4
  51a9ec:	ebf9c71c 	bl	38c664 <_ZdlPv>
  51a9f0:	e1a00004 	mov	r0, r4
  51a9f4:	e8bd8010 	pop	{r4, pc}
  51a9f8:	0096aae0 	.word	0x0096aae0
  51a9fc:	00000824 	.word	0x00000824
