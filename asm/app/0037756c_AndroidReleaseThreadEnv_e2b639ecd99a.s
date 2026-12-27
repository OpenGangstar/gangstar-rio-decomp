/* AndroidReleaseThreadEnv
 * AndroidReleaseThreadEnv
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12346
 * Address: 0x0037756c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidReleaseThreadEnv
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12346
 * Status: analysis listing
 */

0037756c <AndroidReleaseThreadEnv>:
  37756c:	e59f3024 	ldr	r3, [pc, #36]	; 377598 <AndroidReleaseThreadEnv+0x2c>
  377570:	e92d4010 	push	{r4, lr}
  377574:	e79f3003 	ldr	r3, [pc, r3]
  377578:	e5933000 	ldr	r3, [r3]
  37757c:	e3530000 	cmp	r3, #0	; 0x0
  377580:	08bd8010 	popeq	{r4, pc}
  377584:	e1a00003 	mov	r0, r3
  377588:	e5933000 	ldr	r3, [r3]
  37758c:	e1a0e00f 	mov	lr, pc
  377590:	e593f014 	ldr	pc, [r3, #20]
  377594:	e8bd8010 	pop	{r4, pc}
  377598:	00b10ff4 	.word	0x00b10ff4
