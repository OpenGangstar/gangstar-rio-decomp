/* _ZN14ScriptCommands15SystemPlayMusicC2EP6Script
 * ScriptCommands::SystemPlayMusic::SystemPlayMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29243
 * Address: 0x00611f24  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29243
 * Status: analysis listing
 */

00611f24 <_ZN14ScriptCommands15SystemPlayMusicC2EP6Script>:
  611f24:	e59f2044 	ldr	r2, [pc, #68]	; 611f70 <_ZN14ScriptCommands15SystemPlayMusicC2EP6Script+0x4c>
  611f28:	e92d0030 	push	{r4, r5}
  611f2c:	e59fc040 	ldr	ip, [pc, #64]	; 611f74 <_ZN14ScriptCommands15SystemPlayMusicC2EP6Script+0x50>
  611f30:	e59f4040 	ldr	r4, [pc, #64]	; 611f78 <_ZN14ScriptCommands15SystemPlayMusicC2EP6Script+0x54>
  611f34:	e08f2002 	add	r2, pc, r2
  611f38:	e3a05000 	mov	r5, #0	; 0x0
  611f3c:	e5801004 	str	r1, [r0, #4]
  611f40:	e792c00c 	ldr	ip, [r2, ip]
  611f44:	e7924004 	ldr	r4, [r2, r4]
  611f48:	e5805010 	str	r5, [r0, #16]
  611f4c:	e28c2040 	add	r2, ip, #64	; 0x40
  611f50:	e284400c 	add	r4, r4, #12	; 0xc
  611f54:	e28cc008 	add	ip, ip, #8	; 0x8
  611f58:	e5804014 	str	r4, [r0, #20]
  611f5c:	e5802008 	str	r2, [r0, #8]
  611f60:	e580c000 	str	ip, [r0]
  611f64:	e580500c 	str	r5, [r0, #12]
  611f68:	e8bd0030 	pop	{r4, r5}
  611f6c:	e12fff1e 	bx	lr
  611f70:	00873570 	.word	0x00873570
  611f74:	00002ab0 	.word	0x00002ab0
  611f78:	000041b8 	.word	0x000041b8
