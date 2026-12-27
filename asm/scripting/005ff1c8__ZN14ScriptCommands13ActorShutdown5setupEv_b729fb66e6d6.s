/* _ZN14ScriptCommands13ActorShutdown5setupEv
 * ScriptCommands::ActorShutdown::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33322
 * Address: 0x005ff1c8  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33322
 * Status: analysis listing
 */

005ff1c8 <_ZN14ScriptCommands13ActorShutdown5setupEv>:
  5ff1c8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ff1cc:	e2801010 	add	r1, r0, #16	; 0x10
  5ff1d0:	e5900004 	ldr	r0, [r0, #4]
  5ff1d4:	e3a06c01 	mov	r6, #256	; 0x100
  5ff1d8:	ebfa0e27 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff1dc:	e30038b8 	movw	r3, #2232	; 0x8b8
  5ff1e0:	e3a07000 	mov	r7, #0	; 0x0
  5ff1e4:	e18040d3 	ldrd	r4, [r0, r3]
  5ff1e8:	e0042006 	and	r2, r4, r6
  5ff1ec:	e0053007 	and	r3, r5, r7
  5ff1f0:	e3520c01 	cmp	r2, #256	; 0x100
  5ff1f4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5ff1f8:	e3530000 	cmp	r3, #0	; 0x0
  5ff1fc:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5ff200:	e3a06502 	mov	r6, #8388608	; 0x800000
  5ff204:	e3a07000 	mov	r7, #0	; 0x0
  5ff208:	e0042006 	and	r2, r4, r6
  5ff20c:	e0053007 	and	r3, r5, r7
  5ff210:	e3520502 	cmp	r2, #8388608	; 0x800000
  5ff214:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5ff218:	e3530000 	cmp	r3, #0	; 0x0
  5ff21c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  5ff220:	e5903000 	ldr	r3, [r0]
  5ff224:	e1a0e00f 	mov	lr, pc
  5ff228:	e593f140 	ldr	pc, [r3, #320]
  5ff22c:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  5ff230:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5ff234:	ea00866f 	b	620bf8 <_ZN7Vehicle5brakeEf>
