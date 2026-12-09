Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797864;
	b=2RQySx+C1JVIJGa/NTH4KLjw6MWUoAdPusVRngZ3qmIQyan6FqAzVQ1L7AAv0LftW7ww
	 nzI4qxLzBYiftJwV6lMmaBasoSgbLsOi2ipZOJ8UVZ3a7Mc30nu02YQ311JtVXYKi61Od
	 3WdXh59ujwXrptOTvKPBnjv3UxspgYE2BtwZP0ydUCpOA9myDHByQwYr7upRk6yH137YL
	 urOR7UDHGPqWsOfkVAcKS4GOzBOUgTu4pI3X1jtXtSg0we0Fc01mLyY+fnLcHxXYnTeK7
	 v9XJiGmjouNcYY1nhhzRUmOvk/NR1uSu1DW/aOcV3mLYqI5H1kA/AfXhzPszFrDfX4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XT2dwpJxfkTiS8X31vYn24APrl7mmhhn4OQR9e6NFpk=;
	b=cTNkPgAQFGOZd6RdhKXrq0y48/1kGKwPVvjmWAugml5/awOR9oyUrv/PLANPCaIM74YN
	 vwLCo3igy+9Fl97/YPl8WpCxA2+FjhEflAWk2F5D/5PHFOhIoi9bvKdl74ih4Tx2Rkcs4
	 KUsNVYqbxrlAdU2is4+r0pJhgikVt+JEo+dLa0Swz75FzXq16CDnHmAvstSbSSI4bdW+k
	 XJ4QWWWoI5wVa/iqRFruMu9yIF6KRmJKbKjljEd020Qy6zdiEBh24tW4kcUB8qXmTF4ic
	 DGlAu29CUCkFhkMRXSblM/OxmGIwGNr8XdZY2TuSNumS5cO4gtfHbmqnQyHd3W4gHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=odzHxbmi;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C9E606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 06:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=odzHxbmi
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id E927C3FB5F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 06:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796797860;
	bh=XT2dwpJxfkTiS8X31vYn24APrl7mmhhn4OQR9e6NFpk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=odzHxbmixHnho8gS5sCB+4CidNc6dbO14dV/YI/wzxWlRth++6zqZnB9cDR4ejYMk
	 eJrzLxzEBZoSxeRzwqnJDG5yVydowPtfkq1TCULT3nqMM26QFJd7o5BuQZk6JvRFOC
	 3YDgI3eStxIT7mZpNHZru+iPAK/uAnwNokoB+8/5Wrz5IDp5Lszwn9JZUDrCgjDXJh
	 GMIu19IYTjUYYji4oAj4ullQ/uAdXn7sYgK65e7c+W8Xmj7VhqIash8oD0rA1IgIjk
	 2UDN6yxk7rvip27lceoE11qUisEXqwO2KD4xH/D9dtWvpydvp4kBvCiddbRLghkSUw
	 j3tKwPYE/AdkVA98kXxoUvv5bIA6epbMoZTeNY7x+d0O9iJ9dSZiOSUztA1CmFjqyQ
	 3l8w2X4uzDOyn3+APHAtQq9JlBQOjinKJ5F0VRh9MLup/7b+SeaDmV9CPkk+sxCbDQ
	 zZD7yrdIVH1fq30PgEC/MCezqNCYugq35FMghOwSqEGXz0XuxHQbLZf17zJ7w7STcB
	 u8zA5j2fpOj7nKKb2kr/s0+hQ8VtOZAcaWhjealfr52rCMWgCasNQlBr1ttTwdVQGx
	 OPYTA0X3tAFMbvlYzFR+WQWA5LQ+OeLnfYITmZtFXXNGguDDewsRob/I2oSGqvxEyu
	 CD+CpYiH+tIwcwW8D5MMGRWU=
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so454188b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 22:30:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797858; x=1797402658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XT2dwpJxfkTiS8X31vYn24APrl7mmhhn4OQR9e6NFpk=;
        b=RJMcwEwCf9XuKuR8/bSc4CgzoZxbNLF7D1yW1DtOIP0ZCyDIF4dzOk79hAPsDfmurE
         AoJ73MuO1NTVi6Fo7jadk100scvt3K6YY8b9xGcUrkcnUv7S3cEraAfwEbwWxWQjB81y
         7L3EHjDSM/SOTpHfw8XwN6UqvpdLynmBHMaliDOHoBOUiFR2kW5Cb7ooTYfyLgWpbv5C
         W/urYrmxVpc+t0KGeAz20UmtAZQvW3KIdZ/VEe7D+coECvjUskj4H83TQC9ZFYj/vXn7
         MwLufnEvIT2/NUleAstzaTPXQLfKYUkvGmz3PvEWVmRijMAht4JikV4i33Hi1PNS22rs
         tr3w==
