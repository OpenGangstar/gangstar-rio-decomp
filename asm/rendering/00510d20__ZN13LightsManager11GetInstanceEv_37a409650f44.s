/* _ZN13LightsManager11GetInstanceEv
 * LightsManager::GetInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14595
 * Address: 0x00510d20  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 14595
 * Status: analysis listing
 */

00510d20 <_ZN13LightsManager11GetInstanceEv>:
  510d20:	e59f3044 	ldr	r3, [pc, #68]	; 510d6c <_ZN13LightsManager11GetInstanceEv+0x4c>
  510d24:	e92d4070 	push	{r4, r5, r6, lr}
  510d28:	e79f4003 	ldr	r4, [pc, r3]
  510d2c:	e5945000 	ldr	r5, [r4]
  510d30:	e3550000 	cmp	r5, #0	; 0x0
  510d34:	0a000001 	beq	510d40 <_ZN13LightsManager11GetInstanceEv+0x20>
  510d38:	e1a00005 	mov	r0, r5
  510d3c:	e8bd8070 	pop	{r4, r5, r6, pc}
  510d40:	e59f1028 	ldr	r1, [pc, #40]	; 510d70 <_ZN13LightsManager11GetInstanceEv+0x50>
  510d44:	e30024b9 	movw	r2, #1209	; 0x4b9
  510d48:	e3a03001 	mov	r3, #1	; 0x1
  510d4c:	e3a00014 	mov	r0, #20	; 0x14
  510d50:	e08f1001 	add	r1, pc, r1
  510d54:	ebf9ed54 	bl	38c2ac <_Z11CustomAllocjPKcii>
  510d58:	e1a05000 	mov	r5, r0
  510d5c:	eb000011 	bl	510da8 <_ZN13LightsManagerC1Ev>
  510d60:	e5845000 	str	r5, [r4]
  510d64:	e1a00005 	mov	r0, r5
  510d68:	e8bd8070 	pop	{r4, r5, r6, pc}
  510d6c:	009754f0 	.word	0x009754f0
  510d70:	00833560 	.word	0x00833560
