/* _ZN5Gauge6updateEd
 * Gauge::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14114
 * Address: 0x0042a354  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14114
 * Status: analysis listing
 */

0042a354 <_ZN5Gauge6updateEd>:
  42a354:	e92d40d0 	push	{r4, r6, r7, lr}
  42a358:	e1a07003 	mov	r7, r3
  42a35c:	e5d030a1 	ldrb	r3, [r0, #161]
  42a360:	e1a04000 	mov	r4, r0
  42a364:	e1a06002 	mov	r6, r2
  42a368:	e3530000 	cmp	r3, #0	; 0x0
  42a36c:	05c030a0 	strbeq	r3, [r0, #160]
  42a370:	08bd80d0 	popeq	{r4, r6, r7, pc}
  42a374:	e59f205c 	ldr	r2, [pc, #92]	; 42a3d8 <_ZN5Gauge6updateEd+0x84>
  42a378:	e3073abc 	movw	r3, #31420	; 0x7abc
  42a37c:	e3403001 	movt	r3, #1	; 0x1
  42a380:	e79f2002 	ldr	r2, [pc, r2]
  42a384:	e5922000 	ldr	r2, [r2]
  42a388:	e7923003 	ldr	r3, [r2, r3]
  42a38c:	e593301c 	ldr	r3, [r3, #28]
  42a390:	e1a00003 	mov	r0, r3
  42a394:	e5933000 	ldr	r3, [r3]
  42a398:	e1a0e00f 	mov	lr, pc
  42a39c:	e593f010 	ldr	pc, [r3, #16]
  42a3a0:	e59430a8 	ldr	r3, [r4, #168]
  42a3a4:	e3730001 	cmn	r3, #1	; 0x1
  42a3a8:	0a000005 	beq	42a3c4 <_ZN5Gauge6updateEd+0x70>
  42a3ac:	e59420ac 	ldr	r2, [r4, #172]
  42a3b0:	e0833002 	add	r3, r3, r2
  42a3b4:	e1500003 	cmp	r0, r3
  42a3b8:	23a03000 	movcs	r3, #0	; 0x0
  42a3bc:	25c430a0 	strbcs	r3, [r4, #160]
  42a3c0:	28bd80d0 	popcs	{r4, r6, r7, pc}
  42a3c4:	e1a00004 	mov	r0, r4
  42a3c8:	e1a02006 	mov	r2, r6
  42a3cc:	e1a03007 	mov	r3, r7
  42a3d0:	e8bd40d0 	pop	{r4, r6, r7, lr}
  42a3d4:	ea0000f3 	b	42a7a8 <_ZN5Gauge5flashEd>
  42a3d8:	00a5f904 	.word	0x00a5f904
