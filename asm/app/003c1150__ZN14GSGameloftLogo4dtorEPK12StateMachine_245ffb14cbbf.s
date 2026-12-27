/* _ZN14GSGameloftLogo4dtorEPK12StateMachine
 * GSGameloftLogo::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9120
 * Address: 0x003c1150  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSGameloftLogo; source candidate from embedded path
 * Source file candidate: GSGameloftLogo.cpp
 * Section: .text
 * Alias symbol indices: 9120
 * Status: analysis listing
 */

003c1150 <_ZN14GSGameloftLogo4dtorEPK12StateMachine>:
  3c1150:	e92d4010 	push	{r4, lr}
  3c1154:	e5903004 	ldr	r3, [r0, #4]
  3c1158:	e1a04000 	mov	r4, r0
  3c115c:	e3530000 	cmp	r3, #0	; 0x0
  3c1160:	0a000003 	beq	3c1174 <_ZN14GSGameloftLogo4dtorEPK12StateMachine+0x24>
  3c1164:	e1a00003 	mov	r0, r3
  3c1168:	e5933000 	ldr	r3, [r3]
  3c116c:	e1a0e00f 	mov	lr, pc
  3c1170:	e593f004 	ldr	pc, [r3, #4]
  3c1174:	e3a03000 	mov	r3, #0	; 0x0
  3c1178:	e5843004 	str	r3, [r4, #4]
  3c117c:	e8bd8010 	pop	{r4, pc}
