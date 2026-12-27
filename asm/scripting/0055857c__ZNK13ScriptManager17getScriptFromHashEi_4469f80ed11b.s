/* _ZNK13ScriptManager17getScriptFromHashEi
 * ScriptManager::getScriptFromHash(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18655
 * Address: 0x0055857c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 18655
 * Status: analysis listing
 */

0055857c <_ZNK13ScriptManager17getScriptFromHashEi>:
  55857c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  558580:	e5906470 	ldr	r6, [r0, #1136]
  558584:	e1a05000 	mov	r5, r0
  558588:	e1a07001 	mov	r7, r1
  55858c:	e3560000 	cmp	r6, #0	; 0x0
  558590:	da00000e 	ble	5585d0 <_ZNK13ScriptManager17getScriptFromHashEi+0x54>
  558594:	e3a04000 	mov	r4, #0	; 0x0
  558598:	ea000001 	b	5585a4 <_ZNK13ScriptManager17getScriptFromHashEi+0x28>
  55859c:	e1540006 	cmp	r4, r6
  5585a0:	0a00000a 	beq	5585d0 <_ZNK13ScriptManager17getScriptFromHashEi+0x54>
  5585a4:	e5953458 	ldr	r3, [r5, #1112]
  5585a8:	e1a00005 	mov	r0, r5
  5585ac:	e1a08104 	lsl	r8, r4, #2
  5585b0:	e7931104 	ldr	r1, [r3, r4, lsl #2]
  5585b4:	e2844001 	add	r4, r4, #1	; 0x1
  5585b8:	ebffffe6 	bl	558558 <_ZNK13ScriptManager17computeScriptHashEP6Script>
  5585bc:	e1500007 	cmp	r0, r7
  5585c0:	1afffff5 	bne	55859c <_ZNK13ScriptManager17getScriptFromHashEi+0x20>
  5585c4:	e5953458 	ldr	r3, [r5, #1112]
  5585c8:	e7930008 	ldr	r0, [r3, r8]
  5585cc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5585d0:	e3a00000 	mov	r0, #0	; 0x0
  5585d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
