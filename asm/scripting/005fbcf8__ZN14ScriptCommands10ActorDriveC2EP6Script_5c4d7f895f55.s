/* _ZN14ScriptCommands10ActorDriveC2EP6Script
 * ScriptCommands::ActorDrive::ActorDrive(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23881
 * Address: 0x005fbcf8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23881
 * Status: analysis listing
 */

005fbcf8 <_ZN14ScriptCommands10ActorDriveC2EP6Script>:
  5fbcf8:	e59f2040 	ldr	r2, [pc, #64]	; 5fbd40 <_ZN14ScriptCommands10ActorDriveC2EP6Script+0x48>
  5fbcfc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fbd00:	e59fc03c 	ldr	ip, [pc, #60]	; 5fbd44 <_ZN14ScriptCommands10ActorDriveC2EP6Script+0x4c>
  5fbd04:	e59f403c 	ldr	r4, [pc, #60]	; 5fbd48 <_ZN14ScriptCommands10ActorDriveC2EP6Script+0x50>
  5fbd08:	e08f2002 	add	r2, pc, r2
  5fbd0c:	e5801004 	str	r1, [r0, #4]
  5fbd10:	e792c00c 	ldr	ip, [r2, ip]
  5fbd14:	e7924004 	ldr	r4, [r2, r4]
  5fbd18:	e3a02000 	mov	r2, #0	; 0x0
  5fbd1c:	e580200c 	str	r2, [r0, #12]
  5fbd20:	e28c2040 	add	r2, ip, #64	; 0x40
  5fbd24:	e284400c 	add	r4, r4, #12	; 0xc
  5fbd28:	e28cc008 	add	ip, ip, #8	; 0x8
  5fbd2c:	e5804010 	str	r4, [r0, #16]
  5fbd30:	e5802008 	str	r2, [r0, #8]
  5fbd34:	e580c000 	str	ip, [r0]
  5fbd38:	e8bd0010 	pop	{r4}
  5fbd3c:	e12fff1e 	bx	lr
  5fbd40:	0088979c 	.word	0x0088979c
  5fbd44:	000034ec 	.word	0x000034ec
  5fbd48:	000041b8 	.word	0x000041b8
