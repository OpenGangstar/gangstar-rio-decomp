/* _ZN14ScriptCommands12TutorialHideC2EP6Script
 * ScriptCommands::TutorialHide::TutorialHide(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30085
 * Address: 0x00615140  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30085
 * Status: analysis listing
 */

00615140 <_ZN14ScriptCommands12TutorialHideC2EP6Script>:
  615140:	e59fc028 	ldr	ip, [pc, #40]	; 615170 <_ZN14ScriptCommands12TutorialHideC2EP6Script+0x30>
  615144:	e59f2028 	ldr	r2, [pc, #40]	; 615174 <_ZN14ScriptCommands12TutorialHideC2EP6Script+0x34>
  615148:	e08fc00c 	add	ip, pc, ip
  61514c:	e5801004 	str	r1, [r0, #4]
  615150:	e3a01000 	mov	r1, #0	; 0x0
  615154:	e580100c 	str	r1, [r0, #12]
  615158:	e79c2002 	ldr	r2, [ip, r2]
  61515c:	e2821040 	add	r1, r2, #64	; 0x40
  615160:	e2822008 	add	r2, r2, #8	; 0x8
  615164:	e5801008 	str	r1, [r0, #8]
  615168:	e5802000 	str	r2, [r0]
  61516c:	e12fff1e 	bx	lr
  615170:	0087035c 	.word	0x0087035c
  615174:	000006e4 	.word	0x000006e4
