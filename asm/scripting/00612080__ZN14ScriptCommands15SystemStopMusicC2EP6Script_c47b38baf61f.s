/* _ZN14ScriptCommands15SystemStopMusicC2EP6Script
 * ScriptCommands::SystemStopMusic::SystemStopMusic(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5674
 * Address: 0x00612080  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5674
 * Status: analysis listing
 */

00612080 <_ZN14ScriptCommands15SystemStopMusicC2EP6Script>:
  612080:	e59f2040 	ldr	r2, [pc, #64]	; 6120c8 <_ZN14ScriptCommands15SystemStopMusicC2EP6Script+0x48>
  612084:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612088:	e59fc03c 	ldr	ip, [pc, #60]	; 6120cc <_ZN14ScriptCommands15SystemStopMusicC2EP6Script+0x4c>
  61208c:	e59f403c 	ldr	r4, [pc, #60]	; 6120d0 <_ZN14ScriptCommands15SystemStopMusicC2EP6Script+0x50>
  612090:	e08f2002 	add	r2, pc, r2
  612094:	e5801004 	str	r1, [r0, #4]
  612098:	e792c00c 	ldr	ip, [r2, ip]
  61209c:	e7924004 	ldr	r4, [r2, r4]
  6120a0:	e3a02000 	mov	r2, #0	; 0x0
  6120a4:	e580200c 	str	r2, [r0, #12]
  6120a8:	e28c2040 	add	r2, ip, #64	; 0x40
  6120ac:	e284400c 	add	r4, r4, #12	; 0xc
  6120b0:	e28cc008 	add	ip, ip, #8	; 0x8
  6120b4:	e5804010 	str	r4, [r0, #16]
  6120b8:	e5802008 	str	r2, [r0, #8]
  6120bc:	e580c000 	str	ip, [r0]
  6120c0:	e8bd0010 	pop	{r4}
  6120c4:	e12fff1e 	bx	lr
  6120c8:	00873414 	.word	0x00873414
  6120cc:	000021bc 	.word	0x000021bc
  6120d0:	000041b8 	.word	0x000041b8
