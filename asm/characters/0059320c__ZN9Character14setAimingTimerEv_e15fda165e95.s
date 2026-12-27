/* _ZN9Character14setAimingTimerEv
 * Character::setAimingTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2163
 * Address: 0x0059320c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2163
 * Status: analysis listing
 */

0059320c <_ZN9Character14setAimingTimerEv>:
  59320c:	e59f2034 	ldr	r2, [pc, #52]	; 593248 <_ZN9Character14setAimingTimerEv+0x3c>
  593210:	e3073abc 	movw	r3, #31420	; 0x7abc
  593214:	e92d4010 	push	{r4, lr}
  593218:	e79f2002 	ldr	r2, [pc, r2]
  59321c:	e3403001 	movt	r3, #1	; 0x1
  593220:	e1a04000 	mov	r4, r0
  593224:	e5922000 	ldr	r2, [r2]
  593228:	e7923003 	ldr	r3, [r2, r3]
  59322c:	e593301c 	ldr	r3, [r3, #28]
  593230:	e1a00003 	mov	r0, r3
  593234:	e5933000 	ldr	r3, [r3]
  593238:	e1a0e00f 	mov	lr, pc
  59323c:	e593f010 	ldr	pc, [r3, #16]
  593240:	e58409c0 	str	r0, [r4, #2496]
  593244:	e8bd8010 	pop	{r4, pc}
  593248:	008f6a6c 	.word	0x008f6a6c
