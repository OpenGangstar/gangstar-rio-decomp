/* _ZN14ScriptCommands11ActorFollow5setupEv
 * ScriptCommands::ActorFollow::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19375
 * Address: 0x005facc8  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19375
 * Status: analysis listing
 */

005facc8 <_ZN14ScriptCommands11ActorFollow5setupEv>:
  5facc8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5faccc:	e2801010 	add	r1, r0, #16	; 0x10
  5facd0:	e1a04000 	mov	r4, r0
  5facd4:	e5900004 	ldr	r0, [r0, #4]
  5facd8:	ebfa1f67 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5facdc:	e3a06002 	mov	r6, #2	; 0x2
  5face0:	e3a07000 	mov	r7, #0	; 0x0
  5face4:	e590104c 	ldr	r1, [r0, #76]
  5face8:	e1c181d8 	ldrd	r8, [r1, #24]
  5facec:	e0082006 	and	r2, r8, r6
  5facf0:	e0093007 	and	r3, r9, r7
  5facf4:	e192c003 	orrs	ip, r2, r3
  5facf8:	11a05000 	movne	r5, r0
  5facfc:	1a000007 	bne	5fad20 <_ZN14ScriptCommands11ActorFollow5setupEv+0x58>
  5fad00:	e5d13020 	ldrb	r3, [r1, #32]
  5fad04:	e3530000 	cmp	r3, #0	; 0x0
  5fad08:	0a00001d 	beq	5fad84 <_ZN14ScriptCommands11ActorFollow5setupEv+0xbc>
  5fad0c:	e59037d0 	ldr	r3, [r0, #2000]
  5fad10:	e3530000 	cmp	r3, #0	; 0x0
  5fad14:	da00001a 	ble	5fad84 <_ZN14ScriptCommands11ActorFollow5setupEv+0xbc>
  5fad18:	e59037dc 	ldr	r3, [r0, #2012]
  5fad1c:	e5935000 	ldr	r5, [r3]
  5fad20:	e2841014 	add	r1, r4, #20	; 0x14
  5fad24:	e5940004 	ldr	r0, [r4, #4]
  5fad28:	ebfa1f53 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fad2c:	e3a08c01 	mov	r8, #256	; 0x100
  5fad30:	e3a09000 	mov	r9, #0	; 0x0
  5fad34:	e1a01000 	mov	r1, r0
  5fad38:	e1a00005 	mov	r0, r5
  5fad3c:	ebfe5bc2 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  5fad40:	e30018b8 	movw	r1, #2232	; 0x8b8
  5fad44:	e18560d1 	ldrd	r6, [r5, r1]
  5fad48:	e0062008 	and	r2, r6, r8
  5fad4c:	e0073009 	and	r3, r7, r9
  5fad50:	e3520c01 	cmp	r2, #256	; 0x100
  5fad54:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fad58:	e3530000 	cmp	r3, #0	; 0x0
  5fad5c:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fad60:	e5953708 	ldr	r3, [r5, #1800]
  5fad64:	e3530000 	cmp	r3, #0	; 0x0
  5fad68:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fad6c:	e3a08502 	mov	r8, #8388608	; 0x800000
  5fad70:	e3a09000 	mov	r9, #0	; 0x0
  5fad74:	e1862008 	orr	r2, r6, r8
  5fad78:	e1873009 	orr	r3, r7, r9
  5fad7c:	e18520f1 	strd	r2, [r5, r1]
  5fad80:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fad84:	e3a05000 	mov	r5, #0	; 0x0
  5fad88:	eaffffe4 	b	5fad20 <_ZN14ScriptCommands11ActorFollow5setupEv+0x58>
