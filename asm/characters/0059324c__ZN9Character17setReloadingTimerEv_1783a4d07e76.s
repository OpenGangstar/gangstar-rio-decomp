/* _ZN9Character17setReloadingTimerEv
 * Character::setReloadingTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29854
 * Address: 0x0059324c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29854
 * Status: analysis listing
 */

0059324c <_ZN9Character17setReloadingTimerEv>:
  59324c:	e59f2034 	ldr	r2, [pc, #52]	; 593288 <_ZN9Character17setReloadingTimerEv+0x3c>
  593250:	e3073abc 	movw	r3, #31420	; 0x7abc
  593254:	e92d4010 	push	{r4, lr}
  593258:	e79f2002 	ldr	r2, [pc, r2]
  59325c:	e3403001 	movt	r3, #1	; 0x1
  593260:	e1a04000 	mov	r4, r0
  593264:	e5922000 	ldr	r2, [r2]
  593268:	e7923003 	ldr	r3, [r2, r3]
  59326c:	e593301c 	ldr	r3, [r3, #28]
  593270:	e1a00003 	mov	r0, r3
  593274:	e5933000 	ldr	r3, [r3]
  593278:	e1a0e00f 	mov	lr, pc
  59327c:	e593f010 	ldr	pc, [r3, #16]
  593280:	e58409d4 	str	r0, [r4, #2516]
  593284:	e8bd8010 	pop	{r4, pc}
  593288:	008f6a2c 	.word	0x008f6a2c
