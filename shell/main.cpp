#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <LayerShellQt/Window>

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    engine.loadFromModule("Dhruva.Shell", "Main");
    if (engine.rootObjects().isEmpty())
        return -1;

    auto *window = qobject_cast<QQuickWindow *>(engine.rootObjects().first());
    if (auto *layerWindow = LayerShellQt::Window::get(window)) {
        layerWindow->setAnchors(LayerShellQt::Window::Anchors(
            LayerShellQt::Window::AnchorTop |
            LayerShellQt::Window::AnchorLeft |
            LayerShellQt::Window::AnchorRight));
        layerWindow->setLayer(LayerShellQt::Window::LayerTop);
        layerWindow->setExclusiveZone(window->height());
        layerWindow->setKeyboardInteractivity(LayerShellQt::Window::KeyboardInteractivityNone);
    }

    window->show();
    return app.exec();
}
