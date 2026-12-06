import os
import re
import subprocess
import tkinter as tk

BASE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.join(BASE, "build", "calc.exe")


def evaluate(expr):
    p = subprocess.run([EXE], input=expr + "\n", capture_output=True, text=True)
    m = re.search(r"Result = (\S+)", p.stdout)
    if m:
        return m.group(1)
    err = p.stderr.strip().splitlines()
    return err[0].split(": ", 1)[-1] if err else "Error"


root = tk.Tk()
root.title("Lex & Yacc Calculator")
root.resizable(False, False)

display = tk.Entry(root, font=("Consolas", 22), justify="right", bd=6)
display.grid(row=0, column=0, columnspan=4, padx=8, pady=8, sticky="we")


def press(ch):
    display.insert(tk.END, ch)


def clear():
    display.delete(0, tk.END)


def back():
    display.delete(len(display.get()) - 1, tk.END)


def calculate(event=None):
    expr = display.get().strip()
    if not expr:
        return
    result = evaluate(expr)
    clear()
    display.insert(0, result)


rows = [
    ["C", "(", ")", "/"],
    ["7", "8", "9", "*"],
    ["4", "5", "6", "-"],
    ["1", "2", "3", "+"],
    ["0", ".", "^", "="],
]

for r, row in enumerate(rows, start=1):
    for c, label in enumerate(row):
        if label == "C":
            cmd = clear
        elif label == "=":
            cmd = calculate
        else:
            cmd = lambda ch=label: press(ch)
        tk.Button(root, text=label, font=("Consolas", 16), width=4, height=2,
                  command=cmd).grid(row=r, column=c, padx=3, pady=3)

tk.Button(root, text="Back", font=("Consolas", 16), width=4, height=2,
          command=back).grid(row=6, column=0, columnspan=4, sticky="we", padx=3, pady=3)

root.bind("<Return>", calculate)
display.focus()
root.mainloop()