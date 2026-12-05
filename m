Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452774;
	b=WaJP2SWu9wW9eG8CeVGX+No3svxWh4CdLqGnGG88soDE8rGcd80m/agxi/hKlBatIhpe
	 p+K+YWQzqFTIuZgtg8Unu/cQhkbCaaMOSxqXF3TzrxkjsIkWWYzjuP0YUtBYzU8vXzdh3
	 p/XPlG7HNxcd2T0GQr4IkM0R0njeqwWhnf4TmzJ1xabvklFc9mTRxLc+dF1cEaY2SSnfu
	 /2NS5Cij4Ai/5ASkcdU5TNd/O+F4FkaN98iwCATQBYHK9w+E2EmoADREC4dahHPz89eJJ
	 FHGU5/epR/38dxoV78wCaMNBLbgxBCgBwR6ZSGDs6PliCIMNh1MEvJrVo42Q3xKrziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yUnHlvF/Y+xDb1raEM/LVIqaDXW8Tc5bWwfDDW6W3us=;
	b=4z91TroKcqRxV4OP6J4phaf/mEOSkb5xKuBZdkEkBh9ncQnjgsYjU0wI6P6XStcuj2YA
	 zGM9PoBH3spaJjOtSK7sg8l8yG1TnK5VwN1aBpKNLBnvXQNgVrVUSnLUM5zbVrxAf5dAa
	 lV1nLuQwnjDA0t8pE8NaqFUN7a2Q+bBV5EZzHT58G14eHa5zHSoALUM5e1wJXkwL+ca+k
	 V8bAcHmFAMO/6iTo4JO8ZHsSTh37H7uhP7ccyfIVLHBir9EKSCe55FBjDnq9T4N9AzdJI
	 GYf7gP1nIkP90PYYhOPPeqXDBOpf+ncbdC18mKD+LsSrxGKsvTCTSX5+jozS+NfY2dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQW1NxQM;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB18360A260A
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB18360A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQW1NxQM
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so3477510eec.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452773; x=1797057573; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUnHlvF/Y+xDb1raEM/LVIqaDXW8Tc5bWwfDDW6W3us=;
        b=cQW1NxQMjO++smiIgQilebuCzVfuhBstObot6/KObG9GCTxdBI+XhaTlw/8p8Hfs4h
         fpCk5oQrM0TrTnHvgHlmJnyyPp6pRSUmKLypWfc9g/RZTIqWU+M+zNguQ/jSPZK0Hl81
         s3Om/so8R6D/jtqex8X1wqzfBkzgTO9LVOV4JLINhzWCoVhq4S25qHJ/P2/c3OHzILs4
         xeSLAMpiU1/3RFMIVhAVSOdPTIILWm17jReeMohF1H+bo0iMsI+mCbSpcgRrZbBIJuTZ
         LYsDwhlf9CLsBL4xdSv0GMOA6tvobYNRU3ahucn1vNhIaNm2K4sJ7iGYxezxKrbxC/NW
         wRfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452773; x=1797057573;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUnHlvF/Y+xDb1raEM/LVIqaDXW8Tc5bWwfDDW6W3us=;
        b=yYaK+fXdwHhbEeztTttZNTXEXxpzEJWYDhtQNpwVAEoMePLLNz9bVntgPL+sRqTv6F
         YDIaYaC55ySd0K9ERHk/UkM+RGLUD0BB/yRnw6nO+dP/MqIyVYZ875V/9PAo37MdV21e
         DfFxhuQF8ZosrftxQ56u+uZMOjZWKD2rEyGJ0XT66HIzF0qQ0T/KrAJX1TUKZcdN8Es9
         5G8jFmuS5rDgIiySKEvNtInt56pJq0F2oLKZLkxUscM1W1y/p8sVfVgA0lWLMPXNfk1s
         keN1Bup8Om6Ti7Jr5b+FKNhKGTeYSocXpkT4WjYZEE/VUXdbluMx9bBY+gS0CTM515Ed
         UWZQ==
