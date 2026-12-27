/* _ZN15CControlManager4initEv
 * CControlManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33310
 * Address: 0x0043e044  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 33310
 * Status: analysis listing
 */

0043e044 <_ZN15CControlManager4initEv>:
  43e044:	e59f2044 	ldr	r2, [pc, #68]	; 43e090 <_ZN15CControlManager4initEv+0x4c>
  43e048:	e92d4070 	push	{r4, r5, r6, lr}
  43e04c:	e5903004 	ldr	r3, [r0, #4]
  43e050:	e79f5002 	ldr	r5, [pc, r2]
  43e054:	e1a04000 	mov	r4, r0
  43e058:	e1a00003 	mov	r0, r3
  43e05c:	e5951000 	ldr	r1, [r5]
  43e060:	e5933000 	ldr	r3, [r3]
  43e064:	e1a0e00f 	mov	lr, pc
  43e068:	e593f024 	ldr	pc, [r3, #36]
  43e06c:	e5943010 	ldr	r3, [r4, #16]
  43e070:	e5951000 	ldr	r1, [r5]
  43e074:	e1a00003 	mov	r0, r3
  43e078:	e5933000 	ldr	r3, [r3]
  43e07c:	e1a0e00f 	mov	lr, pc
  43e080:	e593f024 	ldr	pc, [r3, #36]
  43e084:	e5943004 	ldr	r3, [r4, #4]
  43e088:	e5843000 	str	r3, [r4]
  43e08c:	e8bd8070 	pop	{r4, r5, r6, pc}
  43e090:	00a4ab9c 	.word	0x00a4ab9c
