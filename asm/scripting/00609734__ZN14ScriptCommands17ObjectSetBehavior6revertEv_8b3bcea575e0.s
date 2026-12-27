/* _ZN14ScriptCommands17ObjectSetBehavior6revertEv
 * ScriptCommands::ObjectSetBehavior::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3464
 * Address: 0x00609734  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3464
 * Status: analysis listing
 */

00609734 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv>:
  609734:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  609738:	e2801014 	add	r1, r0, #20	; 0x14
  60973c:	e1a04000 	mov	r4, r0
  609740:	e5900004 	ldr	r0, [r0, #4]
  609744:	ebf9e4cc 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  609748:	e3a06002 	mov	r6, #2	; 0x2
  60974c:	e3a07000 	mov	r7, #0	; 0x0
  609750:	e590c04c 	ldr	ip, [r0, #76]
  609754:	e1cc81d8 	ldrd	r8, [ip, #24]
  609758:	e0082006 	and	r2, r8, r6
  60975c:	e0093007 	and	r3, r9, r7
  609760:	e1925003 	orrs	r5, r2, r3
  609764:	1a000012 	bne	6097b4 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv+0x80>
  609768:	e5dc3020 	ldrb	r3, [ip, #32]
  60976c:	e3530000 	cmp	r3, #0	; 0x0
  609770:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  609774:	e59037d0 	ldr	r3, [r0, #2000]
  609778:	e3530000 	cmp	r3, #0	; 0x0
  60977c:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  609780:	e59037dc 	ldr	r3, [r0, #2012]
  609784:	e5933000 	ldr	r3, [r3]
  609788:	e3530000 	cmp	r3, #0	; 0x0
  60978c:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  609790:	e1a00003 	mov	r0, r3
  609794:	e5933000 	ldr	r3, [r3]
  609798:	e1a0e00f 	mov	lr, pc
  60979c:	e593f17c 	ldr	pc, [r3, #380]
  6097a0:	e3500000 	cmp	r0, #0	; 0x0
  6097a4:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  6097a8:	e5941018 	ldr	r1, [r4, #24]
  6097ac:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  6097b0:	eaf913b9 	b	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  6097b4:	e5903000 	ldr	r3, [r0]
  6097b8:	e1a0e00f 	mov	lr, pc
  6097bc:	e593f17c 	ldr	pc, [r3, #380]
  6097c0:	e3500000 	cmp	r0, #0	; 0x0
  6097c4:	1afffff7 	bne	6097a8 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv+0x74>
  6097c8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
