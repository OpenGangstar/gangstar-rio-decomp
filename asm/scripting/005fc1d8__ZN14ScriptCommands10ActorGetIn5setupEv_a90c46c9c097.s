/* _ZN14ScriptCommands10ActorGetIn5setupEv
 * ScriptCommands::ActorGetIn::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8959
 * Address: 0x005fc1d8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8959
 * Status: analysis listing
 */

005fc1d8 <_ZN14ScriptCommands10ActorGetIn5setupEv>:
  5fc1d8:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  5fc1dc:	e2801018 	add	r1, r0, #24	; 0x18
  5fc1e0:	e1a05000 	mov	r5, r0
  5fc1e4:	e5900004 	ldr	r0, [r0, #4]
  5fc1e8:	ebfa1a23 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc1ec:	e2851020 	add	r1, r5, #32	; 0x20
  5fc1f0:	e1a04000 	mov	r4, r0
  5fc1f4:	e5950004 	ldr	r0, [r5, #4]
  5fc1f8:	ebfa1a1f 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fc1fc:	e5943884 	ldr	r3, [r4, #2180]
  5fc200:	e3530000 	cmp	r3, #0	; 0x0
  5fc204:	e1a06000 	mov	r6, r0
  5fc208:	0a000007 	beq	5fc22c <_ZN14ScriptCommands10ActorGetIn5setupEv+0x54>
  5fc20c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fc210:	e3a00c01 	mov	r0, #256	; 0x100
  5fc214:	e3a01000 	mov	r1, #0	; 0x0
  5fc218:	e18480d3 	ldrd	r8, [r4, r3]
  5fc21c:	e0082000 	and	r2, r8, r0
  5fc220:	e0093001 	and	r3, r9, r1
  5fc224:	e3520c01 	cmp	r2, #256	; 0x100
  5fc228:	0a00001d 	beq	5fc2a4 <_ZN14ScriptCommands10ActorGetIn5setupEv+0xcc>
  5fc22c:	e5943704 	ldr	r3, [r4, #1796]
  5fc230:	e3a01001 	mov	r1, #1	; 0x1
  5fc234:	e1a02006 	mov	r2, r6
  5fc238:	e594c000 	ldr	ip, [r4]
  5fc23c:	e2733001 	rsbs	r3, r3, #1	; 0x1
  5fc240:	33a03000 	movcc	r3, #0	; 0x0
  5fc244:	e1a00004 	mov	r0, r4
  5fc248:	e1a0e00f 	mov	lr, pc
  5fc24c:	e59cf1e4 	ldr	pc, [ip, #484]
  5fc250:	e1a00004 	mov	r0, r4
  5fc254:	ebfdbaaa 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5fc258:	e3500000 	cmp	r0, #0	; 0x0
  5fc25c:	05846840 	streq	r6, [r4, #2112]
  5fc260:	e1a00004 	mov	r0, r4
  5fc264:	ebfdbaa6 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5fc268:	e3500000 	cmp	r0, #0	; 0x0
  5fc26c:	1a000003 	bne	5fc280 <_ZN14ScriptCommands10ActorGetIn5setupEv+0xa8>
  5fc270:	e5953010 	ldr	r3, [r5, #16]
  5fc274:	e2733001 	rsbs	r3, r3, #1	; 0x1
  5fc278:	33a03000 	movcc	r3, #0	; 0x0
  5fc27c:	e5c4361c 	strb	r3, [r4, #1564]
  5fc280:	e1a02006 	mov	r2, r6
  5fc284:	e1a00004 	mov	r0, r4
  5fc288:	e5951010 	ldr	r1, [r5, #16]
  5fc28c:	ebfe5cad 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  5fc290:	e5d53014 	ldrb	r3, [r5, #20]
  5fc294:	e5c43621 	strb	r3, [r4, #1569]
  5fc298:	e5d5301c 	ldrb	r3, [r5, #28]
  5fc29c:	e5c43622 	strb	r3, [r4, #1570]
  5fc2a0:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  5fc2a4:	e3530000 	cmp	r3, #0	; 0x0
  5fc2a8:	1affffdf 	bne	5fc22c <_ZN14ScriptCommands10ActorGetIn5setupEv+0x54>
  5fc2ac:	eaffffeb 	b	5fc260 <_ZN14ScriptCommands10ActorGetIn5setupEv+0x88>
