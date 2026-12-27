/* _ZN9GS3DStuff13streamingInitEv
 * GS3DStuff::streamingInit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28029
 * Address: 0x003b8160  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 28029
 * Status: analysis listing
 */

003b8160 <_ZN9GS3DStuff13streamingInitEv>:
  3b8160:	e59f3040 	ldr	r3, [pc, #64]	; 3b81a8 <_ZN9GS3DStuff13streamingInitEv+0x48>
  3b8164:	e3a02003 	mov	r2, #3	; 0x3
  3b8168:	e92d4010 	push	{r4, lr}
  3b816c:	e79f3003 	ldr	r3, [pc, r3]
  3b8170:	e5832000 	str	r2, [r3]
  3b8174:	e3a02000 	mov	r2, #0	; 0x0
  3b8178:	e59f302c 	ldr	r3, [pc, #44]	; 3b81ac <_ZN9GS3DStuff13streamingInitEv+0x4c>
  3b817c:	e79f3003 	ldr	r3, [pc, r3]
  3b8180:	e5832000 	str	r2, [r3]
  3b8184:	e3a020c8 	mov	r2, #200	; 0xc8
  3b8188:	e59f3020 	ldr	r3, [pc, #32]	; 3b81b0 <_ZN9GS3DStuff13streamingInitEv+0x50>
  3b818c:	e79f3003 	ldr	r3, [pc, r3]
  3b8190:	e5832000 	str	r2, [r3]
  3b8194:	ebff4a57 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b8198:	eb01b178 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3b819c:	ebff4a55 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b81a0:	e8bd4010 	pop	{r4, lr}
  3b81a4:	ea01ab2d 	b	422e60 <_ZN11CHudManager4lockEv>
  3b81a8:	00ace0f4 	.word	0x00ace0f4
  3b81ac:	00ad0ea0 	.word	0x00ad0ea0
  3b81b0:	00ad0240 	.word	0x00ad0240
