/* _ZN12StateMachineD1Ev
 * StateMachine::~StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32762
 * Address: 0x003a6100  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32762
 * Status: analysis listing
 */

003a6100 <_ZN12StateMachineD1Ev>:
  3a6100:	e59f2040 	ldr	r2, [pc, #64]	; 3a6148 <_ZN12StateMachineD1Ev+0x48>
  3a6104:	e59f3040 	ldr	r3, [pc, #64]	; 3a614c <_ZN12StateMachineD1Ev+0x4c>
  3a6108:	e92d4010 	push	{r4, lr}
  3a610c:	e08f2002 	add	r2, pc, r2
  3a6110:	e1a04000 	mov	r4, r0
  3a6114:	e5900010 	ldr	r0, [r0, #16]
  3a6118:	e7923003 	ldr	r3, [r2, r3]
  3a611c:	e3500000 	cmp	r0, #0	; 0x0
  3a6120:	e2832054 	add	r2, r3, #84	; 0x54
  3a6124:	e584200c 	str	r2, [r4, #12]
  3a6128:	e2832008 	add	r2, r3, #8	; 0x8
  3a612c:	e2833034 	add	r3, r3, #52	; 0x34
  3a6130:	e884000c 	stm	r4, {r2, r3}
  3a6134:	0a000001 	beq	3a6140 <_ZN12StateMachineD1Ev+0x40>
  3a6138:	e3a01000 	mov	r1, #0	; 0x0
  3a613c:	ebff988f 	bl	38c380 <_Z10CustomFreePvi>
  3a6140:	e1a00004 	mov	r0, r4
  3a6144:	e8bd8010 	pop	{r4, pc}
  3a6148:	00adf398 	.word	0x00adf398
  3a614c:	00000b10 	.word	0x00000b10