X-Gm-Message-State: AB4q+uGZ5B5syBfNtYDlc4yyuI8aJxAg6yxI2nZxspx5mH0kps0jtb9D
	MYY4f68bHSXCKgHMgX+Tqn6x45VXGyG77mrJL3xRWthr4j2iAgqWJJVGjGrUKQY53l8EjNL9sdl
	thhy3i8rFmrR8scR9VmMkpZHfOKz6uZH40XdEaMfXPWwWEVMLZ9ZhSLRpprLzhvf0p+CxrZCAGk
	zesTm/
X-Gm-Gg: AZFdTZdRvq816wTKfvSKQ1iEpzOSTV5YducdxMtDc653y26FWBu/nY/KaUtSqAdIqLI
	6Ab9hICdSHAF/H+nfXQRquxRRLH1C5so13S64f4AADplgfaWsZiojQgpn5FNXyMq23g8m4vkrjF
	ltC6TdMLhvvft8pG8JczdsHNXSBEaoIeuad7480nuM7hQQDiPre1lX9hFd8yr458EehrO5rAaik
	xWjuciFJ1z4VG2J60dpIkjPvf+bKU2Dwa1ddCT3PCRxcKKiHXW3vX6xMkcfUEeinDLdnQpbGPMC
	FkTVwYGYX9l8unioLD+qh0CU1PGB2y0OMWvPisOoqftJ/Nzrj8wmnEbXVYmE0Zr4rSFfh0HKfXz
	26vNMrjs97vMFIX51IXRF7/XPscUzUJ0KgYKwrc3Iwcxx59jeygHdv1rgr4dArlWKKLUsQ4VYWC
	QoJ0IFtCb/Qakatf4IgH1EW1nd+3eirQZpg81Aqi+Ub6AIDNq47k8=
X-Received: by 2002:a05:6a00:1caa:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8e4fcb5cedbmr1854690b3a.59.1796797857940;
        Tue, 08 Dec 2026 22:30:57 -0800 (PST)
X-Received: by 2002:a05:6a00:1caa:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8e4fcb5cedbmr1854675b3a.59.1796797857553;
        Tue, 08 Dec 2026 22:30:57 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc37f5aasm988952b3a.40.2026.12.08.22.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:30:57 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: oder_chiou@realtek.com,
	broonie@kernel.org,
	perex@perex.cz,
	linusw@kernel.org,
	brgl@kernel.org
Cc: linux-sound@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Wed,  9 Dec 2026 14:30:49 +0800
Message-ID: <20261209063049.4165404-1-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some laptops wire the mute and mic mute LEDs to GPIO3 and GPIO4 of the
RT712. The codec already exports these pins as a gpiochip, but nothing
registers LED class devices for them.

Read the board specific LED configuration from the SDCA function
expansion node (mipi-sdca-function-expansion-subproperties) of the
codec. The DisCo and SDCA tables describe the codec functions but
cannot express this board wiring, so it comes from ACPI _DSD (or DT)
vendor properties:

  realtek,speaker-mute-led-pin  RT712 GPIO number (3 or 4)
  realtek,mic-mute-led-pin      RT712 GPIO number (3 or 4)
  realtek,led-active-low        optional, the LEDs are lit by driving
                                the GPIO low

Register a "platform::mute" and a "platform::micmute" LED class device
with the audio-mute and audio-micmute default triggers. The ALSA
control LED layer (snd-ctl-led) drives these triggers when a mixer
control with the SPK_LED/MIC_LED access flag changes state; the flag
is set by the SOF topology (led_ctl tokens) or by attaching a control
through the ctl-led sysfs interface.

An LED is only registered when its property is present, so machines
that do not describe these LEDs are not affected. A failure to register
an LED does not fail the codec probe.

The LEDs access the GPIOs through the codec's own GPIO handlers. The
brightness requested before the codec is initialized is remembered and
applied once the hardware initialization is done; it is re-applied
whenever the codec re-initializes after a link detach, which also
restores the LED state after suspend/resume.

