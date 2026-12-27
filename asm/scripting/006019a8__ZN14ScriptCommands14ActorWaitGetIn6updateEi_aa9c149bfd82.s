/* _ZN14ScriptCommands14ActorWaitGetIn6updateEi
 * ScriptCommands::ActorWaitGetIn::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9909
 * Address: 0x006019a8  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9909
 * Status: analysis listing
 */

006019a8 <_ZN14ScriptCommands14ActorWaitGetIn6updateEi>:
  6019a8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  6019ac:	e5903004 	ldr	r3, [r0, #4]
  6019b0:	e1a04000 	mov	r4, r0
  6019b4:	e2801014 	add	r1, r0, #20	; 0x14
  6019b8:	e1a00003 	mov	r0, r3
  6019bc:	e5935018 	ldr	r5, [r3, #24]
  6019c0:	ebfa042d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6019c4:	e5d43018 	ldrb	r3, [r4, #24]
  6019c8:	e3530000 	cmp	r3, #0	; 0x0
  6019cc:	13a00000 	movne	r0, #0	; 0x0
  6019d0:	15c40018 	strbne	r0, [r4, #24]
  6019d4:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  6019d8:	e5950884 	ldr	r0, [r5, #2180]
  6019dc:	e3500000 	cmp	r0, #0	; 0x0
  6019e0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  6019e4:	e1a00003 	mov	r0, r3
  6019e8:	e30038b8 	movw	r3, #2232	; 0x8b8
  6019ec:	e3a04c01 	mov	r4, #256	; 0x100
  6019f0:	e18560d3 	ldrd	r6, [r5, r3]
  6019f4:	e3a05000 	mov	r5, #0	; 0x0
  6019f8:	e0062004 	and	r2, r6, r4
  6019fc:	e0073005 	and	r3, r7, r5
  601a00:	e3520c01 	cmp	r2, #256	; 0x100
  601a04:	0a000001 	beq	601a10 <_ZN14ScriptCommands14ActorWaitGetIn6updateEi+0x68>
  601a08:	e6ef0070 	uxtb	r0, r0
  601a0c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  601a10:	e3530000 	cmp	r3, #0	; 0x0
  601a14:	03a00001 	moveq	r0, #1	; 0x1
  601a18:	e6ef0070 	uxtb	r0, r0
  601a1c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
