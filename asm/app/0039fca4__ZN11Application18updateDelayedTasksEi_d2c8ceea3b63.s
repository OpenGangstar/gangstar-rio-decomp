/* _ZN11Application18updateDelayedTasksEi
 * Application::updateDelayedTasks(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4869
 * Address: 0x0039fca4  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 4869
 * Status: analysis listing
 */

0039fca4 <_ZN11Application18updateDelayedTasksEi>:
  39fca4:	e3073b54 	movw	r3, #31572	; 0x7b54
  39fca8:	e3403001 	movt	r3, #1	; 0x1
  39fcac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  39fcb0:	e2807b5e 	add	r7, r0, #96256	; 0x17800
  39fcb4:	e7904003 	ldr	r4, [r0, r3]
  39fcb8:	e2877fd5 	add	r7, r7, #852	; 0x354
  39fcbc:	e1a08001 	mov	r8, r1
  39fcc0:	e1570004 	cmp	r7, r4
  39fcc4:	e1a06004 	mov	r6, r4
  39fcc8:	0a000009 	beq	39fcf4 <_ZN11Application18updateDelayedTasksEi+0x50>
  39fccc:	e5945008 	ldr	r5, [r4, #8]
  39fcd0:	e5953004 	ldr	r3, [r5, #4]
  39fcd4:	e0683003 	rsb	r3, r8, r3
  39fcd8:	e5853004 	str	r3, [r5, #4]
  39fcdc:	e3530000 	cmp	r3, #0	; 0x0
  39fce0:	da000004 	ble	39fcf8 <_ZN11Application18updateDelayedTasksEi+0x54>
  39fce4:	e5964000 	ldr	r4, [r6]
  39fce8:	e1570004 	cmp	r7, r4
  39fcec:	e1a06004 	mov	r6, r4
  39fcf0:	1afffff5 	bne	39fccc <_ZN11Application18updateDelayedTasksEi+0x28>
  39fcf4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  39fcf8:	e1a00005 	mov	r0, r5
  39fcfc:	e5953000 	ldr	r3, [r5]
  39fd00:	e1a0e00f 	mov	lr, pc
  39fd04:	e593f000 	ldr	pc, [r3]
  39fd08:	e5953004 	ldr	r3, [r5, #4]
  39fd0c:	e1a00004 	mov	r0, r4
  39fd10:	e3530000 	cmp	r3, #0	; 0x0
  39fd14:	cafffff2 	bgt	39fce4 <_ZN11Application18updateDelayedTasksEi+0x40>
  39fd18:	e5946000 	ldr	r6, [r4]
  39fd1c:	eb226dc5 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  39fd20:	e1a00004 	mov	r0, r4
  39fd24:	ebffb24e 	bl	38c664 <_ZdlPv>
  39fd28:	e1560007 	cmp	r6, r7
  39fd2c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  39fd30:	e5964000 	ldr	r4, [r6]
  39fd34:	eaffffeb 	b	39fce8 <_ZN11Application18updateDelayedTasksEi+0x44>
