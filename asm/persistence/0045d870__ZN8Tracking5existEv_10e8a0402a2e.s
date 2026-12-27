/* _ZN8Tracking5existEv
 * Tracking::exist()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28649
 * Address: 0x0045d870  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28649
 * Status: analysis listing
 */

0045d870 <_ZN8Tracking5existEv>:
  45d870:	e59f3058 	ldr	r3, [pc, #88]	; 45d8d0 <_ZN8Tracking5existEv+0x60>
  45d874:	e3a02081 	mov	r2, #129	; 0x81
  45d878:	e92d4030 	push	{r4, r5, lr}
  45d87c:	e79f4003 	ldr	r4, [pc, r3]
  45d880:	e24ddd16 	sub	sp, sp, #1408	; 0x580
  45d884:	e59f1048 	ldr	r1, [pc, #72]	; 45d8d4 <_ZN8Tracking5existEv+0x64>
  45d888:	e5943000 	ldr	r3, [r4]
  45d88c:	e24dd004 	sub	sp, sp, #4	; 0x4
  45d890:	e08f1001 	add	r1, pc, r1
  45d894:	e1a0000d 	mov	r0, sp
  45d898:	e58d357c 	str	r3, [sp, #1404]
  45d89c:	eb0360a7 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45d8a0:	e1a0000d 	mov	r0, sp
  45d8a4:	e5dd5004 	ldrb	r5, [sp, #4]
  45d8a8:	eb0360ce 	bl	535be8 <_ZN10FileStreamD1Ev>
  45d8ac:	e59d257c 	ldr	r2, [sp, #1404]
  45d8b0:	e5943000 	ldr	r3, [r4]
  45d8b4:	e1a00005 	mov	r0, r5
  45d8b8:	e1520003 	cmp	r2, r3
  45d8bc:	1a000002 	bne	45d8cc <_ZN8Tracking5existEv+0x5c>
  45d8c0:	e28ddf61 	add	sp, sp, #388	; 0x184
  45d8c4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45d8c8:	e8bd8030 	pop	{r4, r5, pc}
  45d8cc:	ebfc4c56 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45d8d0:	00a2bc60 	.word	0x00a2bc60
  45d8d4:	008da0c0 	.word	0x008da0c0
