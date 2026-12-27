/* _ZN11TrackingLog11GetInstanceEv
 * TrackingLog::GetInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14581
 * Address: 0x0055bce0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 14581
 * Status: analysis listing
 */

0055bce0 <_ZN11TrackingLog11GetInstanceEv>:
  55bce0:	e59f3044 	ldr	r3, [pc, #68]	; 55bd2c <_ZN11TrackingLog11GetInstanceEv+0x4c>
  55bce4:	e92d4070 	push	{r4, r5, r6, lr}
  55bce8:	e79f4003 	ldr	r4, [pc, r3]
  55bcec:	e5945000 	ldr	r5, [r4]
  55bcf0:	e3550000 	cmp	r5, #0	; 0x0
  55bcf4:	0a000001 	beq	55bd00 <_ZN11TrackingLog11GetInstanceEv+0x20>
  55bcf8:	e1a00005 	mov	r0, r5
  55bcfc:	e8bd8070 	pop	{r4, r5, r6, pc}
  55bd00:	e59f1028 	ldr	r1, [pc, #40]	; 55bd30 <_ZN11TrackingLog11GetInstanceEv+0x50>
  55bd04:	e3a020dd 	mov	r2, #221	; 0xdd
  55bd08:	e3a03001 	mov	r3, #1	; 0x1
  55bd0c:	e3a00018 	mov	r0, #24	; 0x18
  55bd10:	e08f1001 	add	r1, pc, r1
  55bd14:	ebf8c164 	bl	38c2ac <_Z11CustomAllocjPKcii>
  55bd18:	e1a05000 	mov	r5, r0
  55bd1c:	eb00002e 	bl	55bddc <_ZN11TrackingLogC1Ev>
  55bd20:	e5845000 	str	r5, [r4]
  55bd24:	e1a00005 	mov	r0, r5
  55bd28:	e8bd8070 	pop	{r4, r5, r6, pc}
  55bd2c:	0092c9b8 	.word	0x0092c9b8
  55bd30:	007f05f4 	.word	0x007f05f4
