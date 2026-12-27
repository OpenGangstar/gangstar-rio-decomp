// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reports user data only on Apple devices; the Android build does nothing.
void SendAppleUserInfo() {}
