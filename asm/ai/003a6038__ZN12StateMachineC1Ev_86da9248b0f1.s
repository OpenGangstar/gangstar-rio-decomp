/* _ZN12StateMachineC1Ev
 * StateMachine::StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19215
 * Address: 0x003a6038  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19215
 * Status: analysis listing
 */

003a6038 <_ZN12StateMachineC1Ev>:
  3a6038:	e59fc058 	ldr	ip, [pc, #88]	; 3a6098 <_ZN12StateMachineC1Ev+0x60>
  3a603c:	e3a02000 	mov	r2, #0	; 0x0
  3a6040:	e59f1054 	ldr	r1, [pc, #84]	; 3a609c <_ZN12StateMachineC1Ev+0x64>
  3a6044:	e08fc00c 	add	ip, pc, ip
  3a6048:	ed9f7b10 	vldr	d7, [pc, #64]	; 3a6090 <_ZN12StateMachineC1Ev+0x58>
  3a604c:	e5c0202c 	strb	r2, [r0, #44]
  3a6050:	e79c1001 	ldr	r1, [ip, r1]
  3a6054:	e3e0c000 	mvn	ip, #0	; 0x0
  3a6058:	e5802008 	str	r2, [r0, #8]
  3a605c:	e580c028 	str	ip, [r0, #40]
  3a6060:	e281c054 	add	ip, r1, #84	; 0x54
  3a6064:	ed807b08 	vstr	d7, [r0, #32]
  3a6068:	e580c00c 	str	ip, [r0, #12]
  3a606c:	e281c008 	add	ip, r1, #8	; 0x8
  3a6070:	e5802010 	str	r2, [r0, #16]
  3a6074:	e2811034 	add	r1, r1, #52	; 0x34
  3a6078:	e580c000 	str	ip, [r0]
  3a607c:	e5801004 	str	r1, [r0, #4]
  3a6080:	e5802014 	str	r2, [r0, #20]
  3a6084:	e5802018 	str	r2, [r0, #24]
  3a6088:	e12fff1e 	bx	lr
  3a608c:	e320f000 	nop	{0}
  3a6090:	00000000 	.word	0x00000000
  3a6094:	00000000 	.word	0x00000000
  3a6098:	00adf460 	.word	0x00adf460
  3a609c:	00000b10 	.word	0x00000b10
