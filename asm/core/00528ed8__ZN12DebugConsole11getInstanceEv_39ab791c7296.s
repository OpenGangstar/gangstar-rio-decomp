/* _ZN12DebugConsole11getInstanceEv
 * DebugConsole::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1733
 * Address: 0x00528ed8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1733
 * Status: analysis listing
 */

00528ed8 <_ZN12DebugConsole11getInstanceEv>:
  528ed8:	e59f3034 	ldr	r3, [pc, #52]	; 528f14 <_ZN12DebugConsole11getInstanceEv+0x3c>
  528edc:	e92d4070 	push	{r4, r5, r6, lr}
  528ee0:	e79f5003 	ldr	r5, [pc, r3]
  528ee4:	e5954000 	ldr	r4, [r5]
  528ee8:	e3540000 	cmp	r4, #0	; 0x0
  528eec:	0a000001 	beq	528ef8 <_ZN12DebugConsole11getInstanceEv+0x20>
  528ef0:	e1a00004 	mov	r0, r4
  528ef4:	e8bd8070 	pop	{r4, r5, r6, pc}
  528ef8:	e3a00001 	mov	r0, #1	; 0x1
  528efc:	ebf98dd6 	bl	38c65c <_Znwj>
  528f00:	e1a04000 	mov	r4, r0
  528f04:	eb00007c 	bl	5290fc <_ZN12DebugConsoleC1Ev>
  528f08:	e5854000 	str	r4, [r5]
  528f0c:	e1a00004 	mov	r0, r4
  528f10:	e8bd8070 	pop	{r4, r5, r6, pc}
  528f14:	009609e8 	.word	0x009609e8
