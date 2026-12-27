/* _ZN13ScriptManager19pauseRunningScriptsEPK6Script
 * ScriptManager::pauseRunningScripts(Script const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5003
 * Address: 0x0055713c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 5003
 * Status: analysis listing
 */

0055713c <_ZN13ScriptManager19pauseRunningScriptsEPK6Script>:
  55713c:	e92d4070 	push	{r4, r5, r6, lr}
  557140:	e5902470 	ldr	r2, [r0, #1136]
  557144:	e1a05000 	mov	r5, r0
  557148:	e1a06001 	mov	r6, r1
  55714c:	e3520000 	cmp	r2, #0	; 0x0
  557150:	d8bd8070 	pople	{r4, r5, r6, pc}
  557154:	e3a04000 	mov	r4, #0	; 0x0
  557158:	ea000001 	b	557164 <_ZN13ScriptManager19pauseRunningScriptsEPK6Script+0x28>
  55715c:	e1540002 	cmp	r4, r2
  557160:	aa00000d 	bge	55719c <_ZN13ScriptManager19pauseRunningScriptsEPK6Script+0x60>
  557164:	e5953458 	ldr	r3, [r5, #1112]
  557168:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  55716c:	e2844001 	add	r4, r4, #1	; 0x1
  557170:	e1500006 	cmp	r0, r6
  557174:	0afffff8 	beq	55715c <_ZN13ScriptManager19pauseRunningScriptsEPK6Script+0x20>
  557178:	e590301c 	ldr	r3, [r0, #28]
  55717c:	e3530002 	cmp	r3, #2	; 0x2
  557180:	1afffff5 	bne	55715c <_ZN13ScriptManager19pauseRunningScriptsEPK6Script+0x20>
  557184:	e3e02000 	mvn	r2, #0	; 0x0
  557188:	e3a01005 	mov	r1, #5	; 0x5
  55718c:	ebfcb0d7 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  557190:	e5952470 	ldr	r2, [r5, #1136]
  557194:	e1540002 	cmp	r4, r2
  557198:	bafffff1 	blt	557164 <_ZN13ScriptManager19pauseRunningScriptsEPK6Script+0x28>
  55719c:	e8bd8070 	pop	{r4, r5, r6, pc}
