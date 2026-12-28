import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.instruction.*;
import com.android.tools.smali.dexlib2.iface.reference.*;
import java.io.File;

/**
 * Inspect ConstString and invoke targets of specific method(s) in an APK or .dex file
 * using dexlib2 (no manual DEX offset math).
 *
 * Usage (run from project root with java 8+, classpath includes tools/apktool.jar):
 *   java -cp "tools/apktool.jar;tools/dexcheck_classes" DexMethodCheck <apkOrDex> <Lclass;> <methodName> [firstParamType]
 * Example:
 *   java -cp "tools/apktool.jar;tools/dexcheck_classes" DexMethodCheck mod23_20.apk Ln74; a Lml5;
 */
public class DexMethodCheck {
    public static void main(String[] args) throws Exception {
        if (args.length < 3) {
            System.err.println("Usage: DexMethodCheck <apkOrDex> <Lclass;> <methodName> [firstParamType]");
            System.exit(2);
        }
        File f = new File(args[0]);
        String clsFilter = args[1], nameFilter = args[2], param0 = args.length > 3 ? args[3] : null;
        MultiDexContainer<? extends DexFile> mc = DexFileFactory.loadDexContainer(f, Opcodes.forApi(35));
        for (String entryName : mc.getDexEntryNames()) {
            DexFile dex = mc.getEntry(entryName).getDexFile();
            for (ClassDef c : dex.getClasses()) {
                if (!c.getType().equals(clsFilter)) continue;
                for (Method m : c.getMethods()) {
                    if (!m.getName().equals(nameFilter)) continue;
                    if (param0 != null) {
                        if (m.getParameterTypes().isEmpty() || !m.getParameterTypes().get(0).equals(param0)) continue;
                    }
                    System.out.println("== " + entryName + " " + c.getType() + "->" + m.getName() + m.getParameterTypes() + " ==");
                    int idx = 0;
                    for (Instruction ins : m.getImplementation().getInstructions()) {
                        String loc = String.format("%05d", idx++);
                        if (ins instanceof ReferenceInstruction) {
                            Reference ref = ((ReferenceInstruction) ins).getReference();
                            if (ref instanceof StringReference) {
                                System.out.println("  " + loc + " " + ins.getOpcode() + " \"" + ((StringReference) ref).getString() + "\"");
                            } else if (ref instanceof MethodReference) {
                                MethodReference mr = (MethodReference) ref;
                                System.out.println("  " + loc + " " + ins.getOpcode() + " " + mr.getDefiningClass() + "->" + mr.getName() + mr.getParameterTypes() + mr.getReturnType());
                            } else if (ref instanceof FieldReference) {
                                FieldReference fr = (FieldReference) ref;
                                System.out.println("  " + loc + " " + ins.getOpcode() + " " + fr.getDefiningClass() + "->" + fr.getName() + ":" + fr.getType());
                            }
                        }
                    }
                }
            }
        }
    }
}
