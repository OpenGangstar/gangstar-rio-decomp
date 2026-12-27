/* _ZN14ScriptCommands20SystemSwitchLocation5setupEv
 * ScriptCommands::SystemSwitchLocation::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1571
 * Address: 0x00613008  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1571
 * Status: analysis listing
 */

00613008 <_ZN14ScriptCommands20SystemSwitchLocation5setupEv>:
  613008:	e92d4010 	push	{r4, lr}
  61300c:	e1a04000 	mov	r4, r0
  613010:	ebf69526 	bl	3b84b0 <_ZN9GS3DStuff18GetCurrentLocationEv>
  613014:	e5943010 	ldr	r3, [r4, #16]
  613018:	e1500003 	cmp	r0, r3
  61301c:	0a000002 	beq	61302c <_ZN14ScriptCommands20SystemSwitchLocation5setupEv+0x24>
  613020:	e1a00003 	mov	r0, r3
  613024:	e8bd4010 	pop	{r4, lr}
  613028:	eaf694af 	b	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  61302c:	e3a00002 	mov	r0, #2	; 0x2
  613030:	e8bd4010 	pop	{r4, lr}
  613034:	eaf694ac 	b	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
