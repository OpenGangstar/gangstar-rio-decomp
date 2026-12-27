/* _ZN12SoundManager11getInstanceEv
 * SoundManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9968
 * Address: 0x00390d30  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 9968
 * Status: analysis listing
 */

00390d30 <_ZN12SoundManager11getInstanceEv>:
  390d30:	e59f3050 	ldr	r3, [pc, #80]	; 390d88 <_ZN12SoundManager11getInstanceEv+0x58>
  390d34:	e92d4070 	push	{r4, r5, r6, lr}
  390d38:	e79f4003 	ldr	r4, [pc, r3]
  390d3c:	e5946000 	ldr	r6, [r4]
  390d40:	e3560000 	cmp	r6, #0	; 0x0
  390d44:	0a000001 	beq	390d50 <_ZN12SoundManager11getInstanceEv+0x20>
  390d48:	e1a00006 	mov	r0, r6
  390d4c:	e8bd8070 	pop	{r4, r5, r6, pc}
  390d50:	eb15fe60 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  390d54:	e59f1030 	ldr	r1, [pc, #48]	; 390d8c <_ZN12SoundManager11getInstanceEv+0x5c>
  390d58:	e30021df 	movw	r2, #479	; 0x1df
  390d5c:	e3a03001 	mov	r3, #1	; 0x1
  390d60:	e08f1001 	add	r1, pc, r1
  390d64:	e1a05000 	mov	r5, r0
  390d68:	e3a00f56 	mov	r0, #344	; 0x158
  390d6c:	ebffed4e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  390d70:	e1a01005 	mov	r1, r5
  390d74:	e1a06000 	mov	r6, r0
  390d78:	eb06be24 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  390d7c:	e5846000 	str	r6, [r4]
  390d80:	e1a00006 	mov	r0, r6
  390d84:	e8bd8070 	pop	{r4, r5, r6, pc}
  390d88:	00af6240 	.word	0x00af6240
  390d8c:	009991d8 	.word	0x009991d8
