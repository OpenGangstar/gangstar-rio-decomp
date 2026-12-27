/* _ZNK13ScriptManager13getScriptNameEPK6Script
 * ScriptManager::getScriptName(Script const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25887
 * Address: 0x0055b040  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 25887
 * Status: analysis listing
 */

0055b040 <_ZNK13ScriptManager13getScriptNameEPK6Script>:
  55b040:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  55b044:	e5904470 	ldr	r4, [r0, #1136]
  55b048:	e3540000 	cmp	r4, #0	; 0x0
  55b04c:	da00000c 	ble	55b084 <_ZNK13ScriptManager13getScriptNameEPK6Script+0x44>
  55b050:	e5902458 	ldr	r2, [r0, #1112]
  55b054:	e5923000 	ldr	r3, [r2]
  55b058:	e1530001 	cmp	r3, r1
  55b05c:	03a03000 	moveq	r3, #0	; 0x0
  55b060:	0a00000c 	beq	55b098 <_ZNK13ScriptManager13getScriptNameEPK6Script+0x58>
  55b064:	e3a03000 	mov	r3, #0	; 0x0
  55b068:	ea000002 	b	55b078 <_ZNK13ScriptManager13getScriptNameEPK6Script+0x38>
  55b06c:	e5b2c004 	ldr	ip, [r2, #4]!
  55b070:	e15c0001 	cmp	ip, r1
  55b074:	0a000006 	beq	55b094 <_ZNK13ScriptManager13getScriptNameEPK6Script+0x54>
  55b078:	e2833001 	add	r3, r3, #1	; 0x1
  55b07c:	e1530004 	cmp	r3, r4
  55b080:	1afffff9 	bne	55b06c <_ZNK13ScriptManager13getScriptNameEPK6Script+0x2c>
  55b084:	e59f0018 	ldr	r0, [pc, #24]	; 55b0a4 <_ZNK13ScriptManager13getScriptNameEPK6Script+0x64>
  55b088:	e08f0000 	add	r0, pc, r0
  55b08c:	e8bd0010 	pop	{r4}
  55b090:	e12fff1e 	bx	lr
  55b094:	e1a03103 	lsl	r3, r3, #2
  55b098:	e5902584 	ldr	r2, [r0, #1412]
  55b09c:	e7920003 	ldr	r0, [r2, r3]
  55b0a0:	eafffff9 	b	55b08c <_ZNK13ScriptManager13getScriptNameEPK6Script+0x4c>
  55b0a4:	0081945c 	.word	0x0081945c
