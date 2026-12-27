/* _Z17npcEngineCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE
 * npcEngineCallback(vox::EmitterHandle&, void*, vox::EmitterExternState)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19066
 * Address: 0x006204a8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:npcEngineCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19066
 * Status: analysis listing
 */

006204a8 <_Z17npcEngineCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE>:
  6204a8:	e3520001 	cmp	r2, #1	; 0x1
  6204ac:	0a000007 	beq	6204d0 <_Z17npcEngineCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE+0x28>
  6204b0:	e3520004 	cmp	r2, #4	; 0x4
  6204b4:	112fff1e 	bxne	lr
  6204b8:	e59f3028 	ldr	r3, [pc, #40]	; 6204e8 <_Z17npcEngineCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE+0x40>
  6204bc:	e08f3003 	add	r3, pc, r3
  6204c0:	e5932000 	ldr	r2, [r3]
  6204c4:	e2422001 	sub	r2, r2, #1	; 0x1
  6204c8:	e5832000 	str	r2, [r3]
  6204cc:	e12fff1e 	bx	lr
  6204d0:	e59f3014 	ldr	r3, [pc, #20]	; 6204ec <_Z17npcEngineCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE+0x44>
  6204d4:	e08f3003 	add	r3, pc, r3
  6204d8:	e5932000 	ldr	r2, [r3]
  6204dc:	e2822001 	add	r2, r2, #1	; 0x1
  6204e0:	e5832000 	str	r2, [r3]
  6204e4:	e12fff1e 	bx	lr
  6204e8:	00a10be0 	.word	0x00a10be0
  6204ec:	00a10bc8 	.word	0x00a10bc8
