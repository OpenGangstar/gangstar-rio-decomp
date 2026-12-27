/* _ZN11Application17RegisterForUpdateEP10IUpdatable
 * Application::RegisterForUpdate(IUpdatable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12267
 * Address: 0x00398378  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 12267
 * Status: analysis listing
 */

00398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>:
  398378:	e92d4070 	push	{r4, r5, r6, lr}
  39837c:	e2515000 	subs	r5, r1, #0	; 0x0
  398380:	08bd8070 	popeq	{r4, r5, r6, pc}
  398384:	e3072a9c 	movw	r2, #31388	; 0x7a9c
  398388:	e2803b5e 	add	r3, r0, #96256	; 0x17800
  39838c:	e3402001 	movt	r2, #1	; 0x1
  398390:	e2833fa7 	add	r3, r3, #668	; 0x29c
  398394:	e7904002 	ldr	r4, [r0, r2]
  398398:	e1540003 	cmp	r4, r3
  39839c:	0a000002 	beq	3983ac <_ZN11Application17RegisterForUpdateEP10IUpdatable+0x34>
  3983a0:	e5944000 	ldr	r4, [r4]
  3983a4:	e1530004 	cmp	r3, r4
  3983a8:	1afffffc 	bne	3983a0 <_ZN11Application17RegisterForUpdateEP10IUpdatable+0x28>
  3983ac:	e3a0000c 	mov	r0, #12	; 0xc
  3983b0:	ebffcfec 	bl	38c368 <_Z11CustomAllocj>
  3983b4:	e1a01004 	mov	r1, r4
  3983b8:	e3700008 	cmn	r0, #8	; 0x8
  3983bc:	15805008 	strne	r5, [r0, #8]
  3983c0:	e8bd4070 	pop	{r4, r5, r6, lr}
  3983c4:	ea228c15 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
