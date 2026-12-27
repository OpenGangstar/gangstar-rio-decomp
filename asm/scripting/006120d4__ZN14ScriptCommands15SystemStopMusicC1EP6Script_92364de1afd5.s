/* _ZN14ScriptCommands15SystemStopMusicC1EP6Script
 * ScriptCommands::SystemStopMusic::SystemStopMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34459
 * Address: 0x006120d4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34459
 * Status: analysis listing
 */

006120d4 <_ZN14ScriptCommands15SystemStopMusicC1EP6Script>:
  6120d4:	e59f2040 	ldr	r2, [pc, #64]	; 61211c <_ZN14ScriptCommands15SystemStopMusicC1EP6Script+0x48>
  6120d8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6120dc:	e59fc03c 	ldr	ip, [pc, #60]	; 612120 <_ZN14ScriptCommands15SystemStopMusicC1EP6Script+0x4c>
  6120e0:	e59f403c 	ldr	r4, [pc, #60]	; 612124 <_ZN14ScriptCommands15SystemStopMusicC1EP6Script+0x50>
  6120e4:	e08f2002 	add	r2, pc, r2
  6120e8:	e5801004 	str	r1, [r0, #4]
  6120ec:	e792c00c 	ldr	ip, [r2, ip]
  6120f0:	e7924004 	ldr	r4, [r2, r4]
  6120f4:	e3a02000 	mov	r2, #0	; 0x0
  6120f8:	e580200c 	str	r2, [r0, #12]
  6120fc:	e28c2040 	add	r2, ip, #64	; 0x40
  612100:	e284400c 	add	r4, r4, #12	; 0xc
  612104:	e28cc008 	add	ip, ip, #8	; 0x8
  612108:	e5804010 	str	r4, [r0, #16]
  61210c:	e5802008 	str	r2, [r0, #8]
  612110:	e580c000 	str	ip, [r0]
  612114:	e8bd0010 	pop	{r4}
  612118:	e12fff1e 	bx	lr
  61211c:	008733c0 	.word	0x008733c0
  612120:	000021bc 	.word	0x000021bc
  612124:	000041b8 	.word	0x000041b8
