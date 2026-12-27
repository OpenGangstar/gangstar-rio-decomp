/* _ZNK6Script12getMissionIDEv
 * Script::getMissionID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22914
 * Address: 0x00483698  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 22914
 * Status: analysis listing
 */

00483698 <_ZNK6Script12getMissionIDEv>:
  483698:	e92d4070 	push	{r4, r5, r6, lr}
  48369c:	e5902004 	ldr	r2, [r0, #4]
  4836a0:	e1a05000 	mov	r5, r0
  4836a4:	e3520000 	cmp	r2, #0	; 0x0
  4836a8:	da000028 	ble	483750 <_ZNK6Script12getMissionIDEv+0xb8>
  4836ac:	e3a04000 	mov	r4, #0	; 0x0
  4836b0:	e5953014 	ldr	r3, [r5, #20]
  4836b4:	e1a06104 	lsl	r6, r4, #2
  4836b8:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  4836bc:	e2530000 	subs	r0, r3, #0	; 0x0
  4836c0:	0a000005 	beq	4836dc <_ZNK6Script12getMissionIDEv+0x44>
  4836c4:	e5933000 	ldr	r3, [r3]
  4836c8:	e1a0e00f 	mov	lr, pc
  4836cc:	e593f020 	ldr	pc, [r3, #32]
  4836d0:	e350007c 	cmp	r0, #124	; 0x7c
  4836d4:	0a000019 	beq	483740 <_ZNK6Script12getMissionIDEv+0xa8>
  4836d8:	e5952004 	ldr	r2, [r5, #4]
  4836dc:	e2844001 	add	r4, r4, #1	; 0x1
  4836e0:	e1520004 	cmp	r2, r4
  4836e4:	cafffff1 	bgt	4836b0 <_ZNK6Script12getMissionIDEv+0x18>
  4836e8:	e3520000 	cmp	r2, #0	; 0x0
  4836ec:	da000017 	ble	483750 <_ZNK6Script12getMissionIDEv+0xb8>
  4836f0:	e3a04000 	mov	r4, #0	; 0x0
  4836f4:	ea000003 	b	483708 <_ZNK6Script12getMissionIDEv+0x70>
  4836f8:	e5952004 	ldr	r2, [r5, #4]
  4836fc:	e2844001 	add	r4, r4, #1	; 0x1
  483700:	e1540002 	cmp	r4, r2
  483704:	aa000011 	bge	483750 <_ZNK6Script12getMissionIDEv+0xb8>
  483708:	e5953014 	ldr	r3, [r5, #20]
  48370c:	e1a06104 	lsl	r6, r4, #2
  483710:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  483714:	e2530000 	subs	r0, r3, #0	; 0x0
  483718:	0afffff7 	beq	4836fc <_ZNK6Script12getMissionIDEv+0x64>
  48371c:	e5933000 	ldr	r3, [r3]
  483720:	e1a0e00f 	mov	lr, pc
  483724:	e593f020 	ldr	pc, [r3, #32]
  483728:	e3500081 	cmp	r0, #129	; 0x81
  48372c:	1afffff1 	bne	4836f8 <_ZNK6Script12getMissionIDEv+0x60>
  483730:	e5953014 	ldr	r3, [r5, #20]
  483734:	e7930006 	ldr	r0, [r3, r6]
  483738:	e8bd4070 	pop	{r4, r5, r6, lr}
  48373c:	ea060fdb 	b	6076b0 <_ZN14ScriptCommands14MissionStoreID12getMissionIDEv>
  483740:	e5953014 	ldr	r3, [r5, #20]
  483744:	e7930006 	ldr	r0, [r3, r6]
  483748:	e8bd4070 	pop	{r4, r5, r6, lr}
  48374c:	ea060e83 	b	607160 <_ZN14ScriptCommands12MissionStart12getMissionIDEv>
  483750:	e3e00000 	mvn	r0, #0	; 0x0
  483754:	e8bd8070 	pop	{r4, r5, r6, pc}
