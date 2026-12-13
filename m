Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145169;
	b=VZ215qbl+9OBuujolECVEUQjY5bmogQIBYv/WhY9/rQr06Vgvq6mZWYRM/Mr2nLuICFz
	 UxN60mpvEmdbX20QyHPJpY2oSM1EUpwbjnK0nP7Qt6tj/FjEh6MM828x3gdXQ8dNU4Ycj
	 PmkA04WDSgHCZ9t4n15POa5HufT3NuMnyGSBEHcZe1ZSc7LnXDAm7cdhCSn8Ymhrcs1zH
	 2ZRrbvJ9NRCC6MDGZnlBbOgAIGyXVKiMNDAGH0G7CTTpNCZKNAES4NQD/aCZS5qqqNwGy
	 yAzLar7/1I2Jz1Hn+ICJA99L4Xy1Bdbdg36Vx/ZXLj4mkGoPMyhuy0tLcEmyezYRjPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OdP+wcNmm+AZrRb41qclxjip7+gDnXkzvdnRQPjDf3U=;
	b=PGp0aTakUZaqsIYv7U9CRbRMA8iLIV7CIdmnsNPQfaCahI6nvzqNqivNHfIXeWIaGsly
	 2W1TNri+K5PKis73W3yna3DHUPgAprj0tHqNR0PzXe3TykZw4QO/kFQHiL/KAqso/5Swt
	 B1x8+4y3qQxD4+kntRDRcQIF2Jgam6NfGNcR8z4d8/f8rhpPVBCFMTi6aKZOjJy53pQp9
	 wnm2frPYdabzqGFG9zKVOrhyVozgbppEuTC5gn3h9vOSziGesoQiZqScJ9pQVf1WR5GK/
	 DnsCvVTVrR39fWvyCMe5nipkQAb/DCbwIMoaTPa5JQ+TULQ6wZz87TMQrc+kNgGc89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zaJZPm6K;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC6606A327
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFC6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zaJZPm6K
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4228141c88.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145168; x=1797749968; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdP+wcNmm+AZrRb41qclxjip7+gDnXkzvdnRQPjDf3U=;
        b=zaJZPm6KqK+X0yBoBsxJeIO4DZkoVFDhF5PlNskkSmvTPFBt5zw57fZsrM+RvbKaT3
         Hc1lUbtXhLoDX+YrkwjbfITZ97tHHzRjaK1lT/PqbeE+xmTZHz6arpDeeLYCgrEkhTVd
         LkqjozfwbTO/k+pqv/n0PJt4wsSREYbBomyVyvAO0MQMXWeNKXNifMVhgJlIHp61Vagm
         rS1em51mzp8n8ibN+EZCcrjk30BoIWlgConGXnqQHW7+V4X5S3sxghQrZ5Xw9ldXRb32
         9drHMg2rE2rpoalMWj03VHUPEHD6mhwcsB0i7IJpxHXR9IxZa71l3RQ/sCDUVjqbWLjK
         CSOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145168; x=1797749968;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdP+wcNmm+AZrRb41qclxjip7+gDnXkzvdnRQPjDf3U=;
        b=I7x9u8SxgDAxVOgwzORqEOhBkWYCjhTbjGhNXs7hJ7GuXmN7OBVAiUTlGyB5Fneuf9
         F0wWyM01M3hs2JvSxUecWXKgKDBgWvZKRBfzm5Xwe0PHTlkRHHrW+9gKFCq72uEc/M5E
         z0QvqOkf2o5mIg3YLS1AzkXX2qBdS3mlQgKnrSM6lREgCCbTosR0dJ9oYsgQlxIatGoj
         H7PkPO3FCzAi3Jm5cWeh7iFcgB0sTbTH/HZjTIQ+EOGpK8e3AKkluacwC0dN9PWakwy0
         dS3fnfqIFFzcb4sWk3wamJVsSBHbbB1Ni+5tUqO2WhPlTuLlv6yaEFcg3iS8lTlWWohA
         VYsw==
X-Forwarded-Encrypted: i=1; AL+hErGsjG8a1406qMddNEBTO+Su6+BDJ15AML3n3j5l4kT7V8uPrazrCMacgc18amKuuQX4n98Sz5n9l+gpaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGILyDN3kjUBNPYRGNYwt36k9RPwNUmqZxCTAaY/fWAxuL5V2UC
	MlQS105mDgHbomOyW+9o7rfCTwVWX4xt4Pblnq/m9PEqWo2oShBUHCfr
