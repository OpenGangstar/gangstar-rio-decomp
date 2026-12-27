/* _ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi
 * ScriptManager::freezeRunningScripts(Script const*, Player::eContext, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34089
 * Address: 0x00556f90  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34089
 * Status: analysis listing
 */

00556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>:
  556f90:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  556f94:	e1a08003 	mov	r8, r3
  556f98:	e59f3080 	ldr	r3, [pc, #128]	; 557020 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x90>
  556f9c:	e1a04000 	mov	r4, r0
  556fa0:	e1a05001 	mov	r5, r1
  556fa4:	e1a06002 	mov	r6, r2
  556fa8:	e79f3003 	ldr	r3, [pc, r3]
  556fac:	e5933000 	ldr	r3, [r3]
  556fb0:	e3530000 	cmp	r3, #0	; 0x0
  556fb4:	0a000001 	beq	556fc0 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x30>
  556fb8:	e3720001 	cmn	r2, #1	; 0x1
  556fbc:	05936c14 	ldreq	r6, [r3, #3092]
  556fc0:	e5942470 	ldr	r2, [r4, #1136]
  556fc4:	e3520000 	cmp	r2, #0	; 0x0
  556fc8:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  556fcc:	e3a07000 	mov	r7, #0	; 0x0
  556fd0:	ea000001 	b	556fdc <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x4c>
  556fd4:	e1570002 	cmp	r7, r2
  556fd8:	aa00000f 	bge	55701c <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x8c>
  556fdc:	e5943458 	ldr	r3, [r4, #1112]
  556fe0:	e7930107 	ldr	r0, [r3, r7, lsl #2]
  556fe4:	e2877001 	add	r7, r7, #1	; 0x1
  556fe8:	e1500005 	cmp	r0, r5
  556fec:	0afffff8 	beq	556fd4 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x44>
  556ff0:	e590301c 	ldr	r3, [r0, #28]
  556ff4:	e3530002 	cmp	r3, #2	; 0x2
  556ff8:	1afffff5 	bne	556fd4 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x44>
  556ffc:	e5903024 	ldr	r3, [r0, #36]
  557000:	e1530006 	cmp	r3, r6
  557004:	1afffff2 	bne	556fd4 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x44>
  557008:	e1a01008 	mov	r1, r8
  55700c:	ebfcb195 	bl	483668 <_ZN6Script6freezeEi>
  557010:	e5942470 	ldr	r2, [r4, #1136]
  557014:	e1570002 	cmp	r7, r2
  557018:	baffffef 	blt	556fdc <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi+0x4c>
  55701c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  557020:	00931c44 	.word	0x00931c44
