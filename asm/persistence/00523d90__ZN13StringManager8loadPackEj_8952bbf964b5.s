/* _ZN13StringManager8loadPackEj
 * StringManager::loadPack(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24025
 * Address: 0x00523d90  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24025
 * Status: analysis listing
 */

00523d90 <_ZN13StringManager8loadPackEj>:
  523d90:	e92d4070 	push	{r4, r5, r6, lr}
  523d94:	e1a05000 	mov	r5, r0
  523d98:	e1a06001 	mov	r6, r1
  523d9c:	ebfff9ca 	bl	5224cc <_ZNK13StringManager12isPackLoadedEj>
  523da0:	e2504000 	subs	r4, r0, #0	; 0x0
  523da4:	1a00001d 	bne	523e20 <_ZN13StringManager8loadPackEj+0x90>
  523da8:	e5952014 	ldr	r2, [r5, #20]
  523dac:	e5953010 	ldr	r3, [r5, #16]
  523db0:	e0633002 	rsb	r3, r3, r2
  523db4:	e1a03143 	asr	r3, r3, #2
  523db8:	e0832083 	add	r2, r3, r3, lsl #1
  523dbc:	e0822202 	add	r2, r2, r2, lsl #4
  523dc0:	e0822402 	add	r2, r2, r2, lsl #8
  523dc4:	e0822802 	add	r2, r2, r2, lsl #16
  523dc8:	e0833102 	add	r3, r3, r2, lsl #2
  523dcc:	e3530000 	cmp	r3, #0	; 0x0
  523dd0:	0a00000f 	beq	523e14 <_ZN13StringManager8loadPackEj+0x84>
  523dd4:	e1a02004 	mov	r2, r4
  523dd8:	e1a00005 	mov	r0, r5
  523ddc:	e1a01006 	mov	r1, r6
  523de0:	e2844001 	add	r4, r4, #1	; 0x1
  523de4:	ebfffe6a 	bl	523794 <_ZN13StringManager13loadPackSheetEjj>
  523de8:	e5952014 	ldr	r2, [r5, #20]
  523dec:	e5953010 	ldr	r3, [r5, #16]
  523df0:	e0633002 	rsb	r3, r3, r2
  523df4:	e1a03143 	asr	r3, r3, #2
  523df8:	e0832083 	add	r2, r3, r3, lsl #1
  523dfc:	e0822202 	add	r2, r2, r2, lsl #4
  523e00:	e0822402 	add	r2, r2, r2, lsl #8
  523e04:	e0822802 	add	r2, r2, r2, lsl #16
  523e08:	e0833102 	add	r3, r3, r2, lsl #2
  523e0c:	e1540003 	cmp	r4, r3
  523e10:	3affffef 	bcc	523dd4 <_ZN13StringManager8loadPackEj+0x44>
  523e14:	e1a00005 	mov	r0, r5
  523e18:	e1a01006 	mov	r1, r6
  523e1c:	eb000071 	bl	523fe8 <_ZN13StringManager10switchPackEj>
  523e20:	e3a00000 	mov	r0, #0	; 0x0
  523e24:	e8bd8070 	pop	{r4, r5, r6, pc}
