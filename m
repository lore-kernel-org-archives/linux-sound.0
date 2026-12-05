Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452769;
	b=bpeA3d+7jtDAskP9mvbHPRhrS6qCOeKvT+0I56HHuOI7or+xKJjubF9vfzO/hVf9UleC
	 ozq7tbTDVpKefyZo+VTE16BHfJNQ5RpiLW2ntEIo6DgvKiMjk8EM540AnmM3teqOe5Fgj
	 VT/Is0mMr3N3vooAebDMmVSVgDLSGa+vo/Yi554jPfG6H+l9Xk3lnj9mFsWmHcDsoRxVz
	 r2p9BqnqIZu++L4WWZFxRysR0jDMwp5hbNd0dXD9CJSpc0ZEslfatwEwmISdc+KC6ez6A
	 rVHnNrIoRWsLygUd+HZxAYF7WMBoEG/3SE3K325wgiUGAXViY4jVH9RyaPbHqYpQ9Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
	b=A2qNpFowRtPbPvpaT+RKFoAEWeVD0BdULmSo5KjEV9TxwcVXneQ556ih1vreEOUhRvWX
	 izBU7H85jYAKwCpz6z5Om3CGWNjsp0zVx9JtmQ73G7mOmmWIa/BzAH7kTIWM0uG7q8P8V
	 pSMYblEfjWWJoxvl5NOcLZJ4VlbUdMXOBU8s723ADoCQiBm1vruFw1UJceC8YYcW4bNaM
	 NM+dNLVGDFpKK3EoIj3WlJxbJWvutMuGXFUKb9Zw0DKSC1DFtiw2Z92XFJHbnI2sHZeO5
	 ThdlDhu+37x0AObtnS3ZIM6GYFHYuURlX0oJRmY04Do3UwW0u6V5cblL17QheqYyydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHhSWT+g;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60B6606A339
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60B6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHhSWT+g
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38692f62b22so3442202eec.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452768; x=1797057568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
        b=EHhSWT+gDInjGwF4y2nFi9l2ve3u0uG17mEg/AHNw2ZAGsUP+wkiN7GcYuUMLKAYbv
         Srtwr1G9H2/hu9/+9oW5BxxalTwyXYRkVOxDcnfqZHsmMNoiDnuXrimedUSBluGh+Jxa
         z/B6GcPG1lY617DXyZQnjh3iuDFmH2Ige1qM0Tbpd+290GsZvSPYw5RFchx7IpBQhNjg
         GOEF7bAoGMwkX80rBOGkx4bliul3WDqmGKz+GzmimFGAwKKpb3qKEGrkTXEDAllMMUer
         pQ1nFTH/tcqGqNrGfWH26s0K6KckyMY855p3O54f6K+hTcP5yWK47MZoJqC5Y4JOIhLw
         bY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452768; x=1797057568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
        b=DoMdykWZ6DJe5ayeMXw+KWkkpYhj6kMOufMXR/G9NbKRPwXGON8Q+xU+gI5s3TCmMK
         4lxkm6p3GmsICAfNLVOpQ0ZKMs1e3CkPUA87dtBQgrkOqJgiEbnOZJF9Da149tHyp1mR
         QiZC3EldcloHrH8wp/CJ3YWXEI+RzAGVxBAfg2YFFRmpkqcprMnCNyxD8GUilpaiRg7Y
         +Q+7kurgk5PVpRuRZzcG4B1BcSlp8N3Pf0sw1vHMo8VkTm9cnFuHUmlnnqh3v8uPjzr2
         E9WleZE/St/8yUqfnKjXDIyRxsutGk9U9emLJF+D1u8HPtk327hjFLVf0mbVm/80ThmL
         cQWA==
X-Forwarded-Encrypted: i=1; AL+hErG8X5h5fcPPWpkyT7V2LKBice4i7Jv7nQkYbRmt9l40qNhZA3LeoMM/AbaYjP1Mjcp8oKMS3WAoG3BNrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfyctg3HlrzHemhQ8wJYTbFeXhQfNPVadptd5UQOWo+8VQwV8A
	euCbnuWHhVMZk52VY9HGNB/RYnPh9IiXe04t1kQ41mT48lfEnDrof3IB
X-Gm-Gg: AZFdTZeE9agqIG/QKV88Wm5Rv/zoUZ3HmT7yPzbab46jkEvGI+aeGrsi3qdZ4P4AixQ
	r5ESlnpwTfUZ5s/wzJl0lBRBv5puKptc5znwLNXN8B/WHlojd4zmV5KhYsnIWuSInO+P3iH3AtZ
	wwXjCegdhc4+uDYkdNvKKXaY1pEC3xY6gU1aGAY/vIFCFiPhQYiow2mygPrZqAVdY7VxmPeFLnw
	1FyLO9nlcwD8l+Z2quESwGJw2qD61NVLqRSJq5ScGy0kIiJrSZNyOo0feUflXgraXOvIQ5SaFy8
	v0bv5iBUICo36nvrAm5eRVEAVXgL02aUHtzaVL1hPX3nNIwc62a6Fo9ZF/buycXnAmLKka7Ykfm
	b6CLbFLG+MDWyy3pNN7e3qN7xR4jcPrXYXO20KSwUkCOaZi4kQ6p+R+5EIdEVTY7CTUmDCHi5zI
	4eqtl9+GcgakcqSO0GHYQupDo8Fuzc9V1bu0ZBnDtZQ50wVyljEzZ6+VDeLyZt7MZoOCXn1Srzg
	OG8NhZJRcCajNE9yibsWNgDNPMK2eRDq+gOZBm/ALcy/s7IMHZNGsI7IWXqaUMZORwtT7D4erta
	7CbkgoYpsjxB1WQsbxKf2y3A79YIx+PlVXyTOX9/M0IZlLcpAV+INAdXBChqj8/3xN2MVVLPj87
	AOkNbd0KFF1WBm7AywQ==
X-Received: by 2002:a05:693c:8804:20b0:387:5be7:7a7 with SMTP id 5a478bee46e88-3875be70b80mr2207349eec.12.1796452768106;
        Fri, 04 Dec 2026 22:39:28 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:27 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:35 -0800
Subject: [PATCH 07/12] pinctrl: madera: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-7-8589cbd35fb2@gmail.com>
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

madera_pin_probe() attaches the parent MFD device's firmware node to the
child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 218d72a77b0b ("pinctrl: madera: Add driver for Cirrus Logic Madera codecs")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 61a84e9b07ed..35624208a564 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc_obj(&pdev->dev, *priv);
 	if (!priv)
 		return -ENOMEM;
@@ -1049,6 +1047,7 @@ static int madera_pin_probe(struct platform_device *pdev)
 		return -ENODEV;
 
 	madera_pin_desc.npins = priv->chip->n_pins;
+	madera_pin_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	ret = devm_pinctrl_register_and_init(&pdev->dev,
 					     &madera_pin_desc,

-- 
2.56.1.987.g2ec0ab4260-goog

