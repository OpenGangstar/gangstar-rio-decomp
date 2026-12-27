/* _ZN25MissionConditionDriveWellD1Ev
 * MissionConditionDriveWell::~MissionConditionDriveWell()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34073
 * Address: 0x0047ddfc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34073
 * Status: analysis listing
 */

0047ddfc <_ZN25MissionConditionDriveWellD1Ev>:
  47ddfc:	e59f3034 	ldr	r3, [pc, #52]	; 47de38 <_ZN25MissionConditionDriveWellD1Ev+0x3c>
  47de00:	e59f2034 	ldr	r2, [pc, #52]	; 47de3c <_ZN25MissionConditionDriveWellD1Ev+0x40>
  47de04:	e08f3003 	add	r3, pc, r3
  47de08:	e92d4010 	push	{r4, lr}
  47de0c:	e7932002 	ldr	r2, [r3, r2]
  47de10:	e1a04000 	mov	r4, r0
  47de14:	e2822008 	add	r2, r2, #8	; 0x8
  47de18:	e5802000 	str	r2, [r0]
  47de1c:	ebfc3335 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47de20:	e3a01000 	mov	r1, #0	; 0x0
  47de24:	ebfe9928 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47de28:	ebfc3332 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47de2c:	ebfe9933 	bl	424300 <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  47de30:	e1a00004 	mov	r0, r4
  47de34:	e8bd8010 	pop	{r4, pc}
  47de38:	00a076a0 	.word	0x00a076a0
  47de3c:	00001f60 	.word	0x00001f60
