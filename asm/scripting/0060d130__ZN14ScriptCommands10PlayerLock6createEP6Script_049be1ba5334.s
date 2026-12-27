/* _ZN14ScriptCommands10PlayerLock6createEP6Script
 * ScriptCommands::PlayerLock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28007
 * Address: 0x0060d130  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28007
 * Status: analysis listing
 */

0060d130 <_ZN14ScriptCommands10PlayerLock6createEP6Script>:
  60d130:	e59f102c 	ldr	r1, [pc, #44]	; 60d164 <_ZN14ScriptCommands10PlayerLock6createEP6Script+0x34>
  60d134:	e30125be 	movw	r2, #5566	; 0x15be
  60d138:	e92d4070 	push	{r4, r5, r6, lr}
  60d13c:	e3a03001 	mov	r3, #1	; 0x1
  60d140:	e1a04000 	mov	r4, r0
  60d144:	e08f1001 	add	r1, pc, r1
  60d148:	e3a00014 	mov	r0, #20	; 0x14
  60d14c:	ebf5fc56 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60d150:	e1a01004 	mov	r1, r4
  60d154:	e1a05000 	mov	r5, r0
  60d158:	eb000017 	bl	60d1bc <_ZN14ScriptCommands10PlayerLockC1EP6Script>
  60d15c:	e1a00005 	mov	r0, r5
  60d160:	e8bd8070 	pop	{r4, r5, r6, pc}
  60d164:	007462a0 	.word	0x007462a0
