/* _ZNK6Script15getMinimumLevelEv
 * Script::getMinimumLevel() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29477
 * Address: 0x00483758  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 29477
 * Status: analysis listing
 */

00483758 <_ZNK6Script15getMinimumLevelEv>:
  483758:	e92d4070 	push	{r4, r5, r6, lr}
  48375c:	e5902004 	ldr	r2, [r0, #4]
  483760:	e1a05000 	mov	r5, r0
  483764:	e3520000 	cmp	r2, #0	; 0x0
  483768:	da000013 	ble	4837bc <_ZNK6Script15getMinimumLevelEv+0x64>
  48376c:	e3a04000 	mov	r4, #0	; 0x0
  483770:	ea000003 	b	483784 <_ZNK6Script15getMinimumLevelEv+0x2c>
  483774:	e5952004 	ldr	r2, [r5, #4]
  483778:	e2844001 	add	r4, r4, #1	; 0x1
  48377c:	e1540002 	cmp	r4, r2
  483780:	aa00000d 	bge	4837bc <_ZNK6Script15getMinimumLevelEv+0x64>
  483784:	e5953014 	ldr	r3, [r5, #20]
  483788:	e1a06104 	lsl	r6, r4, #2
  48378c:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  483790:	e2530000 	subs	r0, r3, #0	; 0x0
  483794:	0afffff7 	beq	483778 <_ZNK6Script15getMinimumLevelEv+0x20>
  483798:	e5933000 	ldr	r3, [r3]
  48379c:	e1a0e00f 	mov	lr, pc
  4837a0:	e593f020 	ldr	pc, [r3, #32]
  4837a4:	e35000d4 	cmp	r0, #212	; 0xd4
  4837a8:	1afffff1 	bne	483774 <_ZNK6Script15getMinimumLevelEv+0x1c>
  4837ac:	e5953014 	ldr	r3, [r5, #20]
  4837b0:	e7930006 	ldr	r0, [r3, r6]
  4837b4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4837b8:	ea06371e 	b	611438 <_ZNK14ScriptCommands14StoryWaitLevel8getLevelEv>
  4837bc:	e3e00000 	mvn	r0, #0	; 0x0
  4837c0:	e8bd8070 	pop	{r4, r5, r6, pc}
