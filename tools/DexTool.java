import java.io.File;
import com.android.tools.smali.baksmali.*;
import com.android.tools.smali.smali.*;
import com.android.tools.smali.dexlib2.*;

public class DexTool {
    public static void main(String[] args) throws Exception {
        boolean ok;
        if (args[0].equals("dis")) {
            ok = Baksmali.disassembleDexFile(
                DexFileFactory.loadDexFile(new File(args[1]), null),
                new File(args[2]),
                2,
                new BaksmaliOptions()
            );
        } else {
            var options = new SmaliOptions();
            options.outputDexFile = args[2];
            options.apiLevel = 33;
            options.jobs = 1;
            options.verboseErrors = true;
            ok = Smali.assemble(options, args[1]);
        }
        if (!ok) {
            System.exit(1);
        }
    }
}
