
import UIKit

final class ViewController: UIViewController {

    private let blue = UIColor(
        red: 0.00,
        green: 0.48,
        blue: 0.94,
        alpha: 1.0
    )

    private let background = UIColor(
        red: 0.96,
        green: 0.97,
        blue: 0.98,
        alpha: 1.0
    )

    private let deviceInfo = DeviceInfo.detect()

    private let header = UIView()
    private let devicePanel = UIView()

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let deviceLabel = UILabel()
    private let versionLabel = UILabel()
    private let architectureLabel = UILabel()
    private let statusLabel = UILabel()
    private let jailbreakButton = UIButton(type: .custom)
    private let footerLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = background

        buildHeader()
        buildDevicePanel()
        buildJailbreakButton()
        buildFooter()

        updateDeviceInformation()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        let width = view.bounds.width

        header.frame = CGRect(
            x: 0,
            y: 0,
            width: width,
            height: 190
        )

        devicePanel.frame = CGRect(
            x: 18,
            y: 211,
            width: width - 36,
            height: 177
        )

        jailbreakButton.frame = CGRect(
            x: 18,
            y: 411,
            width: width - 36,
            height: 52
        )

        footerLabel.frame = CGRect(
            x: 20,
            y: 477,
            width: width - 40,
            height: 35
        )
    }

    private func buildHeader() {

        header.backgroundColor = blue
        view.addSubview(header)

        titleLabel.frame = CGRect(
            x: 25,
            y: 49,
            width: view.bounds.width - 50,
            height: 55
        )

        titleLabel.text = "thirtytw0"
        titleLabel.font = UIFont(
            name: "HelveticaNeue-UltraLight",
            size: 42
        )
        titleLabel.textColor = .white

        header.addSubview(titleLabel)

        subtitleLabel.frame = CGRect(
            x: 29,
            y: 108,
            width: view.bounds.width - 58,
            height: 20
        )

        subtitleLabel.text = "UNTETHERED JAILBREAK"
        subtitleLabel.font = UIFont(
            name: "HelveticaNeue-Light",
            size: 12
        )
        subtitleLabel.textColor = UIColor.white.withAlphaComponent(0.85)

        header.addSubview(subtitleLabel)
    }

    private func buildDevicePanel() {

        devicePanel.backgroundColor = .white
        devicePanel.layer.cornerRadius = 4
        devicePanel.layer.borderWidth = 0.5
        devicePanel.layer.borderColor = UIColor(
            white: 0.84,
            alpha: 1
        ).cgColor

        view.addSubview(devicePanel)

        deviceLabel = makeLabel(
            text: "Detecting device...",
            size: 20,
            font: "HelveticaNeue-Light"
        )

        versionLabel = makeLabel(
            text: "iOS",
            size: 15,
            font: "HelveticaNeue-Light"
        )

        architectureLabel = makeLabel(
            text: "Architecture",
            size: 15,
            font: "HelveticaNeue-Light"
        )

        statusLabel = makeLabel(
            text: "Checking compatibility...",
            size: 13,
            font: "HelveticaNeue-Light"
        )

        deviceLabel.frame = CGRect(
            x: 17,
            y: 15,
            width: devicePanel.bounds.width - 34,
            height: 28
        )

        versionLabel.frame = CGRect(
            x: 17,
            y: 53,
            width: devicePanel.bounds.width - 34,
            height: 23
        )

        architectureLabel.frame = CGRect(
            x: 17,
            y: 88,
            width: devicePanel.bounds.width - 34,
            height: 23
        )

        statusLabel.frame = CGRect(
            x: 17,
            y: 132,
            width: devicePanel.bounds.width - 34,
            height: 23
        )

        devicePanel.addSubview(deviceLabel)
        devicePanel.addSubview(versionLabel)
        devicePanel.addSubview(architectureLabel)
        devicePanel.addSubview(statusLabel)

        let separator = UIView(
            frame: CGRect(
                x: 17,
                y: 120,
                width: devicePanel.bounds.width - 34,
                height: 0.5
            )
        )

        separator.backgroundColor = UIColor(
            white: 0.88,
            alpha: 1
        )

        devicePanel.addSubview(separator)
    }

    private func buildJailbreakButton() {

        jailbreakButton.backgroundColor = blue
        jailbreakButton.layer.cornerRadius = 4

        jailbreakButton.setTitle(
            "Jailbreak",
            for: .normal
        )

        jailbreakButton.setTitleColor(
            .white,
            for: .normal
        )

        jailbreakButton.titleLabel?.font = UIFont(
            name: "HelveticaNeue-Light",
            size: 19
        )

        jailbreakButton.alpha = 0.45
        jailbreakButton.isEnabled = false

        jailbreakButton.addTarget(
            self,
            action: #selector(jailbreakPressed),
            for: .touchUpInside
        )

        view.addSubview(jailbreakButton)
    }

    private func buildFooter() {

        footerLabel.text = "thirtytw0  •  32-bit project"
        footerLabel.textAlignment = .center
        footerLabel.textColor = UIColor(
            white: 0.55,
            alpha: 1
        )

        footerLabel.font = UIFont(
            name: "HelveticaNeue-UltraLight",
            size: 13
        )

        view.addSubview(footerLabel)
    }

    private func makeLabel(
        text: String,
        size: CGFloat,
        font: String
    ) -> UILabel {

        let label = UILabel()

        label.text = text
        label.font = UIFont(
            name: font,
            size: size
        )

        label.textColor = UIColor(
            red: 0.20,
            green: 0.22,
            blue: 0.25,
            alpha: 1
        )

        label.numberOfLines = 1

        return label
    }

    private func updateDeviceInformation() {

        deviceLabel.text = deviceInfo.name

        versionLabel.text = "iOS \(deviceInfo.version)"

        architectureLabel.text =
            "Architecture: \(deviceInfo.architecture)"

        if deviceInfo.is64Bit {

            statusLabel.text = "UI TEST MODE — Jailbreak unavailable"
            statusLabel.textColor = blue

            jailbreakButton.setTitle(
                "UI Testing Only",
                for: .normal
            )

        } else if deviceInfo.isJailbreakTarget {

            statusLabel.text = "32-bit device detected"
            statusLabel.textColor = UIColor(
                red: 0.15,
                green: 0.62,
                blue: 0.38,
                alpha: 1
            )

            jailbreakButton.setTitle(
                "Backend unavailable",
                for: .normal
            )

        } else {

            statusLabel.text = "Unsupported device or firmware"
            statusLabel.textColor = .red

            jailbreakButton.setTitle(
                "Unsupported",
                for: .normal
            )
        }

        // Exploit execution remains disabled until a
        // validated backend and installation chain exist.
        jailbreakButton.isEnabled = false
        jailbreakButton.alpha = 0.45
    }

    @objc private func jailbreakPressed() {
        // Reserved for the validated jailbreak backend.
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
}
