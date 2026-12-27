/* _ZN10CheckpointD1Ev
 * Checkpoint::~Checkpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35631
 * Address: 0x00457368  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35631
 * Status: analysis listing
 */

00457368 <_ZN10CheckpointD1Ev>:
  457368:	e59f202c 	ldr	r2, [pc, #44]	; 45739c <_ZN10CheckpointD1Ev+0x34>
  45736c:	e59f302c 	ldr	r3, [pc, #44]	; 4573a0 <_ZN10CheckpointD1Ev+0x38>
  457370:	e08f2002 	add	r2, pc, r2
  457374:	e92d4010 	push	{r4, lr}
  457378:	e7923003 	ldr	r3, [r2, r3]
  45737c:	e1a04000 	mov	r4, r0
  457380:	e2832f45 	add	r2, r3, #276	; 0x114
  457384:	e2833008 	add	r3, r3, #8	; 0x8
  457388:	e5802004 	str	r2, [r0, #4]
  45738c:	e5803000 	str	r3, [r0]
  457390:	ebfdcd73 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  457394:	e1a00004 	mov	r0, r4
  457398:	e8bd8010 	pop	{r4, pc}
  45739c:	00a2e134 	.word	0x00a2e134
  4573a0:	00000824 	.word	0x00000824
