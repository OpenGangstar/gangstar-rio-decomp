/* _ZN10CheckpointD0Ev
 * Checkpoint::~Checkpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25101
 * Address: 0x004573a4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25101
 * Status: analysis listing
 */

004573a4 <_ZN10CheckpointD0Ev>:
  4573a4:	e59f2034 	ldr	r2, [pc, #52]	; 4573e0 <_ZN10CheckpointD0Ev+0x3c>
  4573a8:	e59f3034 	ldr	r3, [pc, #52]	; 4573e4 <_ZN10CheckpointD0Ev+0x40>
  4573ac:	e08f2002 	add	r2, pc, r2
  4573b0:	e92d4010 	push	{r4, lr}
  4573b4:	e7923003 	ldr	r3, [r2, r3]
  4573b8:	e1a04000 	mov	r4, r0
  4573bc:	e2832f45 	add	r2, r3, #276	; 0x114
  4573c0:	e2833008 	add	r3, r3, #8	; 0x8
  4573c4:	e5802004 	str	r2, [r0, #4]
  4573c8:	e5803000 	str	r3, [r0]
  4573cc:	ebfdcd64 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4573d0:	e1a00004 	mov	r0, r4
  4573d4:	ebfcd4a2 	bl	38c664 <_ZdlPv>
  4573d8:	e1a00004 	mov	r0, r4
  4573dc:	e8bd8010 	pop	{r4, pc}
  4573e0:	00a2e0f8 	.word	0x00a2e0f8
  4573e4:	00000824 	.word	0x00000824
