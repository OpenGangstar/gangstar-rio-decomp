/* _ZN11CHudManager4hideEv
 * CHudManager::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32933
 * Address: 0x00422dd8  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 32933
 * Status: analysis listing
 */

00422dd8 <_ZN11CHudManager4hideEv>:
  422dd8:	e92d4070 	push	{r4, r5, r6, lr}
  422ddc:	e5903100 	ldr	r3, [r0, #256]
  422de0:	e5902104 	ldr	r2, [r0, #260]
  422de4:	e1a05000 	mov	r5, r0
  422de8:	e0632002 	rsb	r2, r3, r2
  422dec:	e1b02122 	lsrs	r2, r2, #2
  422df0:	0a00000b 	beq	422e24 <_ZN11CHudManager4hideEv+0x4c>
  422df4:	e3a04000 	mov	r4, #0	; 0x0
  422df8:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  422dfc:	e2844001 	add	r4, r4, #1	; 0x1
  422e00:	e1a00003 	mov	r0, r3
  422e04:	e5933000 	ldr	r3, [r3]
  422e08:	e1a0e00f 	mov	lr, pc
  422e0c:	e593f028 	ldr	pc, [r3, #40]
  422e10:	e5953100 	ldr	r3, [r5, #256]
  422e14:	e5952104 	ldr	r2, [r5, #260]
  422e18:	e0632002 	rsb	r2, r3, r2
  422e1c:	e1540142 	cmp	r4, r2, asr #2
  422e20:	3afffff4 	bcc	422df8 <_ZN11CHudManager4hideEv+0x20>
  422e24:	e5953004 	ldr	r3, [r5, #4]
  422e28:	e1a00003 	mov	r0, r3
  422e2c:	e5933000 	ldr	r3, [r3]
  422e30:	e1a0e00f 	mov	lr, pc
  422e34:	e593f004 	ldr	pc, [r3, #4]
  422e38:	e3a03000 	mov	r3, #0	; 0x0
  422e3c:	e5c53115 	strb	r3, [r5, #277]
  422e40:	e8bd8070 	pop	{r4, r5, r6, pc}
