/* _ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE
 * ScriptManager::getMissionScripts(std::vector<Script*, GameAllocator<Script*> >&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13355
 * Address: 0x005579a0  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 13355
 * Status: analysis listing
 */

005579a0 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE>:
  5579a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5579a4:	e1a05000 	mov	r5, r0
  5579a8:	e1a08001 	mov	r8, r1
  5579ac:	ebfc253a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5579b0:	e5953470 	ldr	r3, [r5, #1136]
  5579b4:	e3530000 	cmp	r3, #0	; 0x0
  5579b8:	e5907004 	ldr	r7, [r0, #4]
  5579bc:	da000027 	ble	557a60 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0xc0>
  5579c0:	e3a04000 	mov	r4, #0	; 0x0
  5579c4:	ea000007 	b	5579e8 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0x48>
  5579c8:	e37a0001 	cmn	sl, #1	; 0x1
  5579cc:	0a000002 	beq	5579dc <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0x3c>
  5579d0:	e5973014 	ldr	r3, [r7, #20]
  5579d4:	e15a0003 	cmp	sl, r3
  5579d8:	0a000019 	beq	557a44 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0xa4>
  5579dc:	e5953470 	ldr	r3, [r5, #1136]
  5579e0:	e1530004 	cmp	r3, r4
  5579e4:	da00001d 	ble	557a60 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0xc0>
  5579e8:	e5953458 	ldr	r3, [r5, #1112]
  5579ec:	e3a01000 	mov	r1, #0	; 0x0
  5579f0:	e1a06104 	lsl	r6, r4, #2
  5579f4:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  5579f8:	ebfcaef7 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5579fc:	e5953458 	ldr	r3, [r5, #1112]
  557a00:	e1a09000 	mov	r9, r0
  557a04:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  557a08:	ebfcaf22 	bl	483698 <_ZNK6Script12getMissionIDEv>
  557a0c:	e2844001 	add	r4, r4, #1	; 0x1
  557a10:	e2903001 	adds	r3, r0, #1	; 0x1
  557a14:	13a03001 	movne	r3, #1	; 0x1
  557a18:	e1a0a000 	mov	sl, r0
  557a1c:	e3590000 	cmp	r9, #0	; 0x0
  557a20:	11500003 	cmpne	r0, r3
  557a24:	0affffe7 	beq	5579c8 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0x28>
  557a28:	e5993000 	ldr	r3, [r9]
  557a2c:	e1a00009 	mov	r0, r9
  557a30:	e1a0e00f 	mov	lr, pc
  557a34:	e593f020 	ldr	pc, [r3, #32]
  557a38:	e35000cf 	cmp	r0, #207	; 0xcf
  557a3c:	e1a00009 	mov	r0, r9
  557a40:	1a00000b 	bne	557a74 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0xd4>
  557a44:	e5951458 	ldr	r1, [r5, #1112]
  557a48:	e1a00008 	mov	r0, r8
  557a4c:	e0811006 	add	r1, r1, r6
  557a50:	eb000e4b 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  557a54:	e5953470 	ldr	r3, [r5, #1136]
  557a58:	e1530004 	cmp	r3, r4
  557a5c:	caffffe1 	bgt	5579e8 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0x48>
  557a60:	e5983000 	ldr	r3, [r8]
  557a64:	e5980004 	ldr	r0, [r8, #4]
  557a68:	e0630000 	rsb	r0, r3, r0
  557a6c:	e1a00140 	asr	r0, r0, #2
  557a70:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  557a74:	e5993000 	ldr	r3, [r9]
  557a78:	e1a0e00f 	mov	lr, pc
  557a7c:	e593f020 	ldr	pc, [r3, #32]
  557a80:	e35000be 	cmp	r0, #190	; 0xbe
  557a84:	1affffcf 	bne	5579c8 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0x28>
  557a88:	eaffffed 	b	557a44 <_ZNK13ScriptManager17getMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EE+0xa4>
