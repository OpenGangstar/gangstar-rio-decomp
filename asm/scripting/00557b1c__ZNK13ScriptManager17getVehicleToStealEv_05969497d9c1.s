/* _ZNK13ScriptManager17getVehicleToStealEv
 * ScriptManager::getVehicleToSteal() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11453
 * Address: 0x00557b1c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 11453
 * Status: analysis listing
 */

00557b1c <_ZNK13ScriptManager17getVehicleToStealEv>:
  557b1c:	e92d4070 	push	{r4, r5, r6, lr}
  557b20:	e5902470 	ldr	r2, [r0, #1136]
  557b24:	e1a06000 	mov	r6, r0
  557b28:	e3520000 	cmp	r2, #0	; 0x0
  557b2c:	da000013 	ble	557b80 <_ZNK13ScriptManager17getVehicleToStealEv+0x64>
  557b30:	e3a04000 	mov	r4, #0	; 0x0
  557b34:	e5963458 	ldr	r3, [r6, #1112]
  557b38:	e3a01000 	mov	r1, #0	; 0x0
  557b3c:	e7935104 	ldr	r5, [r3, r4, lsl #2]
  557b40:	e1a00005 	mov	r0, r5
  557b44:	e595301c 	ldr	r3, [r5, #28]
  557b48:	e3530002 	cmp	r3, #2	; 0x2
  557b4c:	1a000008 	bne	557b74 <_ZNK13ScriptManager17getVehicleToStealEv+0x58>
  557b50:	ebfcaea1 	bl	4835dc <_ZNK6Script11peekCommandEi>
  557b54:	e2503000 	subs	r3, r0, #0	; 0x0
  557b58:	0a000004 	beq	557b70 <_ZNK13ScriptManager17getVehicleToStealEv+0x54>
  557b5c:	e5933000 	ldr	r3, [r3]
  557b60:	e1a0e00f 	mov	lr, pc
  557b64:	e593f020 	ldr	pc, [r3, #32]
  557b68:	e35000d9 	cmp	r0, #217	; 0xd9
  557b6c:	0a000005 	beq	557b88 <_ZNK13ScriptManager17getVehicleToStealEv+0x6c>
  557b70:	e5962470 	ldr	r2, [r6, #1136]
  557b74:	e2844001 	add	r4, r4, #1	; 0x1
  557b78:	e1540002 	cmp	r4, r2
  557b7c:	baffffec 	blt	557b34 <_ZNK13ScriptManager17getVehicleToStealEv+0x18>
  557b80:	e3a00000 	mov	r0, #0	; 0x0
  557b84:	e8bd8070 	pop	{r4, r5, r6, pc}
  557b88:	e5950018 	ldr	r0, [r5, #24]
  557b8c:	e8bd8070 	pop	{r4, r5, r6, pc}