Select SND_CTL_LED for the audio triggers, imply LEDS_CLASS, and only
build the LED support when the LED class is reachable.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
 sound/soc/codecs/Kconfig      |   2 +
 sound/soc/codecs/rt712-sdca.c | 146 +++++++++++++++++++++++++++++++++-
 sound/soc/codecs/rt712-sdca.h |  14 ++++
 3 files changed, 158 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 6239de3afa5a..695f54ba6a78 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -1991,6 +1991,8 @@ config SND_SOC_RT711_SDCA_SDW
 config SND_SOC_RT712_SDCA_SDW
 	tristate "Realtek RT712 SDCA Codec - SDW"
 	depends on SOUNDWIRE
+	imply LEDS_CLASS
+	select SND_CTL_LED
 	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
 
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d15b1563b9ca..f7a107340292 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -14,9 +14,11 @@
 #include <sound/initval.h>
 #include <sound/jack.h>
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/sdca.h>
@@ -231,7 +233,7 @@ static const struct gpio_chip rt712_sdca_template_chip = {
 	.base = -1,
 };
 
-static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
+static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 {
 	int ret;
 
@@ -243,8 +245,141 @@ static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	ret = devm_gpiochip_add_data(&rt712->slave->dev, &rt712->gpio_chip, rt712);
 	if (ret != 0)
 		dev_err(&rt712->slave->dev, "Failed to add GPIOs: %d\n", ret);
+
+	return ret;
+}
+
+#if IS_REACHABLE(CONFIG_LEDS_CLASS)
+static int rt712_sdca_led_set(struct led_classdev *cdev, enum led_brightness brightness)
+{
+	struct rt712_sdca_led *led = container_of(cdev, struct rt712_sdca_led, cdev);
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	int ret;
+
+	/* Remember the request to replay it after codec (re-)initialization */
+	led->brightness = brightness;
+
+	/* The brightness is applied once the codec is initialized */
+	if (!rt712->hw_init)
+		return 0;
+
+	ret = rt712_sdca_gpio_request(&rt712->gpio_chip, led->offset);
+	if (ret)
+		return ret;
+
+	return rt712_sdca_gpio_direction_out(&rt712->gpio_chip, led->offset,
+					     (!!brightness) ^ led->active_low);
+}
+
+static int rt712_sdca_led_register(struct rt712_sdca_priv *rt712, struct rt712_sdca_led *led,
+				   struct fwnode_handle *fwnode, const char *prop,
+				   const char *label, const char *trigger, bool active_low)
+{
+	struct device *dev = &rt712->slave->dev;
+	struct led_init_data init_data = {
+		.devicename = "platform",
+		.default_label = label,
+	};
+	u32 pin;
+	int ret;
+
+	ret = fwnode_property_read_u32(fwnode, prop, &pin);
+	if (ret)
+		return ret;
+
+	if (pin < RT712_GPIO_FIRST_PIN || pin - RT712_GPIO_FIRST_PIN >= rt712->gpio_chip.ngpio)
+		return dev_err_probe(dev, -EINVAL, "%s: unsupported GPIO %u\n", prop, pin);
+
+	led->rt712 = rt712;
+	led->offset = pin - RT712_GPIO_FIRST_PIN;
+	led->active_low = active_low;
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_set_blocking = rt712_sdca_led_set;
+	led->cdev.default_trigger = trigger;
+
+	ret = devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
+	if (ret)
+		led->rt712 = NULL;
+
+	return ret;
+}
+
+/* Look for the LED GPIOs in the SDCA function expansion node */
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+	struct device *dev = &rt712->slave->dev;
+	bool mute_done = false, micmute_done = false;
+	bool active_low;
+	int ret;
+
+	device_for_each_child_node_scoped(dev, function) {
+		struct fwnode_handle *ext __free(fwnode_handle) =
+			fwnode_get_named_child_node(function,
+						    "mipi-sdca-function-expansion-subproperties");
+		if (!ext)
+			continue;
+
+		active_low = fwnode_property_read_bool(ext, "realtek,led-active-low");
+
+		if (!mute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->mute_led, ext,
+						      "realtek,speaker-mute-led-pin",
+						      ":" LED_FUNCTION_MUTE, "audio-mute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register speaker mute LED: %d\n",
+						ret);
+				mute_done = true;
+			}
+		}
+
+		if (!micmute_done) {
+			ret = rt712_sdca_led_register(rt712, &rt712->micmute_led, ext,
+						      "realtek,mic-mute-led-pin",
+						      ":" LED_FUNCTION_MICMUTE, "audio-micmute",
+						      active_low);
+			if (ret != -ENOENT) {
+				if (ret)
+					dev_err(dev, "Failed to register mic mute LED: %d\n",
+						ret);
+				micmute_done = true;
+			}
+		}
+
+		if (mute_done && micmute_done)
+			break;
+	}
 }
 
