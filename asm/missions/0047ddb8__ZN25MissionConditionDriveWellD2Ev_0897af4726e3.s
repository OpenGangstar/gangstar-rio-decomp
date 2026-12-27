/* _ZN25MissionConditionDriveWellD2Ev
 * MissionConditionDriveWell::~MissionConditionDriveWell()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32226
 * Address: 0x0047ddb8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionDriveWell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32226
 * Status: analysis listing
 */

0047ddb8 <_ZN25MissionConditionDriveWellD2Ev>:
  47ddb8:	e59f3034 	ldr	r3, [pc, #52]	; 47ddf4 <_ZN25MissionConditionDriveWellD2Ev+0x3c>
  47ddbc:	e59f2034 	ldr	r2, [pc, #52]	; 47ddf8 <_ZN25MissionConditionDriveWellD2Ev+0x40>
  47ddc0:	e08f3003 	add	r3, pc, r3
  47ddc4:	e92d4010 	push	{r4, lr}
  47ddc8:	e7932002 	ldr	r2, [r3, r2]
  47ddcc:	e1a04000 	mov	r4, r0
  47ddd0:	e2822008 	add	r2, r2, #8	; 0x8
  47ddd4:	e5802000 	str	r2, [r0]
  47ddd8:	ebfc3346 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47dddc:	e3a01000 	mov	r1, #0	; 0x0
  47dde0:	ebfe9939 	bl	4242cc <_ZN11CHudManager12showSpyGaugeEb>
  47dde4:	ebfc3343 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47dde8:	ebfe9944 	bl	424300 <_ZN11CHudManager18useSpyBGInSpyGaugeEv>
  47ddec:	e1a00004 	mov	r0, r4
  47ddf0:	e8bd8010 	pop	{r4, pc}
  47ddf4:	00a076e4 	.word	0x00a076e4
  47ddf8:	00001f60 	.word	0x00001f60
