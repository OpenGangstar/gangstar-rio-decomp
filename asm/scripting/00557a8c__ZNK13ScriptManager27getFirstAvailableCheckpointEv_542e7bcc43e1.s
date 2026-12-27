/* _ZNK13ScriptManager27getFirstAvailableCheckpointEv
 * ScriptManager::getFirstAvailableCheckpoint() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34563
 * Address: 0x00557a8c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34563
 * Status: analysis listing
 */

00557a8c <_ZNK13ScriptManager27getFirstAvailableCheckpointEv>:
  557a8c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  557a90:	e5902470 	ldr	r2, [r0, #1136]
  557a94:	e1a06000 	mov	r6, r0
  557a98:	e3520000 	cmp	r2, #0	; 0x0
  557a9c:	da00001c 	ble	557b14 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x88>
  557aa0:	e3a04000 	mov	r4, #0	; 0x0
  557aa4:	ea000009 	b	557ad0 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x44>
  557aa8:	e1a00007 	mov	r0, r7
  557aac:	e5973000 	ldr	r3, [r7]
  557ab0:	e1a0e00f 	mov	lr, pc
  557ab4:	e593f020 	ldr	pc, [r3, #32]
  557ab8:	e35000d1 	cmp	r0, #209	; 0xd1
  557abc:	0a000012 	beq	557b0c <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x80>
  557ac0:	e5962470 	ldr	r2, [r6, #1136]
  557ac4:	e2844001 	add	r4, r4, #1	; 0x1
  557ac8:	e1540002 	cmp	r4, r2
  557acc:	aa000010 	bge	557b14 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x88>
  557ad0:	e5963458 	ldr	r3, [r6, #1112]
  557ad4:	e3a01000 	mov	r1, #0	; 0x0
  557ad8:	e7935104 	ldr	r5, [r3, r4, lsl #2]
  557adc:	e1a00005 	mov	r0, r5
  557ae0:	e595301c 	ldr	r3, [r5, #28]
  557ae4:	e3530002 	cmp	r3, #2	; 0x2
  557ae8:	1afffff5 	bne	557ac4 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x38>
  557aec:	ebfcaeba 	bl	4835dc <_ZNK6Script11peekCommandEi>
  557af0:	e2507000 	subs	r7, r0, #0	; 0x0
  557af4:	0affffeb 	beq	557aa8 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x1c>
  557af8:	e5973000 	ldr	r3, [r7]
  557afc:	e1a0e00f 	mov	lr, pc
  557b00:	e593f020 	ldr	pc, [r3, #32]
  557b04:	e35000cf 	cmp	r0, #207	; 0xcf
  557b08:	1affffe6 	bne	557aa8 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x1c>
  557b0c:	e5950018 	ldr	r0, [r5, #24]
  557b10:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  557b14:	e3a00000 	mov	r0, #0	; 0x0
  557b18:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
