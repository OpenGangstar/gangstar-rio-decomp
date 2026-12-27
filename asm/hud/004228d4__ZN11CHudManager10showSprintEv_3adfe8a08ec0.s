/* _ZN11CHudManager10showSprintEv
 * CHudManager::showSprint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18497
 * Address: 0x004228d4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 18497
 * Status: analysis listing
 */

004228d4 <_ZN11CHudManager10showSprintEv>:
  4228d4:	e92d4010 	push	{r4, lr}
  4228d8:	e5903004 	ldr	r3, [r0, #4]
  4228dc:	e1a04000 	mov	r4, r0
  4228e0:	e1a00003 	mov	r0, r3
  4228e4:	e5933000 	ldr	r3, [r3]
  4228e8:	e1a0e00f 	mov	lr, pc
  4228ec:	e593f00c 	ldr	pc, [r3, #12]
  4228f0:	e3500000 	cmp	r0, #0	; 0x0
  4228f4:	08bd8010 	popeq	{r4, pc}
  4228f8:	e59f204c 	ldr	r2, [pc, #76]	; 42294c <_ZN11CHudManager10showSprintEv+0x78>
  4228fc:	e3073abc 	movw	r3, #31420	; 0x7abc
  422900:	e3403001 	movt	r3, #1	; 0x1
  422904:	e79f2002 	ldr	r2, [pc, r2]
  422908:	e5922000 	ldr	r2, [r2]
  42290c:	e7923003 	ldr	r3, [r2, r3]
  422910:	e593301c 	ldr	r3, [r3, #28]
  422914:	e1a00003 	mov	r0, r3
  422918:	e5933000 	ldr	r3, [r3]
  42291c:	e1a0e00f 	mov	lr, pc
  422920:	e593f010 	ldr	pc, [r3, #16]
  422924:	e5943110 	ldr	r3, [r4, #272]
  422928:	e2833ffa 	add	r3, r3, #1000	; 0x3e8
  42292c:	e1500003 	cmp	r0, r3
  422930:	38bd8010 	popcc	{r4, pc}
  422934:	e5940004 	ldr	r0, [r4, #4]
  422938:	e3a01001 	mov	r1, #1	; 0x1
  42293c:	eb00101d 	bl	4269b8 <_ZN11CWalkingHud10showSprintEb>
  422940:	e3a03000 	mov	r3, #0	; 0x0
  422944:	e5843110 	str	r3, [r4, #272]
  422948:	e8bd8010 	pop	{r4, pc}
  42294c:	00a67380 	.word	0x00a67380
