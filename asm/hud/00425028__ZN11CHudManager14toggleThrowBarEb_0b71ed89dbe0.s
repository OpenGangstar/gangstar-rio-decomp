/* _ZN11CHudManager14toggleThrowBarEb
 * CHudManager::toggleThrowBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17836
 * Address: 0x00425028  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 17836
 * Status: analysis listing
 */

00425028 <_ZN11CHudManager14toggleThrowBarEb>:
  425028:	e3510000 	cmp	r1, #0	; 0x0
  42502c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  425030:	e1a04000 	mov	r4, r0
  425034:	0a00000a 	beq	425064 <_ZN11CHudManager14toggleThrowBarEb+0x3c>
  425038:	ebfff781 	bl	422e44 <_ZNK11CHudManager9isVisibleEv>
  42503c:	e3500000 	cmp	r0, #0	; 0x0
  425040:	1a000014 	bne	425098 <_ZN11CHudManager14toggleThrowBarEb+0x70>
  425044:	e5943004 	ldr	r3, [r4, #4]
  425048:	e3a05080 	mov	r5, #128	; 0x80
  42504c:	e3a04000 	mov	r4, #0	; 0x0
  425050:	e1c360d8 	ldrd	r6, [r3, #8]
  425054:	e1860004 	orr	r0, r6, r4
  425058:	e1871005 	orr	r1, r7, r5
  42505c:	e1c300f8 	strd	r0, [r3, #8]
  425060:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425064:	e59030dc 	ldr	r3, [r0, #220]
  425068:	e3e05080 	mvn	r5, #128	; 0x80
  42506c:	e1a00003 	mov	r0, r3
  425070:	e5933000 	ldr	r3, [r3]
  425074:	e1a0e00f 	mov	lr, pc
  425078:	e593f010 	ldr	pc, [r3, #16]
  42507c:	e5943004 	ldr	r3, [r4, #4]
  425080:	e3e04000 	mvn	r4, #0	; 0x0
  425084:	e1c360d8 	ldrd	r6, [r3, #8]
  425088:	e0060004 	and	r0, r6, r4
  42508c:	e0071005 	and	r1, r7, r5
  425090:	e1c300f8 	strd	r0, [r3, #8]
  425094:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  425098:	e59430dc 	ldr	r3, [r4, #220]
  42509c:	e1a00003 	mov	r0, r3
  4250a0:	e5933000 	ldr	r3, [r3]
  4250a4:	e1a0e00f 	mov	lr, pc
  4250a8:	e593f014 	ldr	pc, [r3, #20]
  4250ac:	eaffffe4 	b	425044 <_ZN11CHudManager14toggleThrowBarEb+0x1c>
