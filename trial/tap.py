"""Taps the first thing on the Android screen whose text or description contains the given words."""
import re
import subprocess
import sys
import time


def screen():
    subprocess.run(['adb', 'shell', 'uiautomator', 'dump', '/sdcard/ui.xml'], capture_output=True)
    return subprocess.run(['adb', 'exec-out', 'cat', '/sdcard/ui.xml'], capture_output=True).stdout.decode()


words, press = sys.argv[1], sys.argv[2:] == ['long']
for _ in range(4):
    for node in re.findall(r'<node [^>]*>', screen()):
        labels = ' '.join(re.findall(r'(?:text|content-desc|hint)="([^"]*)"', node))
        if words.lower() not in labels.lower():
            continue
        left, top, right, bottom = map(int, re.search(r'bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', node).groups())
        x, y = str((left + right) // 2), str((top + bottom) // 2)
        print('tap', words, x, y, labels[:120])
        command = ['input', 'swipe', x, y, x, y, '1200'] if press else ['input', 'tap', x, y]
        subprocess.run(['adb', 'shell', *command])
        sys.exit()
    time.sleep(2)
print('not found:', words)
sys.exit(1)
