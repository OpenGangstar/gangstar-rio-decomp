/* _ZN12StreamReader12readStringExEP11IStreamBasePcy
 * StreamReader::readStringEx(IStreamBase*, char*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15603
 * Address: 0x0038f420  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15603
 * Status: analysis listing
 */

0038f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>:
  38f420:	e92d4070 	push	{r4, r5, r6, lr}
  38f424:	e590c000 	ldr	ip, [r0]
  38f428:	e1a04002 	mov	r4, r2
  38f42c:	e1a05003 	mov	r5, r3
  38f430:	e1a0e00f 	mov	lr, pc
  38f434:	e59cf014 	ldr	pc, [ip, #20]
  38f438:	e3a03000 	mov	r3, #0	; 0x0
  38f43c:	e1500004 	cmp	r0, r4
  38f440:	0a000001 	beq	38f44c <_ZN12StreamReader12readStringExEP11IStreamBasePcy+0x2c>
  38f444:	e2030001 	and	r0, r3, #1	; 0x1
  38f448:	e8bd8070 	pop	{r4, r5, r6, pc}
  38f44c:	e1510005 	cmp	r1, r5
  38f450:	03a03001 	moveq	r3, #1	; 0x1
  38f454:	e2030001 	and	r0, r3, #1	; 0x1
  38f458:	e8bd8070 	pop	{r4, r5, r6, pc}
