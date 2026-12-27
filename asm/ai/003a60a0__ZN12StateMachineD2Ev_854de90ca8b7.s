/* _ZN12StateMachineD2Ev
 * StateMachine::~StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7953
 * Address: 0x003a60a0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7953
 * Status: analysis listing
 */

003a60a0 <_ZN12StateMachineD2Ev>:
  3a60a0:	e59f2040 	ldr	r2, [pc, #64]	; 3a60e8 <_ZN12StateMachineD2Ev+0x48>
  3a60a4:	e59f3040 	ldr	r3, [pc, #64]	; 3a60ec <_ZN12StateMachineD2Ev+0x4c>
  3a60a8:	e92d4010 	push	{r4, lr}
  3a60ac:	e08f2002 	add	r2, pc, r2
  3a60b0:	e1a04000 	mov	r4, r0
  3a60b4:	e5900010 	ldr	r0, [r0, #16]
  3a60b8:	e7923003 	ldr	r3, [r2, r3]
  3a60bc:	e3500000 	cmp	r0, #0	; 0x0
  3a60c0:	e2832054 	add	r2, r3, #84	; 0x54
  3a60c4:	e584200c 	str	r2, [r4, #12]
  3a60c8:	e2832008 	add	r2, r3, #8	; 0x8
  3a60cc:	e2833034 	add	r3, r3, #52	; 0x34
  3a60d0:	e884000c 	stm	r4, {r2, r3}
  3a60d4:	0a000001 	beq	3a60e0 <_ZN12StateMachineD2Ev+0x40>
  3a60d8:	e3a01000 	mov	r1, #0	; 0x0
  3a60dc:	ebff98a7 	bl	38c380 <_Z10CustomFreePvi>
  3a60e0:	e1a00004 	mov	r0, r4
  3a60e4:	e8bd8010 	pop	{r4, pc}
  3a60e8:	00adf3f8 	.word	0x00adf3f8
  3a60ec:	00000b10 	.word	0x00000b10
