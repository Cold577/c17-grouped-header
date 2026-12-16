package local.c17.groupedheader;

import android.view.View;

/** Applies the group adjustment while preserving the host view's own properties. */
final class NativeBatteryTransform {
    private View view;
    private float originalScaleX;
    private float originalScaleY;
    private float originalTranslationY;
    private float appliedScaleX;
    private float appliedScaleY;
    private float appliedTranslationY;

    void apply(View next, float groupScale, float offsetDp) {
        if (view != next) {
            restore();
            view = next;
            if (view == null) return;
            originalScaleX = appliedScaleX = view.getScaleX();
            originalScaleY = appliedScaleY = view.getScaleY();
            originalTranslationY = appliedTranslationY = view.getTranslationY();
        }
        if (view == null) return;

        // The host can animate these values while the panel is open. Adopt
        // externally changed values as the new baseline instead of erasing them.
        if (Float.compare(view.getScaleX(), appliedScaleX) != 0) originalScaleX = view.getScaleX();
        if (Float.compare(view.getScaleY(), appliedScaleY) != 0) originalScaleY = view.getScaleY();
        if (Float.compare(view.getTranslationY(), appliedTranslationY) != 0) {
            originalTranslationY = view.getTranslationY();
        }

        appliedScaleX = originalScaleX * groupScale;
        appliedScaleY = originalScaleY * groupScale;
        appliedTranslationY = originalTranslationY + offsetDp * view.getResources().getDisplayMetrics().density;
        if (Float.compare(view.getScaleX(), appliedScaleX) != 0) view.setScaleX(appliedScaleX);
        if (Float.compare(view.getScaleY(), appliedScaleY) != 0) view.setScaleY(appliedScaleY);
        if (Float.compare(view.getTranslationY(), appliedTranslationY) != 0) view.setTranslationY(appliedTranslationY);
    }

    void restore() {
        if (view == null) return;
        if (Float.compare(view.getScaleX(), appliedScaleX) == 0) view.setScaleX(originalScaleX);
        if (Float.compare(view.getScaleY(), appliedScaleY) == 0) view.setScaleY(originalScaleY);
        if (Float.compare(view.getTranslationY(), appliedTranslationY) == 0) view.setTranslationY(originalTranslationY);
        view = null;
    }
}
