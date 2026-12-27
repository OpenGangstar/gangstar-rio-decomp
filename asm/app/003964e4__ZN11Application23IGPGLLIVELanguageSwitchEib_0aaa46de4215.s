/* _ZN11Application23IGPGLLIVELanguageSwitchEib
 * Application::IGPGLLIVELanguageSwitch(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8121
 * Address: 0x003964e4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 8121
 * Status: analysis listing
 */

003964e4 <_ZN11Application23IGPGLLIVELanguageSwitchEib>:
  3964e4:	e59f104c 	ldr	r1, [pc, #76]	; 396538 <_ZN11Application23IGPGLLIVELanguageSwitchEib+0x54>
  3964e8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3964ec:	e3403001 	movt	r3, #1	; 0x1
  3964f0:	e79f1001 	ldr	r1, [pc, r1]
  3964f4:	e5911000 	ldr	r1, [r1]
  3964f8:	e7913003 	ldr	r3, [r1, r3]
  3964fc:	e593001c 	ldr	r0, [r3, #28]
  396500:	e3500007 	cmp	r0, #7	; 0x7
  396504:	da000005 	ble	396520 <_ZN11Application23IGPGLLIVELanguageSwitchEib+0x3c>
  396508:	e3520000 	cmp	r2, #0	; 0x0
  39650c:	01a00002 	moveq	r0, r2
  396510:	012fff1e 	bxeq	lr
  396514:	e3500003 	cmp	r0, #3	; 0x3
  396518:	03a00004 	moveq	r0, #4	; 0x4
  39651c:	e12fff1e 	bx	lr
  396520:	e3500004 	cmp	r0, #4	; 0x4
  396524:	03a00003 	moveq	r0, #3	; 0x3
  396528:	012fff1e 	bxeq	lr
  39652c:	e3500003 	cmp	r0, #3	; 0x3
  396530:	03a00004 	moveq	r0, #4	; 0x4
  396534:	e12fff1e 	bx	lr
  396538:	00af3794 	.word	0x00af3794
