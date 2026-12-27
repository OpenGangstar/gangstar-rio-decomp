/* _ZN14ScriptCommands12ObjectMoveToC1EP6Script
 * ScriptCommands::ObjectMoveTo::ObjectMoveTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22329
 * Address: 0x00609128  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22329
 * Status: analysis listing
 */

00609128 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script>:
  609128:	e59f2044 	ldr	r2, [pc, #68]	; 609174 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script+0x4c>
  60912c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  609130:	e59fc040 	ldr	ip, [pc, #64]	; 609178 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script+0x50>
  609134:	e59f4040 	ldr	r4, [pc, #64]	; 60917c <_ZN14ScriptCommands12ObjectMoveToC1EP6Script+0x54>
  609138:	e08f2002 	add	r2, pc, r2
  60913c:	e5801004 	str	r1, [r0, #4]
  609140:	e792c00c 	ldr	ip, [r2, ip]
  609144:	e7924004 	ldr	r4, [r2, r4]
  609148:	e3a02000 	mov	r2, #0	; 0x0
  60914c:	e580200c 	str	r2, [r0, #12]
  609150:	e28c2040 	add	r2, ip, #64	; 0x40
  609154:	e284400c 	add	r4, r4, #12	; 0xc
  609158:	e28cc008 	add	ip, ip, #8	; 0x8
  60915c:	e5804014 	str	r4, [r0, #20]
  609160:	e5802008 	str	r2, [r0, #8]
  609164:	e580c000 	str	ip, [r0]
  609168:	e5804010 	str	r4, [r0, #16]
  60916c:	e8bd0010 	pop	{r4}
  609170:	e12fff1e 	bx	lr
  609174:	0087c36c 	.word	0x0087c36c
  609178:	0000246c 	.word	0x0000246c
  60917c:	000041b8 	.word	0x000041b8
