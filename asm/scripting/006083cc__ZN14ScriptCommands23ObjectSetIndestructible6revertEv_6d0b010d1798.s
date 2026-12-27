/* _ZN14ScriptCommands23ObjectSetIndestructible6revertEv
 * ScriptCommands::ObjectSetIndestructible::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22548
 * Address: 0x006083cc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22548
 * Status: analysis listing
 */

006083cc <_ZN14ScriptCommands23ObjectSetIndestructible6revertEv>:
  6083cc:	e92d4010 	push	{r4, lr}
  6083d0:	e2801014 	add	r1, r0, #20	; 0x14
  6083d4:	e1a04000 	mov	r4, r0
  6083d8:	e5900004 	ldr	r0, [r0, #4]
  6083dc:	ebf9e9a6 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6083e0:	e5d42018 	ldrb	r2, [r4, #24]
  6083e4:	e3520000 	cmp	r2, #0	; 0x0
  6083e8:	e5902008 	ldr	r2, [r0, #8]
  6083ec:	e1a03000 	mov	r3, r0
  6083f0:	13822902 	orrne	r2, r2, #32768	; 0x8000
  6083f4:	03c22902 	biceq	r2, r2, #32768	; 0x8000
  6083f8:	e5802008 	str	r2, [r0, #8]
  6083fc:	e5902050 	ldr	r2, [r0, #80]
  608400:	e3520f47 	cmp	r2, #284	; 0x11c
  608404:	18bd8010 	popne	{r4, pc}
  608408:	e5933000 	ldr	r3, [r3]
  60840c:	e3a01001 	mov	r1, #1	; 0x1
  608410:	e1a0e00f 	mov	lr, pc
  608414:	e593f13c 	ldr	pc, [r3, #316]
  608418:	e8bd8010 	pop	{r4, pc}
