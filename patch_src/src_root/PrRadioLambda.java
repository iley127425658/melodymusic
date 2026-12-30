public final class PrRadioLambda implements cd2 {
    private final boolean dark;

    public PrRadioLambda(boolean dark) {
        this.dark = dark;
    }

    @Override
    public Object d(Object a, Object b, Object c) {
        try {
            return aurabuyfix.PrivateRadioEntry.renderForItem(b, dark);
        } catch (Throwable ignored) {
            return null;
        }
    }
}
