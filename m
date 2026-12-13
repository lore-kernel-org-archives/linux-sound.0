Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145176;
	b=TaLnCbyILIgo2eGg7aIuMpKqTqEP4BjKjIhkxkLqXVKqfMrpsdsivK6uZOq6MA7n4kft
	 70PbNiS4Q6fJgVidjPxvklyALdt/MAtW4HKoy6zaIO7VDxUqrsJBPnoGQJHpLaeo+veok
	 Bsq0z9dElcSbzn3Jk1YG4tV2XZO/h/eNyoCAa9UdrQuZHJCmJZ2wC7BuYSjJ3bCfT5Wsh
	 1IeClXaT21u9NARHV/UisjuNarNic1p7gguHIwgZ+VYjEhWgxMguBe/JURWj5z+CERjSs
	 hA7d5p3lB9zMqak2XBP5G1yVQriZQFyYOy0nK3FQAAeRtg+GB4QrC9JLBZsWyEjgICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4CNZGsR10hKK4CKyPCNVUNA+4JhlbmQ5ejD7OlBTH8Y=;
	b=nAYlatgys7zMNvLjEP7jYEcqJbhM6CQxhAOcUWkmOH1eRA5+iD1RKrPHKRbwTAn828rH
	 y9y7nnPK8RedOOMx9lDQGD4EtjrCqti7eIAjgckQJSkjW3MckJO9jS7QArkt+LCecvww5
	 WDWEDXClQvvN6tSn8nI0UGDlAJlUoPj2+eU/Fq8UAsmsHl7o0hUMDyL44cbb2pyRuzjVx
	 lQv2wRIgrGor9Qx3WuxMOXvLZwy3J695+swxSIm3yCN6NZ8raJxirWZImEzQ6rQtleWv1
	 uTz4sBNBS8WgOXdensHBfinSmrixXPq3Bn9ltzicD558qk5cf+V8CY7JyBOWDdE7PYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5HaMtex;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB5D60A2607
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB5D60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5HaMtex
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38190551625so3474164eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145175; x=1797749975; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CNZGsR10hKK4CKyPCNVUNA+4JhlbmQ5ejD7OlBTH8Y=;
        b=G5HaMtexptMG7aC8RdEorhy2IWQrA4u1nlQRBBr1d+Wo8lDVNK8WaXwkCgYUou31jc
         uVNCBb1GqaRgMbUxaCnKqUXceTGEmE6dTyJ8+7SSq0gsmehetR8k8lDiDBMtOVsLBRxe
         5jJUFjWAm013FMu53x9/IGcG8tUTdMCg0uWmT84oUVWoph6AGZo/buZ/5iSUc948M6A5
         HrBZ1haZV5f1/0NCeZrKoxGHQSNI4lFBPzTwquXQQJ7ARbCGBAlBG1o3HkTORdUw6mAY
         U6iS9q09ISfIzu6ETudh0UClw4PYkGPixqRnf2xq3bEpcTDTO8ithMPSBnGsr/or3F4J
         jqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145175; x=1797749975;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CNZGsR10hKK4CKyPCNVUNA+4JhlbmQ5ejD7OlBTH8Y=;
        b=gLacT5R3Z7h/zbCfoGl5b0RAerwPu/ikX2KQq5k9a+ElgJWh2CBiN8i7N/Tp+4DDjO
         PCdf+x1wlClaA4PA+g7/zFwH4rbTTYcutkaP+cE5f8dDptqyxJ7zNtK8jwEncDxA66j3
         o6N7Smf7N7vaQ/jIWx4wIoIoAkHwTI6hrSgpCyrWCemojAWkocf/t6/PnZtcMdwtysVn
         Avp185BV53Js0z8qk9JEW7KlUDpHtIkskL02pg061mYBAgip5tdkKUkUoriJYlRzCLB0
         hKK1VhlJMMWalIMfJMP69sE66frCZ4htNFkoqvQFTQZdPeU4ZakPOQQwnkCJKQkCglky
         NJhQ==
X-Forwarded-Encrypted: i=1; AL+hErE2ONixul/HnDuYW+2958ZTTeKr5RBxBCXtdmW640XRwNovIASIpAwRdNnzC1YtX+68yG5/pfqDcEDxKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+FbbN5DEdeypNrgLgA9yWr+9ZTTtlhh57lQ8rIf7oCLp2npwA
	Sjbjm/I2EICCeSMSJuLQU70fQptD3ypcJxHdAguFRU6kjSEo4K2rAZYf
