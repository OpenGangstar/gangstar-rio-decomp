/* _ZN9Character18removeFromDebuggerEv
 * Character::removeFromDebugger()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6940
 * Address: 0x0059002c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 6940
 * Status: analysis listing
 */

0059002c <_ZN9Character18removeFromDebuggerEv>:
  59002c:	e92d4010 	push	{r4, lr}
  590030:	e5903ab4 	ldr	r3, [r0, #2740]
  590034:	e1a04000 	mov	r4, r0
  590038:	e3530000 	cmp	r3, #0	; 0x0
  59003c:	0a000003 	beq	590050 <_ZN9Character18removeFromDebuggerEv+0x24>
  590040:	e1a00003 	mov	r0, r3
  590044:	e5933000 	ldr	r3, [r3]
  590048:	e1a0e00f 	mov	lr, pc
  59004c:	e593f004 	ldr	pc, [r3, #4]
  590050:	e3a03000 	mov	r3, #0	; 0x0
  590054:	e5843ab4 	str	r3, [r4, #2740]
  590058:	e8bd8010 	pop	{r4, pc}
