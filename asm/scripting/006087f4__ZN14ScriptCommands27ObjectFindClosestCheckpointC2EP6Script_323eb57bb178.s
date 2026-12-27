/* _ZN14ScriptCommands27ObjectFindClosestCheckpointC2EP6Script
 * ScriptCommands::ObjectFindClosestCheckpoint::ObjectFindClosestCheckpoint(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19500
 * Address: 0x006087f4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19500
 * Status: analysis listing
 */

006087f4 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC2EP6Script>:
  6087f4:	e59f2048 	ldr	r2, [pc, #72]	; 608844 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC2EP6Script+0x50>
  6087f8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6087fc:	e59fc044 	ldr	ip, [pc, #68]	; 608848 <_ZN14ScriptCommands27ObjectFindClosestCheckpointC2EP6Script+0x54>
  608800:	e59f4044 	ldr	r4, [pc, #68]	; 60884c <_ZN14ScriptCommands27ObjectFindClosestCheckpointC2EP6Script+0x58>
  608804:	e08f2002 	add	r2, pc, r2
  608808:	e5801004 	str	r1, [r0, #4]
  60880c:	e792c00c 	ldr	ip, [r2, ip]
  608810:	e7924004 	ldr	r4, [r2, r4]
  608814:	e3a02000 	mov	r2, #0	; 0x0
  608818:	e580200c 	str	r2, [r0, #12]
  60881c:	e28c2040 	add	r2, ip, #64	; 0x40
  608820:	e284400c 	add	r4, r4, #12	; 0xc
  608824:	e28cc008 	add	ip, ip, #8	; 0x8
  608828:	e5804018 	str	r4, [r0, #24]
  60882c:	e5802008 	str	r2, [r0, #8]
  608830:	e580c000 	str	ip, [r0]
  608834:	e5804010 	str	r4, [r0, #16]
  608838:	e5804014 	str	r4, [r0, #20]
  60883c:	e8bd0010 	pop	{r4}
  608840:	e12fff1e 	bx	lr
  608844:	0087cca0 	.word	0x0087cca0
  608848:	00003d48 	.word	0x00003d48
  60884c:	000041b8 	.word	0x000041b8
