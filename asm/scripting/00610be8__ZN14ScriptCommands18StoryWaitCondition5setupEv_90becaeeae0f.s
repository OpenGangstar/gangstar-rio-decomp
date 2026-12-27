/* _ZN14ScriptCommands18StoryWaitCondition5setupEv
 * ScriptCommands::StoryWaitCondition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12607
 * Address: 0x00610be8  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12607
 * Status: analysis listing
 */

00610be8 <_ZN14ScriptCommands18StoryWaitCondition5setupEv>:
  610be8:	e3a03000 	mov	r3, #0	; 0x0
  610bec:	e1a01000 	mov	r1, r0
  610bf0:	e92d4010 	push	{r4, lr}
  610bf4:	e1a02003 	mov	r2, r3
  610bf8:	e1a04000 	mov	r4, r0
  610bfc:	e1a00003 	mov	r0, r3
  610c00:	e5a1303c 	str	r3, [r1, #60]!
  610c04:	e2822001 	add	r2, r2, #1	; 0x1
  610c08:	e5a10004 	str	r0, [r1, #4]!
  610c0c:	e352000a 	cmp	r2, #10	; 0xa
  610c10:	1afffffb 	bne	610c04 <_ZN14ScriptCommands18StoryWaitCondition5setupEv+0x1c>
  610c14:	e5941014 	ldr	r1, [r4, #20]
  610c18:	e1a00004 	mov	r0, r4
  610c1c:	eb000042 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c20:	e1a00004 	mov	r0, r4
  610c24:	e594101c 	ldr	r1, [r4, #28]
  610c28:	eb00003f 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c2c:	e1a00004 	mov	r0, r4
  610c30:	e5941020 	ldr	r1, [r4, #32]
  610c34:	eb00003c 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c38:	e1a00004 	mov	r0, r4
  610c3c:	e5941024 	ldr	r1, [r4, #36]
  610c40:	eb000039 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c44:	e1a00004 	mov	r0, r4
  610c48:	e5941028 	ldr	r1, [r4, #40]
  610c4c:	eb000036 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c50:	e1a00004 	mov	r0, r4
  610c54:	e594102c 	ldr	r1, [r4, #44]
  610c58:	eb000033 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c5c:	e1a00004 	mov	r0, r4
  610c60:	e5941030 	ldr	r1, [r4, #48]
  610c64:	eb000030 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c68:	e1a00004 	mov	r0, r4
  610c6c:	e5941034 	ldr	r1, [r4, #52]
  610c70:	eb00002d 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c74:	e1a00004 	mov	r0, r4
  610c78:	e5941038 	ldr	r1, [r4, #56]
  610c7c:	eb00002a 	bl	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
  610c80:	e1a00004 	mov	r0, r4
  610c84:	e5941018 	ldr	r1, [r4, #24]
  610c88:	e8bd4010 	pop	{r4, lr}
  610c8c:	ea000026 	b	610d2c <_ZN14ScriptCommands18StoryWaitCondition9addTargetEPKc>
