/* _ZN14ScriptCommands24ActorInteractWithVehicle5setupEv
 * ScriptCommands::ActorInteractWithVehicle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12933
 * Address: 0x005ff840  Size: 0x298
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12933
 * Status: analysis listing
 */

005ff840 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv>:
  5ff840:	e92d4070 	push	{r4, r5, r6, lr}
  5ff844:	e2801014 	add	r1, r0, #20	; 0x14
  5ff848:	e1a04000 	mov	r4, r0
  5ff84c:	e5900004 	ldr	r0, [r0, #4]
  5ff850:	ebfa0c89 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff854:	e2841018 	add	r1, r4, #24	; 0x18
  5ff858:	e1a05000 	mov	r5, r0
  5ff85c:	e5940004 	ldr	r0, [r4, #4]
  5ff860:	ebfa0c85 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff864:	e5943010 	ldr	r3, [r4, #16]
  5ff868:	e243300c 	sub	r3, r3, #12	; 0xc
  5ff86c:	e1a06000 	mov	r6, r0
  5ff870:	e353000f 	cmp	r3, #15	; 0xf
  5ff874:	908ff103 	addls	pc, pc, r3, lsl #2
  5ff878:	ea000014 	b	5ff8d0 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x90>
  5ff87c:	ea000014 	b	5ff8d4 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x94>
  5ff880:	ea000019 	b	5ff8ec <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0xac>
  5ff884:	ea00001e 	b	5ff904 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0xc4>
  5ff888:	ea000024 	b	5ff920 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0xe0>
  5ff88c:	ea00002f 	b	5ff950 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x110>
  5ff890:	ea000035 	b	5ff96c <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x12c>
  5ff894:	ea00003f 	b	5ff998 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x158>
  5ff898:	ea000048 	b	5ff9c0 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x180>
  5ff89c:	ea000052 	b	5ff9ec <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x1ac>
  5ff8a0:	ea00005b 	b	5ffa14 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x1d4>
  5ff8a4:	ea000065 	b	5ffa40 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x200>
  5ff8a8:	ea00006e 	b	5ffa68 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x228>
  5ff8ac:	ea000074 	b	5ffa84 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x244>
  5ff8b0:	ea00007a 	b	5ffaa0 <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x260>
  5ff8b4:	ea000080 	b	5ffabc <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x27c>
  5ff8b8:	eaffffff 	b	5ff8bc <_ZN14ScriptCommands24ActorInteractWithVehicle5setupEv+0x7c>
  5ff8bc:	e1a00005 	mov	r0, r5
  5ff8c0:	e5953000 	ldr	r3, [r5]
  5ff8c4:	e3a01000 	mov	r1, #0	; 0x0
  5ff8c8:	e1a0e00f 	mov	lr, pc
  5ff8cc:	e593f1f0 	ldr	pc, [r3, #496]
  5ff8d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff8d4:	e1a00005 	mov	r0, r5
  5ff8d8:	e1a01006 	mov	r1, r6
  5ff8dc:	e5953000 	ldr	r3, [r5]
  5ff8e0:	e1a0e00f 	mov	lr, pc
  5ff8e4:	e593f19c 	ldr	pc, [r3, #412]
  5ff8e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff8ec:	e1a00005 	mov	r0, r5
  5ff8f0:	e1a01006 	mov	r1, r6
  5ff8f4:	e5953000 	ldr	r3, [r5]
  5ff8f8:	e1a0e00f 	mov	lr, pc
  5ff8fc:	e593f1a0 	ldr	pc, [r3, #416]
  5ff900:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff904:	e1a00005 	mov	r0, r5
  5ff908:	e1a01006 	mov	r1, r6
  5ff90c:	e5953000 	ldr	r3, [r5]
  5ff910:	e5952704 	ldr	r2, [r5, #1796]
  5ff914:	e1a0e00f 	mov	lr, pc
  5ff918:	e593f1a4 	ldr	pc, [r3, #420]
  5ff91c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff920:	e1a00005 	mov	r0, r5
  5ff924:	e5953000 	ldr	r3, [r5]
  5ff928:	e3a01000 	mov	r1, #0	; 0x0
  5ff92c:	e1a0e00f 	mov	lr, pc
  5ff930:	e593f1ec 	ldr	pc, [r3, #492]
  5ff934:	e1a00005 	mov	r0, r5
  5ff938:	e1a01006 	mov	r1, r6
  5ff93c:	e5953000 	ldr	r3, [r5]
  5ff940:	e5952704 	ldr	r2, [r5, #1796]
  5ff944:	e1a0e00f 	mov	lr, pc
  5ff948:	e593f1a8 	ldr	pc, [r3, #424]
  5ff94c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff950:	e1a00005 	mov	r0, r5
  5ff954:	e1a01006 	mov	r1, r6
  5ff958:	e5953000 	ldr	r3, [r5]
  5ff95c:	e5952704 	ldr	r2, [r5, #1796]
  5ff960:	e1a0e00f 	mov	lr, pc
  5ff964:	e593f1ac 	ldr	pc, [r3, #428]
  5ff968:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff96c:	e1a00005 	mov	r0, r5
  5ff970:	e5953000 	ldr	r3, [r5]
  5ff974:	e3a01000 	mov	r1, #0	; 0x0
  5ff978:	e1a0e00f 	mov	lr, pc
  5ff97c:	e593f1f4 	ldr	pc, [r3, #500]
  5ff980:	e1a00005 	mov	r0, r5
  5ff984:	e1a01006 	mov	r1, r6
  5ff988:	e5953000 	ldr	r3, [r5]
  5ff98c:	e1a0e00f 	mov	lr, pc
  5ff990:	e593f1b0 	ldr	pc, [r3, #432]
  5ff994:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff998:	e1a00005 	mov	r0, r5
  5ff99c:	e5953000 	ldr	r3, [r5]
  5ff9a0:	e1a0e00f 	mov	lr, pc
  5ff9a4:	e593f1b4 	ldr	pc, [r3, #436]
  5ff9a8:	e1a00005 	mov	r0, r5
  5ff9ac:	e5953000 	ldr	r3, [r5]
  5ff9b0:	e3a01000 	mov	r1, #0	; 0x0
  5ff9b4:	e1a0e00f 	mov	lr, pc
  5ff9b8:	e593f1f8 	ldr	pc, [r3, #504]
  5ff9bc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff9c0:	e1a00005 	mov	r0, r5
  5ff9c4:	e5953000 	ldr	r3, [r5]
  5ff9c8:	e3a01000 	mov	r1, #0	; 0x0
  5ff9cc:	e1a0e00f 	mov	lr, pc
  5ff9d0:	e593f1f4 	ldr	pc, [r3, #500]
  5ff9d4:	e1a00005 	mov	r0, r5
  5ff9d8:	e1a01006 	mov	r1, r6
  5ff9dc:	e5953000 	ldr	r3, [r5]
  5ff9e0:	e1a0e00f 	mov	lr, pc
  5ff9e4:	e593f1b8 	ldr	pc, [r3, #440]
  5ff9e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ff9ec:	e1a00005 	mov	r0, r5
  5ff9f0:	e5953000 	ldr	r3, [r5]
  5ff9f4:	e1a0e00f 	mov	lr, pc
  5ff9f8:	e593f1bc 	ldr	pc, [r3, #444]
  5ff9fc:	e1a00005 	mov	r0, r5
  5ffa00:	e5953000 	ldr	r3, [r5]
  5ffa04:	e3a01000 	mov	r1, #0	; 0x0
  5ffa08:	e1a0e00f 	mov	lr, pc
  5ffa0c:	e593f1f8 	ldr	pc, [r3, #504]
  5ffa10:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffa14:	e1a00005 	mov	r0, r5
  5ffa18:	e5953000 	ldr	r3, [r5]
  5ffa1c:	e3a01000 	mov	r1, #0	; 0x0
  5ffa20:	e1a0e00f 	mov	lr, pc
  5ffa24:	e593f1f4 	ldr	pc, [r3, #500]
  5ffa28:	e1a00005 	mov	r0, r5
  5ffa2c:	e1a01006 	mov	r1, r6
  5ffa30:	e5953000 	ldr	r3, [r5]
  5ffa34:	e1a0e00f 	mov	lr, pc
  5ffa38:	e593f1c0 	ldr	pc, [r3, #448]
  5ffa3c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffa40:	e1a00005 	mov	r0, r5
  5ffa44:	e5953000 	ldr	r3, [r5]
  5ffa48:	e1a0e00f 	mov	lr, pc
  5ffa4c:	e593f1c4 	ldr	pc, [r3, #452]
  5ffa50:	e1a00005 	mov	r0, r5
  5ffa54:	e5953000 	ldr	r3, [r5]
  5ffa58:	e3a01000 	mov	r1, #0	; 0x0
  5ffa5c:	e1a0e00f 	mov	lr, pc
  5ffa60:	e593f1f8 	ldr	pc, [r3, #504]
  5ffa64:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffa68:	e1a00005 	mov	r0, r5
  5ffa6c:	e1a01006 	mov	r1, r6
  5ffa70:	e5953000 	ldr	r3, [r5]
  5ffa74:	e5952704 	ldr	r2, [r5, #1796]
  5ffa78:	e1a0e00f 	mov	lr, pc
  5ffa7c:	e593f1c8 	ldr	pc, [r3, #456]
  5ffa80:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffa84:	e1a00005 	mov	r0, r5
  5ffa88:	e1a01006 	mov	r1, r6
  5ffa8c:	e5953000 	ldr	r3, [r5]
  5ffa90:	e5952704 	ldr	r2, [r5, #1796]
  5ffa94:	e1a0e00f 	mov	lr, pc
  5ffa98:	e593f1cc 	ldr	pc, [r3, #460]
  5ffa9c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffaa0:	e1a00005 	mov	r0, r5
  5ffaa4:	e1a01006 	mov	r1, r6
  5ffaa8:	e5953000 	ldr	r3, [r5]
  5ffaac:	e5952704 	ldr	r2, [r5, #1796]
  5ffab0:	e1a0e00f 	mov	lr, pc
  5ffab4:	e593f1d0 	ldr	pc, [r3, #464]
  5ffab8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5ffabc:	e1a00005 	mov	r0, r5
  5ffac0:	e1a01006 	mov	r1, r6
  5ffac4:	e5953000 	ldr	r3, [r5]
  5ffac8:	e5952704 	ldr	r2, [r5, #1796]
  5ffacc:	e1a0e00f 	mov	lr, pc
  5ffad0:	e593f1d4 	ldr	pc, [r3, #468]
  5ffad4:	e8bd8070 	pop	{r4, r5, r6, pc}
