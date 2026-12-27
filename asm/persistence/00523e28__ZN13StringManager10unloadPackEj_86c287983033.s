/* _ZN13StringManager10unloadPackEj
 * StringManager::unloadPack(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14204
 * Address: 0x00523e28  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14204
 * Status: analysis listing
 */

00523e28 <_ZN13StringManager10unloadPackEj>:
  523e28:	e92d4070 	push	{r4, r5, r6, lr}
  523e2c:	e1a05000 	mov	r5, r0
  523e30:	e1a06001 	mov	r6, r1
  523e34:	ebfff9a4 	bl	5224cc <_ZNK13StringManager12isPackLoadedEj>
  523e38:	e3500000 	cmp	r0, #0	; 0x0
  523e3c:	08bd8070 	popeq	{r4, r5, r6, pc}
  523e40:	e5952014 	ldr	r2, [r5, #20]
  523e44:	e5953010 	ldr	r3, [r5, #16]
  523e48:	e0633002 	rsb	r3, r3, r2
  523e4c:	e1a03143 	asr	r3, r3, #2
  523e50:	e0832083 	add	r2, r3, r3, lsl #1
  523e54:	e0822202 	add	r2, r2, r2, lsl #4
  523e58:	e0822402 	add	r2, r2, r2, lsl #8
  523e5c:	e0822802 	add	r2, r2, r2, lsl #16
  523e60:	e0833102 	add	r3, r3, r2, lsl #2
  523e64:	e3530000 	cmp	r3, #0	; 0x0
  523e68:	08bd8070 	popeq	{r4, r5, r6, pc}
  523e6c:	e3a04000 	mov	r4, #0	; 0x0
  523e70:	e1a02004 	mov	r2, r4
  523e74:	e1a00005 	mov	r0, r5
  523e78:	e1a01006 	mov	r1, r6
  523e7c:	e2844001 	add	r4, r4, #1	; 0x1
  523e80:	eb00000b 	bl	523eb4 <_ZN13StringManager15unloadPackSheetEjj>
  523e84:	e5952014 	ldr	r2, [r5, #20]
  523e88:	e5953010 	ldr	r3, [r5, #16]
  523e8c:	e0633002 	rsb	r3, r3, r2
  523e90:	e1a03143 	asr	r3, r3, #2
  523e94:	e0832083 	add	r2, r3, r3, lsl #1
  523e98:	e0822202 	add	r2, r2, r2, lsl #4
  523e9c:	e0822402 	add	r2, r2, r2, lsl #8
  523ea0:	e0822802 	add	r2, r2, r2, lsl #16
  523ea4:	e0833102 	add	r3, r3, r2, lsl #2
  523ea8:	e1540003 	cmp	r4, r3
  523eac:	3affffef 	bcc	523e70 <_ZN13StringManager10unloadPackEj+0x48>
  523eb0:	e8bd8070 	pop	{r4, r5, r6, pc}
