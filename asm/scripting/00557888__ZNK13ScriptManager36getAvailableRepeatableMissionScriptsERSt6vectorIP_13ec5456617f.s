/* _ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb
 * ScriptManager::getAvailableRepeatableMissionScripts(std::vector<Script*, GameAllocator<Script*> >&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13458
 * Address: 0x00557888  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 13458
 * Status: analysis listing
 */

00557888 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>:
  557888:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55788c:	e1a05000 	mov	r5, r0
  557890:	e1a0a001 	mov	sl, r1
  557894:	ebfc2580 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  557898:	e5953470 	ldr	r3, [r5, #1136]
  55789c:	e3530000 	cmp	r3, #0	; 0x0
  5578a0:	e5907004 	ldr	r7, [r0, #4]
  5578a4:	da00001c 	ble	55791c <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x94>
  5578a8:	e3a04000 	mov	r4, #0	; 0x0
  5578ac:	e300b105 	movw	fp, #261	; 0x105
  5578b0:	ea000002 	b	5578c0 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x38>
  5578b4:	e2844001 	add	r4, r4, #1	; 0x1
  5578b8:	e1540003 	cmp	r4, r3
  5578bc:	aa000016 	bge	55791c <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x94>
  5578c0:	e5952458 	ldr	r2, [r5, #1112]
  5578c4:	e1a06104 	lsl	r6, r4, #2
  5578c8:	e7920104 	ldr	r0, [r2, r4, lsl #2]
  5578cc:	e590201c 	ldr	r2, [r0, #28]
  5578d0:	e3520002 	cmp	r2, #2	; 0x2
  5578d4:	1afffff6 	bne	5578b4 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x2c>
  5578d8:	e3a01000 	mov	r1, #0	; 0x0
  5578dc:	ebfcaf3e 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5578e0:	e5953458 	ldr	r3, [r5, #1112]
  5578e4:	e1a09000 	mov	r9, r0
  5578e8:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  5578ec:	ebfcaf69 	bl	483698 <_ZNK6Script12getMissionIDEv>
  5578f0:	e1a08000 	mov	r8, r0
  5578f4:	e1a00007 	mov	r0, r7
  5578f8:	e1a01008 	mov	r1, r8
  5578fc:	eb01d5c5 	bl	5cd018 <_ZNK7Mission17getMissionChapterEi>
  557900:	e5973014 	ldr	r3, [r7, #20]
  557904:	e3500007 	cmp	r0, #7	; 0x7
  557908:	0a000008 	beq	557930 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0xa8>
  55790c:	e5953470 	ldr	r3, [r5, #1136]
  557910:	e2844001 	add	r4, r4, #1	; 0x1
  557914:	e1540003 	cmp	r4, r3
  557918:	baffffe8 	blt	5578c0 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x38>
  55791c:	e59a3000 	ldr	r3, [sl]
  557920:	e59a0004 	ldr	r0, [sl, #4]
  557924:	e0630000 	rsb	r0, r3, r0
  557928:	e1a00140 	asr	r0, r0, #2
  55792c:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  557930:	e1580003 	cmp	r8, r3
  557934:	e1a00009 	mov	r0, r9
  557938:	0a000012 	beq	557988 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x100>
  55793c:	e3590000 	cmp	r9, #0	; 0x0
  557940:	0afffff1 	beq	55790c <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x84>
  557944:	e5993000 	ldr	r3, [r9]
  557948:	e1a0e00f 	mov	lr, pc
  55794c:	e593f020 	ldr	pc, [r3, #32]
  557950:	e35000cf 	cmp	r0, #207	; 0xcf
  557954:	e1a00009 	mov	r0, r9
  557958:	0a00000a 	beq	557988 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x100>
  55795c:	e5993000 	ldr	r3, [r9]
  557960:	e1a0e00f 	mov	lr, pc
  557964:	e593f020 	ldr	pc, [r3, #32]
  557968:	e150000b 	cmp	r0, fp
  55796c:	e1a00009 	mov	r0, r9
  557970:	0a000004 	beq	557988 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x100>
  557974:	e5993000 	ldr	r3, [r9]
  557978:	e1a0e00f 	mov	lr, pc
  55797c:	e593f020 	ldr	pc, [r3, #32]
  557980:	e35000be 	cmp	r0, #190	; 0xbe
  557984:	1affffe0 	bne	55790c <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x84>
  557988:	e5951458 	ldr	r1, [r5, #1112]
  55798c:	e1a0000a 	mov	r0, sl
  557990:	e0811006 	add	r1, r1, r6
  557994:	eb000e7a 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  557998:	e5953470 	ldr	r3, [r5, #1136]
  55799c:	eaffffdb 	b	557910 <_ZNK13ScriptManager36getAvailableRepeatableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb+0x88>
