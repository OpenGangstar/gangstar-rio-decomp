/* _ZN14ScriptCommands15SystemPlayMusicC1EP6Script
 * ScriptCommands::SystemPlayMusic::SystemPlayMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5186
 * Address: 0x00611f7c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5186
 * Status: analysis listing
 */

00611f7c <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script>:
  611f7c:	e59f2044 	ldr	r2, [pc, #68]	; 611fc8 <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script+0x4c>
  611f80:	e92d0030 	push	{r4, r5}
  611f84:	e59fc040 	ldr	ip, [pc, #64]	; 611fcc <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script+0x50>
  611f88:	e59f4040 	ldr	r4, [pc, #64]	; 611fd0 <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script+0x54>
  611f8c:	e08f2002 	add	r2, pc, r2
  611f90:	e3a05000 	mov	r5, #0	; 0x0
  611f94:	e5801004 	str	r1, [r0, #4]
  611f98:	e792c00c 	ldr	ip, [r2, ip]
  611f9c:	e7924004 	ldr	r4, [r2, r4]
  611fa0:	e5805010 	str	r5, [r0, #16]
  611fa4:	e28c2040 	add	r2, ip, #64	; 0x40
  611fa8:	e284400c 	add	r4, r4, #12	; 0xc
  611fac:	e28cc008 	add	ip, ip, #8	; 0x8
  611fb0:	e5804014 	str	r4, [r0, #20]
  611fb4:	e5802008 	str	r2, [r0, #8]
  611fb8:	e580c000 	str	ip, [r0]
  611fbc:	e580500c 	str	r5, [r0, #12]
  611fc0:	e8bd0030 	pop	{r4, r5}
  611fc4:	e12fff1e 	bx	lr
  611fc8:	00873518 	.word	0x00873518
  611fcc:	00002ab0 	.word	0x00002ab0
  611fd0:	000041b8 	.word	0x000041b8
