/* _ZN14ScriptCommands12ActorSetPath5setupEv
 * ScriptCommands::ActorSetPath::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 551
 * Address: 0x00602aa0  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 551
 * Status: analysis listing
 */

00602aa0 <_ZN14ScriptCommands12ActorSetPath5setupEv>:
  602aa0:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  602aa4:	e280101c 	add	r1, r0, #28	; 0x1c
  602aa8:	e24dd014 	sub	sp, sp, #20	; 0x14
  602aac:	e1a05000 	mov	r5, r0
  602ab0:	e5900004 	ldr	r0, [r0, #4]
  602ab4:	ebf9fff0 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602ab8:	e2851014 	add	r1, r5, #20	; 0x14
  602abc:	e1a04000 	mov	r4, r0
  602ac0:	e5950004 	ldr	r0, [r5, #4]
  602ac4:	ebf9ffec 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602ac8:	e3a01000 	mov	r1, #0	; 0x0
  602acc:	e1a06000 	mov	r6, r0
  602ad0:	e1a00004 	mov	r0, r4
  602ad4:	ebfdcbdd 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  602ad8:	e3560000 	cmp	r6, #0	; 0x0
  602adc:	0a00001f 	beq	602b60 <_ZN14ScriptCommands12ActorSetPath5setupEv+0xc0>
  602ae0:	e595e020 	ldr	lr, [r5, #32]
  602ae4:	e1a01006 	mov	r1, r6
  602ae8:	e5d5c010 	ldrb	ip, [r5, #16]
  602aec:	e1a00004 	mov	r0, r4
  602af0:	e5d52011 	ldrb	r2, [r5, #17]
  602af4:	e3a08c01 	mov	r8, #256	; 0x100
  602af8:	e5d53018 	ldrb	r3, [r5, #24]
  602afc:	e3a05000 	mov	r5, #0	; 0x0
  602b00:	e58de008 	str	lr, [sp, #8]
  602b04:	e3a09000 	mov	r9, #0	; 0x0
  602b08:	e58d5004 	str	r5, [sp, #4]
  602b0c:	e58dc000 	str	ip, [sp]
  602b10:	ebfd9b83 	bl	569924 <_ZN9Character13setFollowPathEPK4Pathbbbii>
  602b14:	e30018b8 	movw	r1, #2232	; 0x8b8
  602b18:	e18460d1 	ldrd	r6, [r4, r1]
  602b1c:	e0062008 	and	r2, r6, r8
  602b20:	e0073009 	and	r3, r7, r9
  602b24:	e3520c01 	cmp	r2, #256	; 0x100
  602b28:	0a000001 	beq	602b34 <_ZN14ScriptCommands12ActorSetPath5setupEv+0x94>
  602b2c:	e28dd014 	add	sp, sp, #20	; 0x14
  602b30:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  602b34:	e1530005 	cmp	r3, r5
  602b38:	1afffffb 	bne	602b2c <_ZN14ScriptCommands12ActorSetPath5setupEv+0x8c>
  602b3c:	e5943708 	ldr	r3, [r4, #1800]
  602b40:	e1530005 	cmp	r3, r5
  602b44:	1afffff8 	bne	602b2c <_ZN14ScriptCommands12ActorSetPath5setupEv+0x8c>
  602b48:	e3a08502 	mov	r8, #8388608	; 0x800000
  602b4c:	e3a09000 	mov	r9, #0	; 0x0
  602b50:	e1862008 	orr	r2, r6, r8
  602b54:	e1873009 	orr	r3, r7, r9
  602b58:	e18420f1 	strd	r2, [r4, r1]
  602b5c:	eafffff2 	b	602b2c <_ZN14ScriptCommands12ActorSetPath5setupEv+0x8c>
  602b60:	e1a00004 	mov	r0, r4
  602b64:	e28dd014 	add	sp, sp, #20	; 0x14
  602b68:	e8bd43f0 	pop	{r4, r5, r6, r7, r8, r9, lr}
  602b6c:	eafd9bfc 	b	569b64 <_ZN9Character15clearFollowPathEv>