X-Gm-Gg: AZFdTZcQZn+E3FOAYOpVDxRixE8FEHRNQbwMARGS4ZCqyLMhyzd2Wemcz+D5PbjhyU5
	5KEydpSgMZE1ASi4wPwf//s4PXbI1wG6NK0v3AmVpjuaj4ygLLwa8O6qrhbgaczGhQW7yoNLqE3
	/MM/qEJwHNgGWiMGLzSAzoek4pbn/jGOTA9u5BvZ5xa//Xqvz2jJMftXpIv9p12rFyaFG5OKL1H
	CHYZN6HmdXhrDCcMiMxzZBaatq0+79iI7W5ZTjZknz74zRJNEwkiOGDsYFjM8qqHTtla2Cv7Nlx
	IWay10x5sRmoU1OwLsDLlbj691+yhoyBjpIbx0pHiDxOn9GNqAqXYh+x7OuNt6BAfIB8jcZDFcI
	0bDpms9RIyl+NKZJCYlcAyL3NXFkevnBTeHmPgirWMzyusVtUpdIgGNpcDC57Bngi4EsmFr19VL
	dWe5FlnMz0514pAZiZa1sZklCEC3p7xWA4/HSjBnS4M1CoX9yV//Z024gMy2ukix+nn9ixksGZo
	fEptAkisvEUDz85rMZ3Dk0D3z9TPQjLlLKZIhtDJTvcKuH3/AKjMTSTx0KcER22RzyzC0loNF9O
	I72VJKLepLBrKON9Z8iXViAUqQg2CKe1rTdIkegi5KbP2hjzsQAgclWOH7mbpQOBbBtgK17j7xn
	Q4zJDgbBM+GqAa6qeOM8=
X-Received: by 2002:a05:7300:7f9f:b0:386:ac97:f661 with SMTP id 5a478bee46e88-389fc9245dfmr3086485eec.9.1797145167986;
        Sat, 12 Dec 2026 22:59:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:27 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:10 -0800
Subject: [PATCH v3 4/9] pinctrl: madera: Fix firmware node reference count
 underflow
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-4-17b2f02d030a@gmail.com>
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

madera_pin_probe() attaches the parent MFD device's firmware node to the
child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in madera_pin_private
(avoiding concurrent mutation of a shared static pinctrl_desc template
across probes) instead of mutating the registered platform device.

Fixes: 218d72a77b0b ("pinctrl: madera: Add driver for Cirrus Logic Madera codecs")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 10 +++++-----
 drivers/pinctrl/cirrus/pinctrl-madera.h      |  3 +++
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 1d9481b17091..a161afff15ab 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -986,7 +986,7 @@ static const struct pinconf_ops madera_pin_conf_ops = {
 	.pin_config_group_set = madera_pin_conf_group_set,
 };
 
-static struct pinctrl_desc madera_pin_desc = {
+static const struct pinctrl_desc madera_pin_desc = {
 	.name = "madera-pinctrl",
 	.pins = madera_pins,
 	.pctlops = &madera_pin_group_ops,
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
 	if (!priv)
 		return -ENOMEM;
@@ -1048,10 +1046,12 @@ static int madera_pin_probe(struct platform_device *pdev)
 	if (!priv->chip)
 		return -ENODEV;
 
-	madera_pin_desc.npins = priv->chip->n_pins;
+	priv->pctl_desc = madera_pin_desc;
+	priv->pctl_desc.npins = priv->chip->n_pins;
+	priv->pctl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	ret = devm_pinctrl_register_and_init(&pdev->dev,
-					     &madera_pin_desc,
+					     &priv->pctl_desc,
 					     priv,
 					     &priv->pctl);
 	if (ret) {
diff --git a/drivers/pinctrl/cirrus/pinctrl-madera.h b/drivers/pinctrl/cirrus/pinctrl-madera.h
index c16a4dc19a2a..ce5e2f0aae51 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera.h
+++ b/drivers/pinctrl/cirrus/pinctrl-madera.h
@@ -8,6 +8,8 @@
 #ifndef PINCTRL_MADERA_H
 #define PINCTRL_MADERA_H
 
+#include <linux/pinctrl/pinctrl.h>
+
 struct madera_pin_groups {
 	const char *name;
 	const unsigned int *pins;
@@ -28,6 +30,7 @@ struct madera_pin_private {
 
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 };
 
 extern const struct madera_pin_chip cs47l15_pin_chip;

-- 
2.56.1.987.g2ec0ab4260-goog

