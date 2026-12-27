/* _ZN14ScriptCommands10ActorGetIn4skipEv
 * ScriptCommands::ActorGetIn::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26743
 * Address: 0x005fc2b0  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26743
 * Status: analysis listing
 */

005fc2b0 <_ZN14ScriptCommands10ActorGetIn4skipEv>:
  5fc2b0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fc2b4:	e2801018 	add	r1, r0, #24	; 0x18
  5fc2b8:	e1a05000 	mov	r5, r0
  5fc2bc:	e5900004 	ldr	r0, [r0, #4]
  5fc2c0:	ebfa19ed 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc2c4:	e2851020 	add	r1, r5, #32	; 0x20
  5fc2c8:	e1a04000 	mov	r4, r0
  5fc2cc:	e5950004 	ldr	r0, [r5, #4]
  5fc2d0:	ebfa19e9 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc2d4:	e5943884 	ldr	r3, [r4, #2180]
  5fc2d8:	e3530000 	cmp	r3, #0	; 0x0
  5fc2dc:	e1a01000 	mov	r1, r0
  5fc2e0:	0a000007 	beq	5fc304 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x54>
  5fc2e4:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fc2e8:	e3a06c01 	mov	r6, #256	; 0x100
  5fc2ec:	e3a07000 	mov	r7, #0	; 0x0
  5fc2f0:	e18480d3 	ldrd	r8, [r4, r3]
  5fc2f4:	e0082006 	and	r2, r8, r6
  5fc2f8:	e0093007 	and	r3, r9, r7
  5fc2fc:	e3520c01 	cmp	r2, #256	; 0x100
  5fc300:	0a000013 	beq	5fc354 <_ZN14ScriptCommands10ActorGetIn4skipEv+0xa4>
  5fc304:	e5942704 	ldr	r2, [r4, #1796]
  5fc308:	e3520000 	cmp	r2, #0	; 0x0
  5fc30c:	ba000002 	blt	5fc31c <_ZN14ScriptCommands10ActorGetIn4skipEv+0x6c>
  5fc310:	e59137d4 	ldr	r3, [r1, #2004]
  5fc314:	e1520003 	cmp	r2, r3
  5fc318:	ba000008 	blt	5fc340 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x90>
  5fc31c:	e3e03000 	mvn	r3, #0	; 0x0
  5fc320:	e5843708 	str	r3, [r4, #1800]
  5fc324:	e2722001 	rsbs	r2, r2, #1	; 0x1
  5fc328:	33a02000 	movcc	r2, #0	; 0x0
  5fc32c:	e1a00004 	mov	r0, r4
  5fc330:	e5943000 	ldr	r3, [r4]
  5fc334:	e1a0e00f 	mov	lr, pc
  5fc338:	e593f1dc 	ldr	pc, [r3, #476]
  5fc33c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc340:	e59137e8 	ldr	r3, [r1, #2024]
  5fc344:	e3a0002c 	mov	r0, #44	; 0x2c
  5fc348:	e0233290 	mla	r3, r0, r2, r3
  5fc34c:	e5933014 	ldr	r3, [r3, #20]
  5fc350:	eafffff2 	b	5fc320 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x70>
  5fc354:	e3530000 	cmp	r3, #0	; 0x0
  5fc358:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fc35c:	eaffffe8 	b	5fc304 <_ZN14ScriptCommands10ActorGetIn4skipEv+0x54>
