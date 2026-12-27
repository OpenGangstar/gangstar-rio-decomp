/* _ZN14ScriptCommands12ActorSetMood5setupEv
 * ScriptCommands::ActorSetMood::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5862
 * Address: 0x005febb4  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5862
 * Status: analysis listing
 */

005febb4 <_ZN14ScriptCommands12ActorSetMood5setupEv>:
  5febb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5febb8:	e2801014 	add	r1, r0, #20	; 0x14
  5febbc:	e1a04000 	mov	r4, r0
  5febc0:	e5900004 	ldr	r0, [r0, #4]
  5febc4:	ebfa0fac 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5febc8:	e59f3068 	ldr	r3, [pc, #104]	; 5fec38 <_ZN14ScriptCommands12ActorSetMood5setupEv+0x84>
  5febcc:	e79f5003 	ldr	r5, [pc, r3]
  5febd0:	e5957000 	ldr	r7, [r5]
  5febd4:	e3570000 	cmp	r7, #0	; 0x0
  5febd8:	e1a06000 	mov	r6, r0
  5febdc:	0a000008 	beq	5fec04 <_ZN14ScriptCommands12ActorSetMood5setupEv+0x50>
  5febe0:	e5941010 	ldr	r1, [r4, #16]
  5febe4:	e1a00007 	mov	r0, r7
  5febe8:	ebffa08b 	bl	5e6e1c <_ZNK16AnimationManager15getAnimationSetEi>
  5febec:	e1a01006 	mov	r1, r6
  5febf0:	e2862070 	add	r2, r6, #112	; 0x70
  5febf4:	e1a03000 	mov	r3, r0
  5febf8:	e1a00007 	mov	r0, r7
  5febfc:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5fec00:	eaff9b96 	b	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  5fec04:	e59f1030 	ldr	r1, [pc, #48]	; 5fec3c <_ZN14ScriptCommands12ActorSetMood5setupEv+0x88>
  5fec08:	e3a020c0 	mov	r2, #192	; 0xc0
  5fec0c:	e3a03001 	mov	r3, #1	; 0x1
  5fec10:	e3a0004c 	mov	r0, #76	; 0x4c
  5fec14:	e08f1001 	add	r1, pc, r1
  5fec18:	ebf635a3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5fec1c:	e1a07000 	mov	r7, r0
  5fec20:	ebff9b24 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  5fec24:	e1a00007 	mov	r0, r7
  5fec28:	e5857000 	str	r7, [r5]
  5fec2c:	ebff9b72 	bl	5e59fc <_ZN16AnimationManager4initEv>
  5fec30:	e5957000 	ldr	r7, [r5]
  5fec34:	eaffffe9 	b	5febe0 <_ZN14ScriptCommands12ActorSetMood5setupEv+0x2c>
  5fec38:	0088af10 	.word	0x0088af10
  5fec3c:	00737de4 	.word	0x00737de4
