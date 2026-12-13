Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145174;
	b=0BdiY94Rr6o5BCWy2mLGektoNvwC+qKNXmS0Grq2njINZsjR3kIe8oTIgXpxzYyUSlgS
	 pNYzSTZIaQ8pABTnDNtR2bZiGLCvZsnnF79WPJywIqPjEEdMWcjzzQImvA35v32djkCyz
	 1nKHJ5Aw1pWOafCiKGeIhcy9gg3l9L5THrSgJSFpk3r6ScH3wLxPXl/pMJGQEVuhc+MYA
	 2oqP/QpzUajWSsUysGC2UUUH9SI39TtimV71Ud7NvI9X0fDCJ04h59b8aELgqRMG9VEzI
	 8zIdNZSdbyy84PrheFSy/sutgZn44lARHRlmY9F3cmxD6zKDmSWbnHzLbANqvTY8CrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
	b=xPE2Y72OnV5XbYFwVKdIW9iDXHb8xOkrSacBAEz+oqpKt3YXgxwjTy19zJWsAh2krxh3
	 QVxrH24824I7mDhHQbxM4gIflt3xpW9zev9MjW8XvyHFSfsM1WgAgvXQw2e0zr6k6w3gi
	 ltgZL714YKdHDx8lSj5lw+YbF0JVx9DNuRGop1Q9lOneNBJ8wE/zoebeyUv5YySv47vwu
	 lhkC+Rf4xp/kARIRqxwkYtNRU++MdheVK3tULV4nn2ZhYQRngz6rR7jfWRQBWHWWEGhHd
	 doEIWXURfTsi2uEeYwMuFKM/9eI/D5bBfPYeNkfBUTOC/crGuO+nvxPtlHlyGVN2JvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsWOPrq0;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4EF606A690
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4EF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsWOPrq0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so3607566eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145172; x=1797749972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=DsWOPrq0BWZTapvPMXfBzqOTufFRBrQSJa/wu0ur3vDOTeGzI+Sa2FY+WNwkTV30L8
         dnklgAQ1k78ONe/H3/PXhNVdE9wNQfYnkmXwGmK5LKIc/lOY4629sQ9YUjop3s32zcet
         NXX5JFi6RQiffW+MqDFz09B4MntlnPftI3BOUSf1QYsjjZT0spNY0wNzCTMPOpGFJ7Pe
         kkyJSR/nCSEloAU4nhEG1gQ8vmT7Q7O8OQmmyRfFx9CvblmwCi4pq6N3GTSiL6kED5Cg
         Hy5D9sAjqRScU/ya6C2WM4IlyaUShHFRNQXoNVrxtCucpzrZyxrhGYdXtQv8ZGITwjmC
         mWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145172; x=1797749972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=Bl1mP5o1QOISv2ZkbIbfP9j05LtvT1bizvbXHdoircEZaDTRL7cr4DImC9X8N6B+/V
         32Az5k7mPWIZ4IwXfeR8CYCXosbx/wBJ8t3NdEJ8HSObK6G72DTLTEFkNSD+xaILo464
         hhqDA7Dn1dYOn2hJWJvShz4oYrymT+JtXTCbTv2hun7fNQzmShR47L1wlmXNqAO+kQWM
         kNcWfDoRrtC63cLVXFvgK5s7zu+PgUb45fCpRQg1wo/jM61mocpGYqTroJ143jMqi78c
         n8i0AQEbAc6O5JqTs1v2QHp3NcljT4HUo6OTuDXogY8haklsiA+gpXhp0fCfQQ8GqMnI
         pe0w==
X-Forwarded-Encrypted: i=1; AL+hErEPMFIv41MFmCmAkFmTdHiXkIh618Jxntavck5C7UQYtQ9CA1ArLv0mPHJQ81yTtDMrBjmCUVc3wEAccw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEniUb9tZCbMLNVRj4U3aTynkahQevsBdcFfqJASs+waCmJIL2h
	4iN2rCLURBE43wtPoErtv/DWtXWysIm6UXCtnCaBc+HGQPLVXe7drjAf
X-Gm-Gg: AZFdTZd0SnNb2psZ7fyT3CTTq/tcV8JA0Vk9nF7RXkXi4Q1vB8Czq6dSlN5Rpi6jV9F
	1W55Z1/hc2T7pE5jLRBD3u2U7VE/N3uTUZkt1nNKjU3ERdTyr7AVFwPuoWf+gSn0a569YE9T2SN
	TzVYQib3ub67/+TRVpyQ/cjDMBaUMU9YIFnkxWvKQn277pH64EUMDQ1pjDapXM2gP9GDf4LHa6X
	PloXH7eD4hCxwptrrc4ZhGw7MFbz+clHwfE/ODfGW8kUhVwEDMiyFicOlTCfLBHTaNA23ZwTT93
	rhRylwqrRwmRnhRGBNUi5/UJlRfwnuLBpXOr/zrqtD9yXQnUkTBDjhQp75fDk/KNDR8OEg+/NDA
	ftOKAi6jVzii126uqTVn+jHSECHmn7R0WEvATHjaKujg0FbGnA4xoHA9R54Sl6Y7/z8fNnH28WW
	4m3S4gkZ7jvZwzQgBqtbyuB7aKE4Mf4+MimqKmiXWn2pcMpvw9tFSb5v+5afFubZBVyd+odaxEF
	iHTmFdy4mtnrVBNfaIi8VaIrrEz7Rh/5htu0ex0atBf+3jPbtoKh2OeWM+WikowlIW/7WPDRNDO
	Bh8GZfzJL0zA6pbTReDE6yKJl63QYxJE1NchSMcgzdSD8JdDxEtIczc8QY07Nue/khxA2K9m7YG
	Cz3SI4h8Dh2BTEO6Egqc=
