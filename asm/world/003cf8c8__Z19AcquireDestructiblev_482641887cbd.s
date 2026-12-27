/* _Z19AcquireDestructiblev
 * AcquireDestructible()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7061
 * Address: 0x003cf8c8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AcquireDestructible
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7061
 * Status: analysis listing
 */

003cf8c8 <_Z19AcquireDestructiblev>:
  3cf8c8:	e92d4070 	push	{r4, r5, r6, lr}
  3cf8cc:	e59f404c 	ldr	r4, [pc, #76]	; 3cf920 <_Z19AcquireDestructiblev+0x58>
  3cf8d0:	ebffffde 	bl	3cf850 <_Z18SetupDestructiblesv>
  3cf8d4:	e59f5048 	ldr	r5, [pc, #72]	; 3cf924 <_Z19AcquireDestructiblev+0x5c>
  3cf8d8:	e08f4004 	add	r4, pc, r4
  3cf8dc:	e7940005 	ldr	r0, [r4, r5]
  3cf8e0:	eb14ae57 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3cf8e4:	e59f303c 	ldr	r3, [pc, #60]	; 3cf928 <_Z19AcquireDestructiblev+0x60>
  3cf8e8:	e7942003 	ldr	r2, [r4, r3]
  3cf8ec:	e5923000 	ldr	r3, [r2]
  3cf8f0:	e3530009 	cmp	r3, #9	; 0x9
  3cf8f4:	83a06000 	movhi	r6, #0	; 0x0
  3cf8f8:	8a000004 	bhi	3cf910 <_Z19AcquireDestructiblev+0x48>
  3cf8fc:	e2831001 	add	r1, r3, #1	; 0x1
  3cf900:	e5821000 	str	r1, [r2]
  3cf904:	e59f2020 	ldr	r2, [pc, #32]	; 3cf92c <_Z19AcquireDestructiblev+0x64>
  3cf908:	e7942002 	ldr	r2, [r4, r2]
  3cf90c:	e7926103 	ldr	r6, [r2, r3, lsl #2]
  3cf910:	e7940005 	ldr	r0, [r4, r5]
  3cf914:	eb14ae52 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3cf918:	e1a00006 	mov	r0, r6
  3cf91c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cf920:	00ab5bcc 	.word	0x00ab5bcc
  3cf924:	00000e80 	.word	0x00000e80
  3cf928:	00002cec 	.word	0x00002cec
  3cf92c:	000035fc 	.word	0x000035fc
