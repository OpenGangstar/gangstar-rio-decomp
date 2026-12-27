/* _ZN11SideMission5startEv
 * SideMission::start()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32288
 * Address: 0x0047c23c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32288
 * Status: analysis listing
 */

0047c23c <_ZN11SideMission5startEv>:
  47c23c:	e92d4010 	push	{r4, lr}
  47c240:	e3a03001 	mov	r3, #1	; 0x1
  47c244:	e3a04000 	mov	r4, #0	; 0x0
  47c248:	e5803004 	str	r3, [r0, #4]
  47c24c:	e5804014 	str	r4, [r0, #20]
  47c250:	ebfc5272 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47c254:	e3e02000 	mvn	r2, #0	; 0x0
  47c258:	e1a01004 	mov	r1, r4
  47c25c:	e1a03002 	mov	r3, r2
  47c260:	e8bd4010 	pop	{r4, lr}
  47c264:	ea036b49 	b	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