+static void rt712_sdca_led_apply(struct rt712_sdca_led *led)
+{
+	struct rt712_sdca_priv *rt712 = led->rt712;
+	int ret;
+
+	if (!rt712)
+		return;
+
+	ret = rt712_sdca_led_set(&led->cdev, led->brightness);
+	if (ret)
+		dev_err(&rt712->slave->dev, "Failed to apply LED state: %d\n", ret);
+}
+
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+	rt712_sdca_led_apply(&rt712->mute_led);
+	rt712_sdca_led_apply(&rt712->micmute_led);
+}
+#else
+static void rt712_sdca_leds_init(struct rt712_sdca_priv *rt712)
+{
+}
+
+static void rt712_sdca_leds_apply(struct rt712_sdca_priv *rt712)
+{
+}
+#endif
+
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
 {
 	unsigned int val, loop_rc = 0, loop_dc = 0;
@@ -1870,9 +2005,9 @@ int rt712_sdca_init(struct device *dev, struct regmap *regmap,
 	INIT_DELAYED_WORK(&rt712->jack_detect_work, rt712_sdca_jack_detect_handler);
 	INIT_DELAYED_WORK(&rt712->jack_btn_check_work, rt712_sdca_btn_check_handler);
 
-	/* initialize GPIOs */
-	if (IS_ENABLED(CONFIG_GPIOLIB))
-		rt712_sdca_gpio_init(rt712);
+	/* initialize GPIOs and the LEDs wired to them */
+	if (IS_ENABLED(CONFIG_GPIOLIB) && !rt712_sdca_gpio_init(rt712))
+		rt712_sdca_leds_init(rt712);
 
 	/*
 	 * Mark hw_init to false
@@ -2148,6 +2283,9 @@ int rt712_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	/* Mark Slave initialization complete */
 	rt712->hw_init = true;
 
+	if (IS_ENABLED(CONFIG_GPIOLIB))
+		rt712_sdca_leds_apply(rt712);
+
 	dev_dbg(&slave->dev, "%s hw_init complete\n", __func__);
 
 suspend:
diff --git a/sound/soc/codecs/rt712-sdca.h b/sound/soc/codecs/rt712-sdca.h
index 80c50bf2dc90..bfd83aa05e1c 100644
--- a/sound/soc/codecs/rt712-sdca.h
+++ b/sound/soc/codecs/rt712-sdca.h
@@ -15,6 +15,17 @@
 #include <sound/soc.h>
 #include <linux/workqueue.h>
 #include <linux/gpio/driver.h>
+#include <linux/leds.h>
+
+struct rt712_sdca_priv;
+
+struct rt712_sdca_led {
+	struct led_classdev cdev;
+	struct rt712_sdca_priv *rt712;
+	unsigned int offset;
+	enum led_brightness brightness;
+	bool active_low;
+};
 
 struct  rt712_sdca_priv {
 	struct regmap *regmap;
@@ -48,6 +59,8 @@ struct  rt712_sdca_priv {
 	bool fu05_mixer_r_mute;
 	struct gpio_chip gpio_chip;
 	struct mutex gc_lock;
+	struct rt712_sdca_led mute_led;
+	struct rt712_sdca_led micmute_led;
 };
 
 struct rt712_dmic_kctrl_priv {
@@ -117,6 +130,7 @@ struct rt712_dmic_kctrl_priv {
 #define RT712_HDA_LEGACY_MUX_CTL0			0x00
 #define RT712_HDA_LEGACY_CONFIG_CTL0			0x06
 #define RT712_HDA_LEGACY_RESET_CTL			0x08
+#define RT712_GPIO_FIRST_PIN				3
 #define RT712_HDA_GPIO_EN_CTL				0x09
 #define RT712_HDA_GPIO_DIRECTION_CTL			0x0a
 #define RT712_HDA_GPIO_SET_CTL				0x0b
-- 
2.43.0

