/* What SR-SDK's runtime asks of this game.  Every hook is optional: see the
 * #ifndef defaults in SR-SDK/runtime/ for the full list. */

#ifndef _GAME_HOOKS_H_INCLUDED_
#define _GAME_HOOKS_H_INCLUDED_

/* the original's file name (argv[0] of the guest) */
#define GAME_MAIN_FILENAME "COMIX.EXE"

/* the game's name in the port's messages */
#define GAME_NAME "comix zone"
/* the game plays its music by MIDI and needs no disc: no "no CD" message */
#define GAME_CD_OPTIONAL

/* the port's environment variables: GAME_ENV("CD_IMAGE") is $CZ_CD_IMAGE */
#define GAME_ENV(name) "CZ_" name

/* The game asks with a message box whether to continue when the display has
 * less than 256 colors, and waits for the answer. The port answers yes; only
 * F2's question (caption "Start Game", from the window) is shown, as a dialog. */
#define GAME_WINAPI_MESSAGEBOX_ANSWER(text, caption) \
    (((caption) != NULL && strcmp((caption), "Start Game") == 0) ? 0 : 6 /* IDYES */)

/* The game draws its picture in its window procedure, in the handler of the
 * repaint request, and waits for that request: the port asks for it when the
 * program has no other message. */
#define GAME_WINAPI_PAINT_WHEN_IDLE 0

/* The game makes its picture buffer when Windows tells it that the program
 * is not active, and draws the scene when the program becomes active again.
 * The port sends those two messages when the program has no other message. */
#define GAME_WINAPI_ACTIVATE_APP_ON_IDLE 1

/* The game reads its keys with GetAsyncKeyState; on a touch screen the buttons
 * of game/Game_touchlayout.h press them. */
#define GAME_WINAPI_TOUCH_GAMEPAD 1

/* The settings of the window menu (Setup Keyboard, Setup Gamepad) and About are
 * dialogs of the EXE: the port shows them over the picture (WinApi-dialog.c). */
#define GAME_WINAPI_DIALOGS 1

/* The sound: the Miles Sound System (WAIL32.dll), samples and XMIDI music
 * (WinApi-wail32.c); the music needs soundfont.sf2 in the game directory. */
#define GAME_WINAPI_WAIL32 1

/* Esc of the window procedure checks Mode > Full Screen or Window in
 * GetMenu(hwnd) of its WM_KEYDOWN: the input messages carry the window (the
 * game posts nothing of the WM_USER range) */
#define GAME_WINAPI_WINDOW_MESSAGES 1

/* Game > Exit of the menu: the window procedure answers WM_CLOSE with
 * DestroyWindow and WM_DESTROY with PostQuitMessage; after its message loop
 * the game writes COMIX.INI. */
#define GAME_WINAPI_DESTROY_MESSAGE 1
/* SendMessageA: the picture of the mode "Full Screen" comes as WM_COPYDATA; no
 * message goes to the window procedure (game/WinApi-wing.c) */
#ifdef __cplusplus
extern "C"
#endif
int Game_SendMessage(unsigned int hwnd, unsigned int msg, unsigned int wparam, unsigned int lparam, unsigned int *result);
#define GAME_WINAPI_SEND_MESSAGE(hwnd, msg, wparam, lparam, result) Game_SendMessage(hwnd, msg, wparam, lparam, result)
/* the close button of the window: WM_CLOSE, as Exit of the menu (the original
 * gets it from DefWindowProc's SC_CLOSE), so COMIX.INI is written then too */
#ifdef __cplusplus
extern "C"
#endif
int Winapi_CloseRequest(void);
#define GAME_CLOSE_REQUEST() Winapi_CloseRequest()

/* the mod Additional_Buttons (game/WinApi-game-impl.c) */
#ifdef __cplusplus
extern "C"
#endif
int Game_ConfigKey(const char *key, const char *value);
#define GAME_CONFIG_KEY(key, value) Game_ConfigKey(key, value)
#ifdef __cplusplus
extern "C"
#endif
void comix_osd_items(void);
#define GAME_OSD_ITEMS() comix_osd_items()
/* with the mod, Setup Gamepad has a third list, Button 3 (game/WinApi-game-impl.c) */
#ifdef __cplusplus
extern "C" {
#endif
void comix_dialog_created(const char *name);
void comix_dialog_handled(unsigned int hDlg, unsigned int msg, unsigned int wParam, unsigned int lParam);
#ifdef __cplusplus
}
#endif
#define GAME_WINAPI_DIALOG_CREATED(name) comix_dialog_created(name)
#define GAME_WINAPI_DIALOG_HANDLED(hDlg, msg, wParam, lParam) comix_dialog_handled(hDlg, msg, wParam, lParam)

#endif /* _GAME_HOOKS_H_INCLUDED_ */
