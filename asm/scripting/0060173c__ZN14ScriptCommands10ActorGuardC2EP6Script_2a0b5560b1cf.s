/* _ZN14ScriptCommands10ActorGuardC2EP6Script
 * ScriptCommands::ActorGuard::ActorGuard(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9334
 * Address: 0x0060173c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9334
 * Status: analysis listing
 */

0060173c <_ZN14ScriptCommands10ActorGuardC2EP6Script>:
  60173c:	e59f2040 	ldr	r2, [pc, #64]	; 601784 <_ZN14ScriptCommands10ActorGuardC2EP6Script+0x48>
  601740:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  601744:	e59fc03c 	ldr	ip, [pc, #60]	; 601788 <_ZN14ScriptCommands10ActorGuardC2EP6Script+0x4c>
  601748:	e59f403c 	ldr	r4, [pc, #60]	; 60178c <_ZN14ScriptCommands10ActorGuardC2EP6Script+0x50>
  60174c:	e08f2002 	add	r2, pc, r2
  601750:	e5801004 	str	r1, [r0, #4]
  601754:	e792c00c 	ldr	ip, [r2, ip]
  601758:	e7924004 	ldr	r4, [r2, r4]
  60175c:	e3a02000 	mov	r2, #0	; 0x0
  601760:	e580200c 	str	r2, [r0, #12]
  601764:	e28c2040 	add	r2, ip, #64	; 0x40
  601768:	e284400c 	add	r4, r4, #12	; 0xc
  60176c:	e28cc008 	add	ip, ip, #8	; 0x8
  601770:	e5804010 	str	r4, [r0, #16]
  601774:	e5802008 	str	r2, [r0, #8]
  601778:	e580c000 	str	ip, [r0]
  60177c:	e8bd0010 	pop	{r4}
  601780:	e12fff1e 	bx	lr
  601784:	00883d58 	.word	0x00883d58
  601788:	00000b40 	.word	0x00000b40
  60178c:	000041b8 	.word	0x000041b8
