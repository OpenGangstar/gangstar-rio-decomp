/* _ZN6Script8updateAIEv
 * Script::updateAI()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30807
 * Address: 0x004831ec  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 30807
 * Status: analysis listing
 */

004831ec <_ZN6Script8updateAIEv>:
  4831ec:	e92d4070 	push	{r4, r5, r6, lr}
  4831f0:	e5902004 	ldr	r2, [r0, #4]
  4831f4:	e1a05000 	mov	r5, r0
  4831f8:	e3520000 	cmp	r2, #0	; 0x0
  4831fc:	d8bd8070 	pople	{r4, r5, r6, pc}
  483200:	e3a04000 	mov	r4, #0	; 0x0
  483204:	e5953014 	ldr	r3, [r5, #20]
  483208:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  48320c:	e2844001 	add	r4, r4, #1	; 0x1
  483210:	e2530000 	subs	r0, r3, #0	; 0x0
  483214:	0a000003 	beq	483228 <_ZN6Script8updateAIEv+0x3c>
  483218:	e5933000 	ldr	r3, [r3]
  48321c:	e1a0e00f 	mov	lr, pc
  483220:	e593f000 	ldr	pc, [r3]
  483224:	e5952004 	ldr	r2, [r5, #4]
  483228:	e1540002 	cmp	r4, r2
  48322c:	bafffff4 	blt	483204 <_ZN6Script8updateAIEv+0x18>
  483230:	e8bd8070 	pop	{r4, r5, r6, pc}
