/* _ZNK11Application21GetOrientationSettingEv
 * Application::GetOrientationSetting() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16239
 * Address: 0x0039faa8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 16239
 * Status: analysis listing
 */

0039faa8 <_ZNK11Application21GetOrientationSettingEv>:
  39faa8:	e59f3008 	ldr	r3, [pc, #8]	; 39fab8 <_ZNK11Application21GetOrientationSettingEv+0x10>
  39faac:	e79f3003 	ldr	r3, [pc, r3]
  39fab0:	e5930000 	ldr	r0, [r3]
  39fab4:	e12fff1e 	bx	lr
  39fab8:	00ae91f8 	.word	0x00ae91f8
