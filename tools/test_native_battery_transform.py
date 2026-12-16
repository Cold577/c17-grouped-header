"""Run the native battery transform against a small fake View on the JVM."""
from pathlib import Path
import os
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[1]
def java_command(name):
    executable = name + (".exe" if os.name == "nt" else "")
    if os.environ.get("JAVA_HOME"):
        candidate = Path(os.environ["JAVA_HOME"]) / "bin" / executable
        if candidate.is_file():
            return str(candidate)
    return executable
SOURCES = {
    "android/util/DisplayMetrics.java": """package android.util;
public class DisplayMetrics { public float density = 3f; }
""",
    "android/content/res/Resources.java": """package android.content.res;
public class Resources { public final android.util.DisplayMetrics metrics = new android.util.DisplayMetrics();
  public android.util.DisplayMetrics getDisplayMetrics() { return metrics; } }
""",
    "android/view/View.java": """package android.view;
public class View {
  public float x=1f, y=1f, dy=0f;
  private final android.content.res.Resources res = new android.content.res.Resources();
  public float getScaleX(){return x;} public float getScaleY(){return y;}
  public float getTranslationY(){return dy;}
  public void setScaleX(float v){x=v;} public void setScaleY(float v){y=v;}
  public void setTranslationY(float v){dy=v;}
  public android.content.res.Resources getResources(){return res;}
}
""",
    "local/c17/groupedheader/NativeBatteryTransformTest.java": """package local.c17.groupedheader;
import android.view.View;
public class NativeBatteryTransformTest {
  static void eq(float actual, float expected) {
    if (Math.abs(actual-expected)>0.0001f) throw new AssertionError(actual+" != "+expected);
  }
  public static void main(String[] args) {
    NativeBatteryTransform t = new NativeBatteryTransform();
    View a = new View(); a.x=0.8f; a.y=0.9f; a.dy=7f;
    t.apply(a,1.25f,4f); eq(a.x,1f); eq(a.y,1.125f); eq(a.dy,19f);
    t.apply(a,1.25f,4f); eq(a.x,1f); eq(a.y,1.125f); eq(a.dy,19f);
    t.apply(a,0.5f,-2f); eq(a.x,0.4f); eq(a.y,0.45f); eq(a.dy,1f);
    t.restore(); eq(a.x,0.8f); eq(a.y,0.9f); eq(a.dy,7f);
    t.apply(a,1.2f,1f); a.x=1.4f; a.dy=20f; t.apply(a,1.2f,1f);
    eq(a.x,1.68f); eq(a.dy,23f); t.restore(); eq(a.x,1.4f); eq(a.dy,20f);
    t.apply(a,1.2f,1f); a.x=1.7f; a.dy=21f; t.restore();
    eq(a.x,1.7f); eq(a.dy,21f); eq(a.y,0.9f);
    View b = new View(); t.apply(a,1.1f,2f); t.apply(b,0.5f,-1f);
    eq(a.x,1.7f); eq(a.dy,21f); eq(b.x,0.5f); eq(b.dy,-3f);
    t.restore(); eq(b.x,1f); eq(b.dy,0f);
    System.out.println("NativeBatteryTransform: all scenarios passed");
  }
}
""",
}

with tempfile.TemporaryDirectory(prefix="c17-battery-test-") as tmp:
    root = Path(tmp)
    for name, text in SOURCES.items():
        target = root / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(text, encoding="utf-8", newline="\n")
    helper = ROOT / "source/java/local/c17/groupedheader/NativeBatteryTransform.java"
    command = [java_command("javac"), "-encoding", "UTF-8", "-d", str(root)]
    command += [str(root / name) for name in SOURCES] + [str(helper)]
    subprocess.run(command, check=True)
    subprocess.run([java_command("java"), "-cp", str(root),
                    "local.c17.groupedheader.NativeBatteryTransformTest"], check=True)