X-Forwarded-Encrypted: i=1; AL+hErHzRXrasoDVDZHhC95iybVD58f/qB5vUczfXum0pTh+xHAUnDeRkid7I76MUzer+OyiWUbUeoNbvk+uGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTwTwLy45E0PuQIjUAuE4ucApWbxr+U7ye1+Xx25QjLjao6q7S
	7hp80ucYwC3l2issxs2tL8qaaLrtAodkmZdOA60MGOhfdz1r2+LsCX70
X-Gm-Gg: AZFdTZfoXOGSJs+OSxYbPvfDGHKmQlw3IhzS3AEa3aa8+wYLpmGeexVXHr1QVikQPep
	XAtSsJupdgNoQToMV/4+llCgQBPd53XwZOsPKKQgXmIpolUZuzJ+7d1XSl0B9Pn89I/60D93WLT
	LTInVeuJ5uGP8TOi+B8xR9zu0jwXuFnRwrG99JFORO3002P4NUzU63+ISgeLTmYfGxT2YQg39Xv
	EooOpAeJxy81R2BX55Rc7GVzTpiOy+s3XCPJnNGX970JxpwE7wdPLaHlOj/EonDu6ezl8LP10WC
	TaXf2cgCRA6Nd4kPZbe1m6AYzXUw+whoy/9zWiO6RiwdnzmAZEI0kRwliQOq2zBbw/pqFxeT7u5
	EfDLKzAcxu+9DlHYTeivHCYotp3yrm/mm1qeuNiJqN24sbHH6h8YWS3ZoJM5pYtdCF757xd7sB2
	Lmsw38OBbvWgfQ+JrCj6fsKKZ2m5G/1ReIBm40JLCVZViVO76aiprRwFLJST4BSNPmYsDSJKDav
	V4EMINYhfnoYBXs7Qs5xxbi9RdfFVvpwmVjjsoKFZE/jys/8+aJuy/Q446BnGdp5ReYdlUqzqTM
	uWcmxgG2rm+3pS28ymgcBsIhmV7mw02rvAyQteKAMNJk0oR6okCW4I92KRlT6kJ6MXfNb/1MCOj
	9RY51jsjp4ZBeG38RNA==
X-Received: by 2002:a05:7300:8812:b0:385:5ea7:73f with SMTP id 5a478bee46e88-387520dc6demr4305060eec.7.1796452772944;
        Fri, 04 Dec 2026 22:39:32 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:32 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:38 -0800
Subject: [PATCH 10/12] pinctrl: cirrus: cs42l43: Fix firmware node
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-10-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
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
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-cs42l43.c | 36 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
index a1c839b35557..97754e028118 100644
--- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
+++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
@@ -16,6 +16,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/string_choices.h>
 
@@ -31,6 +32,7 @@
 
 struct cs42l43_pin {
 	struct gpio_chip gpio_chip;
+	struct pinctrl_desc pin_desc;
 
 	struct device *dev;
 	struct regmap *regmap;
@@ -530,9 +532,14 @@ static int cs42l43_gpio_add_pin_ranges(struct gpio_chip *chip)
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
 
 static int cs42l43_pin_probe(struct platform_device *pdev)
@@ -540,7 +547,6 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	struct cs42l43 *cs42l43 = dev_get_drvdata(pdev->dev.parent);
 	struct cs42l43_pin *priv;
 	struct pinctrl_dev *pctldev;
-	struct fwnode_handle *fwnode = dev_fwnode(cs42l43->dev);
 	int ret;
 
 	priv = devm_kzalloc_obj(&pdev->dev, *priv);
@@ -552,6 +558,8 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 
 	priv->shutters_locked = cs42l43->hw_lock;
 
+	priv->pin_desc = cs42l43_pin_desc;
+
 	priv->gpio_chip.request = gpiochip_generic_request;
 	priv->gpio_chip.free = gpiochip_generic_free;
 	priv->gpio_chip.direction_input = pinctrl_gpio_direction_input;
@@ -565,30 +573,16 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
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

