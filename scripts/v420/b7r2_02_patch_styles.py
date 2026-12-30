# -*- coding: utf-8 -*-
import io
from pathlib import Path
DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")

p = DEC / "res/values/styles.xml"
t = p.read_text(encoding="utf-8")
old = '''    <style name="Theme.Aura" parent="@android:style/Theme.DeviceDefault.NoActionBar">
        <item name="android:windowBackground">#fff5f4f8</item>
        <item name="android:windowActionModeOverlay">true</item>'''
new = '''    <style name="Theme.Aura" parent="@android:style/Theme.DeviceDefault.NoActionBar">
        <item name="android:windowBackground">#fff5f6f8</item>
        <item name="android:windowSplashScreenBackground">#fff5f6f8</item>
        <item name="android:windowActionModeOverlay">true</item>'''
assert t.count(old) == 1, t.count(old)
t = t.replace(old, new)
io.open(str(p), "w", encoding="utf-8", newline="\n").write(t)

p2 = DEC / "res/values-night/styles.xml"
t2 = p2.read_text(encoding="utf-8")
assert 'name="Theme.Aura"' not in t2
block = '''    <style name="Theme.Aura" parent="@android:style/Theme.DeviceDefault.NoActionBar">
        <item name="android:windowBackground">#ff0b0c10</item>
        <item name="android:windowSplashScreenBackground">#ff0b0c10</item>
        <item name="android:windowActionModeOverlay">true</item>
        <item name="android:fontFamily">sans</item>
        <item name="android:colorAccent">#ff7962d9</item>
        <item name="android:statusBarColor">@android:color/transparent</item>
        <item name="android:navigationBarColor">@android:color/transparent</item>
        <item name="android:windowLightStatusBar">false</item>
    </style>
'''
idx = t2.rfind("</resources>")
assert idx != -1
t2 = t2[:idx] + block + t2[idx:]
io.open(str(p2), "w", encoding="utf-8", newline="\n").write(t2)

print("== values Theme.Aura ==")
t = p.read_text(encoding="utf-8")
i = t.find('<style name="Theme.Aura"')
print(t[i:i+700])
print("== values-night styles.xml ==")
print(p2.read_text(encoding="utf-8"))
