package aurabuyfix;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Home horizontal padding modifiers with cached reflection handles.
 */
public final class HomePad {
    private static final Float F16 = Float.valueOf(16.0f);
    private static final Float F0 = Float.valueOf(0.0f);
    private static final Integer I2 = Integer.valueOf(2);

    private static Method sB0Method;
    private static Constructor<?> sSecCtor;
    private static volatile Class<?> sZeroCls;
    private static volatile Constructor<?> sZeroCtor;
    private static volatile Field sZeroFB;
    private static volatile Field sZeroFD;

    private static Method b0Method() throws Exception {
        Method m = sB0Method;
        if (m == null) {
            Class<?> cls = Class.forName("ql7");
            Class<?> kf4 = Class.forName("kf4");
            m = cls.getMethod("b0", kf4, Float.TYPE, Float.TYPE, Integer.TYPE);
            sB0Method = m;
        }
        return m;
    }

    private HomePad() {
    }

    public static Object bannerRowMod(Object obj) {
        try {
            return b0Method().invoke(null, obj, F16, F0, I2);
        } catch (Throwable unused) {
            return obj;
        }
    }

    public static Object section() {
        try {
            Constructor<?> ctor = sSecCtor;
            if (ctor == null) {
                Class<?> cls = Class.forName("i35");
                ctor = cls.getConstructor(Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE);
                sSecCtor = ctor;
            }
            Object[] args = {F16, F0, F16, F0};
            return ctor.newInstance(args);
        } catch (Throwable unused) {
            return null;
        }
    }

    public static Object padMod(Object obj) {
        try {
            return b0Method().invoke(null, obj, F16, F0, I2);
        } catch (Throwable unused) {
            return obj;
        }
    }

    public static Object zeroHoriz(Object obj) {
        if (obj == null) {
            return null;
        }
        try {
            Class<?> cls = obj.getClass();
            Constructor<?> ctor = sZeroCtor;
            Field fb = sZeroFB;
            Field fd = sZeroFD;
            if (sZeroCls != cls || ctor == null || fb == null || fd == null) {
                ctor = cls.getConstructor(Float.TYPE, Float.TYPE, Float.TYPE, Float.TYPE);
                fb = cls.getField("b");
                fd = cls.getField("d");
                sZeroFB = fb;
                sZeroFD = fd;
                sZeroCtor = ctor;
                sZeroCls = cls;
            }
            float b = fb.getFloat(obj);
            float d = fd.getFloat(obj);
            Object[] args = {F0, Float.valueOf(b), F0, Float.valueOf(d)};
            return ctor.newInstance(args);
        } catch (Throwable unused) {
            return obj;
        }
    }
}
