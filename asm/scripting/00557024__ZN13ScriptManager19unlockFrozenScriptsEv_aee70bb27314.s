/* _ZN13ScriptManager19unlockFrozenScriptsEv
 * ScriptManager::unlockFrozenScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6664
 * Address: 0x00557024  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 6664
 * Status: analysis listing
 */

00557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>:
  557024:	e59f306c 	ldr	r3, [pc, #108]	; 557098 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x74>
  557028:	e92d4070 	push	{r4, r5, r6, lr}
  55702c:	e79f3003 	ldr	r3, [pc, r3]
  557030:	e5902470 	ldr	r2, [r0, #1136]
  557034:	e1a05000 	mov	r5, r0
  557038:	e5933000 	ldr	r3, [r3]
  55703c:	e3520000 	cmp	r2, #0	; 0x0
  557040:	e5936c14 	ldr	r6, [r3, #3092]
  557044:	d8bd8070 	pople	{r4, r5, r6, pc}
  557048:	e3a04000 	mov	r4, #0	; 0x0
  55704c:	ea000001 	b	557058 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x34>
  557050:	e1540002 	cmp	r4, r2
  557054:	aa00000e 	bge	557094 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x70>
  557058:	e5953458 	ldr	r3, [r5, #1112]
  55705c:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  557060:	e2844001 	add	r4, r4, #1	; 0x1
  557064:	e590301c 	ldr	r3, [r0, #28]
  557068:	e3530001 	cmp	r3, #1	; 0x1
  55706c:	1afffff7 	bne	557050 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x2c>
  557070:	e5903024 	ldr	r3, [r0, #36]
  557074:	e1530006 	cmp	r3, r6
  557078:	1afffff4 	bne	557050 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x2c>
  55707c:	e3e02000 	mvn	r2, #0	; 0x0
  557080:	e3a01002 	mov	r1, #2	; 0x2
  557084:	ebfcb119 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  557088:	e5952470 	ldr	r2, [r5, #1136]
  55708c:	e1540002 	cmp	r4, r2
  557090:	bafffff0 	blt	557058 <_ZN13ScriptManager19unlockFrozenScriptsEv+0x34>
  557094:	e8bd8070 	pop	{r4, r5, r6, pc}
  557098:	00931bc0 	.word	0x00931bc0
