/* _ZN14VendingMachine3NewEb
 * VendingMachine::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21067
 * Address: 0x00500400  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:VendingMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21067
 * Status: analysis listing
 */

00500400 <_ZN14VendingMachine3NewEb>:
  500400:	e59f102c 	ldr	r1, [pc, #44]	; 500434 <_ZN14VendingMachine3NewEb+0x34>
  500404:	e3a020e3 	mov	r2, #227	; 0xe3
  500408:	e92d4070 	push	{r4, r5, r6, lr}
  50040c:	e3a03001 	mov	r3, #1	; 0x1
  500410:	e1a04000 	mov	r4, r0
  500414:	e08f1001 	add	r1, pc, r1
  500418:	e3a00f4a 	mov	r0, #296	; 0x128
  50041c:	ebfa2fa2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  500420:	e1a01004 	mov	r1, r4
  500424:	e1a05000 	mov	r5, r0
  500428:	eb00004d 	bl	500564 <_ZN14VendingMachineC1Eb>
  50042c:	e1a00005 	mov	r0, r5
  500430:	e8bd8070 	pop	{r4, r5, r6, pc}
  500434:	0082d498 	.word	0x0082d498
