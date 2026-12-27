/* _ZN12StateMachineC2Ev
 * StateMachine::StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14500
 * Address: 0x003a5fd0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14500
 * Status: analysis listing
 */

003a5fd0 <_ZN12StateMachineC2Ev>:
  3a5fd0:	e59fc058 	ldr	ip, [pc, #88]	; 3a6030 <_ZN12StateMachineC2Ev+0x60>
  3a5fd4:	e3a02000 	mov	r2, #0	; 0x0
  3a5fd8:	e59f1054 	ldr	r1, [pc, #84]	; 3a6034 <_ZN12StateMachineC2Ev+0x64>
  3a5fdc:	e08fc00c 	add	ip, pc, ip
  3a5fe0:	ed9f7b10 	vldr	d7, [pc, #64]	; 3a6028 <_ZN12StateMachineC2Ev+0x58>
  3a5fe4:	e5c0202c 	strb	r2, [r0, #44]
  3a5fe8:	e79c1001 	ldr	r1, [ip, r1]
  3a5fec:	e3e0c000 	mvn	ip, #0	; 0x0
  3a5ff0:	e5802008 	str	r2, [r0, #8]
  3a5ff4:	e580c028 	str	ip, [r0, #40]
  3a5ff8:	e281c054 	add	ip, r1, #84	; 0x54
  3a5ffc:	ed807b08 	vstr	d7, [r0, #32]
  3a6000:	e580c00c 	str	ip, [r0, #12]
  3a6004:	e281c008 	add	ip, r1, #8	; 0x8
  3a6008:	e5802010 	str	r2, [r0, #16]
  3a600c:	e2811034 	add	r1, r1, #52	; 0x34
  3a6010:	e580c000 	str	ip, [r0]
  3a6014:	e5801004 	str	r1, [r0, #4]
  3a6018:	e5802014 	str	r2, [r0, #20]
  3a601c:	e5802018 	str	r2, [r0, #24]
  3a6020:	e12fff1e 	bx	lr
  3a6024:	e320f000 	nop	{0}
  3a6028:	00000000 	.word	0x00000000
  3a602c:	00000000 	.word	0x00000000
  3a6030:	00adf4c8 	.word	0x00adf4c8
  3a6034:	00000b10 	.word	0x00000b10