X-Received: by 2002:a05:7300:6d2c:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389fc9a0b7dmr3315192eec.39.1797145172413;
        Sat, 12 Dec 2026 22:59:32 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:31 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:13 -0800
Subject: [PATCH v3 7/9] pinctrl: cirrus: cs42l43: Fix firmware node
 reference count underflow
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-pinctrl-fwnode-fix-v3-7-17b2f02d030a@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

cs42l43_pin_probe() mishandles firmware node attachment and reference
counting across parent configurations. When an OF "pinctrl" child node
is present, commit 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in
cs42l43_pin_probe()") drops the child reference via devres while the
platform device still holds it, causing platform_device_release() to
put it a second time (with a use-after-free in device_del() or
platform_device_release() if a dynamic OF node was freed early, while
unbinding without deleting the device leaves child->dev set). When an
OF parent lacks the optional "pinctrl" child node, that same commit
unintentionally falls back to attaching the parent codec node instead of
leaving the node unset as introduced by commit d5282a539297 ("pinctrl:
cs42l43: Add support for the cs42l43"). For non-OF parents,
device_set_node() attaches the parent MFD device's firmware node without
taking a reference, causing platform_device_release() to underflow its
reference count and prematurely tear down any attached software node.

Drop device_set_node() and supply the parent device's (or OF "pinctrl"
child's) firmware node via a per-instance pinctrl_desc.fwnode and
gpio_chip.fwnode instead. Look up only the "pinctrl" child node on OF
parents, leaving both fields NULL when it is absent, and release the
probe's firmware node reference when cs42l43_pin_probe() returns instead
of via devres, because pinctrl core and gpiolib (with the companion
gpiolib reference-counting fix) each hold their own reference. Because
pinctrl is registered before gpiochip, devres LIFO teardown also keeps
the node referenced through gpiochip_remove(). Also drop the manual
fwnode->dev assignment so gdev->dev (registered with gpio_chip.fwnode)
manages fw_devlink ownership and clears fwnode->dev on unbind without
violating fw_devlink invariants.

Fixes: d5282a539297 ("pinctrl: cs42l43: Add support for the cs42l43")
Fixes: 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in cs42l43_pin_probe()")
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-cs42l43.c | 36 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
index c54804262587..4d9bfcd1362b 100644
--- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
+++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
@@ -20,6 +20,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/string_choices.h>
 
@@ -41,6 +42,7 @@ struct cs42l43_mute_led {
 
 struct cs42l43_pin {
 	struct gpio_chip gpio_chip;
+	struct pinctrl_desc pin_desc;
 
 	struct cs42l43_mute_led spk_mute_led;
 	struct cs42l43_mute_led mic_mute_led;
@@ -543,9 +545,14 @@ static int cs42l43_gpio_add_pin_ranges(struct gpio_chip *chip)
 	return ret;
 }
 
-static void cs42l43_fwnode_put(void *data)
+static struct fwnode_handle *cs42l43_pin_get_fwnode(struct device *parent)
 {
-	fwnode_handle_put(data);
+	struct fwnode_handle *fwnode = dev_fwnode(parent);
+
+	if (is_of_node(fwnode))
+		return fwnode_get_named_child_node(fwnode, "pinctrl");
+
+	return fwnode_handle_get(fwnode);
 }
 
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
@@ -696,7 +703,6 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	struct cs42l43 *cs42l43 = dev_get_drvdata(pdev->dev.parent);
 	struct cs42l43_pin *priv;
 	struct pinctrl_dev *pctldev;
-	struct fwnode_handle *fwnode = dev_fwnode(cs42l43->dev);
 	int ret;
 
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
@@ -708,6 +714,8 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 
 	priv->shutters_locked = cs42l43->hw_lock;
 
+	priv->pin_desc = cs42l43_pin_desc;
+
 	priv->gpio_chip.request = gpiochip_generic_request;
 	priv->gpio_chip.free = gpiochip_generic_free;
 	priv->gpio_chip.direction_input = pinctrl_gpio_direction_input;
@@ -721,30 +729,16 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	priv->gpio_chip.base = -1;
 	priv->gpio_chip.ngpio = CS42L43_NUM_GPIOS;
 
-	if (is_of_node(fwnode)) {
-		struct fwnode_handle *child;
-
-		child = fwnode_get_named_child_node(fwnode, "pinctrl");
-		if (child) {
-			ret = devm_add_action_or_reset(&pdev->dev,
-				cs42l43_fwnode_put, child);
-			if (ret)
-				return ret;
-
-			if (!child->dev)
-				child->dev = priv->dev;
-			fwnode = child;
-		}
-	}
+	struct fwnode_handle *fwnode __free(fwnode_handle) =
+		cs42l43_pin_get_fwnode(cs42l43->dev);
 
+	priv->pin_desc.fwnode = fwnode;
 	priv->gpio_chip.fwnode = fwnode;
 
-	device_set_node(priv->dev, fwnode);
-
 	devm_pm_runtime_enable(priv->dev);
 	pm_runtime_idle(priv->dev);
 
-	pctldev = devm_pinctrl_register(priv->dev, &cs42l43_pin_desc, priv);
+	pctldev = devm_pinctrl_register(priv->dev, &priv->pin_desc, priv);
 	if (IS_ERR(pctldev))
 		return dev_err_probe(priv->dev, PTR_ERR(pctldev),
 				     "Failed to register pinctrl\n");

-- 
2.56.1.987.g2ec0ab4260-goog

