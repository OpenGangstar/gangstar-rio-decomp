/* _ZNK13ScriptManager14getDialogSoundEi
 * ScriptManager::getDialogSound(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34082
 * Address: 0x00554f28  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 34082
 * Status: analysis listing
 */

00554f28 <_ZNK13ScriptManager14getDialogSoundEi>:
  554f28:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  554f2c:	e5904494 	ldr	r4, [r0, #1172]
  554f30:	e3540000 	cmp	r4, #0	; 0x0
  554f34:	da00000c 	ble	554f6c <_ZNK13ScriptManager14getDialogSoundEi+0x44>
  554f38:	e5902498 	ldr	r2, [r0, #1176]
  554f3c:	e5923000 	ldr	r3, [r2]
  554f40:	e1530001 	cmp	r3, r1
  554f44:	03a03000 	moveq	r3, #0	; 0x0
  554f48:	0a00000b 	beq	554f7c <_ZNK13ScriptManager14getDialogSoundEi+0x54>
  554f4c:	e3a03000 	mov	r3, #0	; 0x0
  554f50:	ea000002 	b	554f60 <_ZNK13ScriptManager14getDialogSoundEi+0x38>
  554f54:	e5b2c004 	ldr	ip, [r2, #4]!
  554f58:	e15c0001 	cmp	ip, r1
  554f5c:	0a000005 	beq	554f78 <_ZNK13ScriptManager14getDialogSoundEi+0x50>
  554f60:	e2833001 	add	r3, r3, #1	; 0x1
  554f64:	e1530004 	cmp	r3, r4
  554f68:	1afffff9 	bne	554f54 <_ZNK13ScriptManager14getDialogSoundEi+0x2c>
  554f6c:	e3e00000 	mvn	r0, #0	; 0x0
  554f70:	e8bd0010 	pop	{r4}
  554f74:	e12fff1e 	bx	lr
  554f78:	e1a03103 	lsl	r3, r3, #2
  554f7c:	e5902490 	ldr	r2, [r0, #1168]
  554f80:	e7920003 	ldr	r0, [r2, r3]
  554f84:	eafffff9 	b	554f70 <_ZNK13ScriptManager14getDialogSoundEi+0x48>
