/* _ZN14ScriptCommands14SystemOpenMenuC2EP6Script
 * ScriptCommands::SystemOpenMenu::SystemOpenMenu(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19597
 * Address: 0x006137c8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19597
 * Status: analysis listing
 */

006137c8 <_ZN14ScriptCommands14SystemOpenMenuC2EP6Script>:
  6137c8:	e59f2040 	ldr	r2, [pc, #64]	; 613810 <_ZN14ScriptCommands14SystemOpenMenuC2EP6Script+0x48>
  6137cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6137d0:	e59fc03c 	ldr	ip, [pc, #60]	; 613814 <_ZN14ScriptCommands14SystemOpenMenuC2EP6Script+0x4c>
  6137d4:	e59f403c 	ldr	r4, [pc, #60]	; 613818 <_ZN14ScriptCommands14SystemOpenMenuC2EP6Script+0x50>
  6137d8:	e08f2002 	add	r2, pc, r2
  6137dc:	e5801004 	str	r1, [r0, #4]
  6137e0:	e792c00c 	ldr	ip, [r2, ip]
  6137e4:	e7924004 	ldr	r4, [r2, r4]
  6137e8:	e3a02000 	mov	r2, #0	; 0x0
  6137ec:	e580200c 	str	r2, [r0, #12]
  6137f0:	e28c2040 	add	r2, ip, #64	; 0x40
  6137f4:	e284400c 	add	r4, r4, #12	; 0xc
  6137f8:	e28cc008 	add	ip, ip, #8	; 0x8
  6137fc:	e5804010 	str	r4, [r0, #16]
  613800:	e5802008 	str	r2, [r0, #8]
  613804:	e580c000 	str	ip, [r0]
  613808:	e8bd0010 	pop	{r4}
  61380c:	e12fff1e 	bx	lr
  613810:	00871ccc 	.word	0x00871ccc
  613814:	00003a58 	.word	0x00003a58
  613818:	000041b8 	.word	0x000041b8