X-Gm-Gg: AZFdTZdeLwkpeNZZIkQdYDerIUBWNDhkGXw9YjyCKwgEDO9m4LUa+xZyfhCczefSKoU
	kaymrKIxwBrlZJrHbUqeFDBPyCzqdN0r00zQYDoGggFYXEhWe1KSBrkBBSir/B/IRjvccWEnTln
	SgNP0Bc812id7FISlVG+Wc4r/Bdqy2dECHaKAxL+KkfTH1Ns88eufUdLLBkdo6CFOZuB14BfO+d
	ONKCbQ3WV7fLN4zspkyzuWDXnec3CTCmg3UKH4XjehqwZbNEcpfhV5KIZYwFS3jc0HyEyMFscW9
	Ro9Cj4OmQCbFsgO5QHxQS85gHYE3zY9qjaWZlgjpRpoVT7xARJqAHexBelMeg+oLBUq5A8EKhvg
	amFSOZ3BTtM8mpHoS3QHC0pLH6JxRrDDD/Ikwj4NQ3x98Rj5oPtwIbJTHq2F6IwaahQ2N25yswE
	08wOo/XTNo1kZ8OSzb8oHFGgySqeKRxbx6sX0UR4ZETRjqmPOYXgmL1ICxnwoa5zFrxJIHTyk8Q
	tcTC/LnswWvAhsWDgdU7pLci3UXet0HRtrJx8vtj7bhmp0HE7LAUoKE7uVAeeX8m9UtQpxjIEb5
	0qrzrTtFKdqosspf52oeqrdpeJifRS7X46q5jPvUB0Ky/y44OdYXjoJASKTPehmCAoAMiKgfIVf
	g6NUkLWEJSiMacfgQSg==
X-Received: by 2002:a05:7300:6416:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389f648114cmr3819888eec.39.1797145175262;
        Sat, 12 Dec 2026 22:59:35 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:34 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:15 -0800
Subject: [PATCH v3 9/9] pinctrl: ep93xx: Pass parent fwnode via
 pinctrl_desc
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-9-17b2f02d030a@gmail.com>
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

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in ep93xx_pmx
(avoiding concurrent mutation of a shared static pinctrl_desc template
across probes) instead of mutating the registered auxiliary device.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index abafbbb8fd6a..d10af7c1b644 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -38,6 +38,7 @@ enum ep93xx_pinctrl_model {
 struct ep93xx_pmx {
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 	struct ep93xx_regmap_adev *aux_dev;
 	struct regmap *map;
 	enum ep93xx_pinctrl_model model;
@@ -1358,7 +1359,7 @@ static const struct pinmux_ops ep93xx_pmx_ops = {
 	.set_mux = ep93xx_pmx_set_mux,
 };
 
-static struct pinctrl_desc ep93xx_pmx_desc = {
+static const struct pinctrl_desc ep93xx_pmx_desc = {
 	.name = DRIVER_NAME,
 	.pctlops = &ep93xx_pctrl_ops,
 	.pmxops = &ep93xx_pmx_ops,
@@ -1381,29 +1382,30 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 	pmx->map = rdev->map;
 	pmx->aux_dev = rdev;
 	pmx->model = (enum ep93xx_pinctrl_model)(uintptr_t)id->driver_data;
+	pmx->pctl_desc = ep93xx_pmx_desc;
 	switch (pmx->model) {
 	case EP93XX_9301_PINCTRL:
-		ep93xx_pmx_desc.pins = ep9301_pins;
-		ep93xx_pmx_desc.npins = ARRAY_SIZE(ep9301_pins);
+		pmx->pctl_desc.pins = ep9301_pins;
+		pmx->pctl_desc.npins = ARRAY_SIZE(ep9301_pins);
 		dev_info(dev, "detected 9301/9302 chip variant\n");
 		break;
 	case EP93XX_9307_PINCTRL:
-		ep93xx_pmx_desc.pins = ep9307_pins;
-		ep93xx_pmx_desc.npins = ARRAY_SIZE(ep9307_pins);
+		pmx->pctl_desc.pins = ep9307_pins;
+		pmx->pctl_desc.npins = ARRAY_SIZE(ep9307_pins);
 		dev_info(dev, "detected 9307 chip variant\n");
 		break;
 	case EP93XX_9312_PINCTRL:
-		ep93xx_pmx_desc.pins = ep9312_pins;
-		ep93xx_pmx_desc.npins = ARRAY_SIZE(ep9312_pins);
+		pmx->pctl_desc.pins = ep9312_pins;
+		pmx->pctl_desc.npins = ARRAY_SIZE(ep9312_pins);
 		dev_info(dev, "detected 9312/9315 chip variant\n");
 		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
-	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	pmx->pctl_desc.fwnode = dev_fwnode(dev->parent);
+	pmx->pctl = devm_pinctrl_register(dev, &pmx->pctl_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");
 

-- 
2.56.1.987.g2ec0ab4260-goog

