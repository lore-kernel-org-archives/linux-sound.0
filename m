Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452770;
	b=D0Y73UgW10qLyUB7h6xRr4dGHoNuBxSJ53JXQfa1NM0siakwfN94JE92ebf3wckKTjmd
	 d63dHz9z018C4rgoRwQzm6j82DQ2b6db3Xkx3r2Xk/lfXiMSb+LcwS6jco+4/shRlDjVX
	 HGVEX0v6MPQonE6LClk2V5HzkgB/zu5Zq3GjEN2YUX3T19jY6WS2hH8x3orqTuMcuTvDO
	 +fXMcGkz5JWU+uGHdEhqk3y7+WYDZRmSoYFEy7pdDVqne71XwUtERGvP/hbMgIOEG0F1S
	 tHlPIPOXHDrD4LEusyZvpMgCzRhBOkk6mMGOVXNjgZb82KjwMFU29RLf1kefac0F6mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
	b=R38e8de10lAonsrOLxa0kJJbcITCBaf4wuSKJujCUsWVTwh93yxgInJ9t2fgSg7r1gvC
	 nwidTZLljESVRJXAtgira5NBR/VwmcgYkr4fCFpdeWaVgf9vWXcke4XwPZ52coKI/YIsC
	 Zmwy5EdAh3VSTFOtc3gdGXEdKObQ8kLjLSS8+axF1GzLBkLZXx7knnxh+0tpL9BWSenJP
	 fOvArhKbaa1z7IPnLhPdb2TH0S1qbNvwnPi4nqOqGGK8IW7tCTmMcZTVDQixKITSOsynN
	 4nFZkNOnvYzs8AodQOVPEjHZLP0z79+Ws72/4Md+Lo7uJE6l+WbHjbBYAPCRX5mxHaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Eoc94Wp/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9561560A2625
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9561560A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eoc94Wp/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so11463eec.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452770; x=1797057570; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
        b=Eoc94Wp/CSrLPykw4AAPNUZjSIxdtd7hmoURnhy0D3n2FvDkDPzu39JGggOUGu8i5r
         t0RgCSq4to02g9mjb4ACvSViyhZvGnWhGjq/ebiJI04kHtnd3VtqAZoPvzJkT1jnCqYm
         lPsKRXN28WFw/HOuyzVkFjefwaImT8sGhKLBJt9O6K982OFh9szUH/mdJs+kHvMbldJT
         kqC2bomfTwYIVCmysSrgrVPWQ+A5vuHjmC5Y1hRuJ2FJGii8yEH4u01O0iUAA4zUmVsN
         TpW56z+Pk/4YKMEqh6gBMRce0TAgi3v2n9FcTZ9EeklIyTFeJTa+FzxgxSDQXKHcvE9x
         /SXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452770; x=1797057570;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
        b=vkcws0dfKh1efeXsurXHSTSff7TbvDhngtquvIXpVkJtf17D0sqtp5vMIxxbFG3CjR
         qWDp7LzhzZTBzd/lEI96TNdmw0PBCPE5rvJunO0rvtBWCFx489skncyNTbiXxFE5ygWn
         RbunxpQZEu2rVJ5PGZU6o56738ApsvpjVanT7hPoDn9ukb8FppV/AiwI9GuGMXudrLz7
         jdl28BXoV6w79nUmjneZQSvluob0+qTBYi6Ma4Re48C6x9hZQi56XyGBB4jn4AU8sTvJ
         ZegcJNXqmnRxdNcNyYq3TI8wmfXz9U2l9tYueVb/m4eOp2c2Ukp46pCE/yqsyy8VImUY
         gSxA==
X-Forwarded-Encrypted: i=1; AL+hErGqyVXy4DFxL2qGPFhFJ/wb9iKzj3xrWeOgRssjg0hsGjJMfwse0k/g9UB4pVtJJHp5E0CH7RfXr0FTLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGd8in5xJ4kDakvQIRy7O7jRjTsto1stWjU9HAclxZuUSD/j5DH
	v1aTNJEQ04YPGXRTCsSnywMY6yN3yPO077U054IDdBn7OK0a96tdk51H
X-Gm-Gg: AZFdTZe/cIQ5T75zyjounM+IFXbnygihNL97Y9lNjADQNDmjN+0+avmVYVfiuSZ5scr
	NoiNsU16Jq77f4/iPbjcYM+ZIdu4i82Qh24hyzm+lez6mjJihp+AqX7eE1wx4vc/9+sfQsOXi5w
	flRtX7E7LBD1qQZMXa+L9TSvdxM/M2RsxtG6Jv5RNNzK1pZ8WzluFAeQf5T2ZR+isvhFu/WOR3Z
	TfKhWfnA0nxN5Din0ZUUTZ97c4WNwBFgR62U8lL7nnTX5VoAob049kovL1DpqZneOl4IhHnM7Ee
	O2bU8jjNf62XnuRMvpklwf56dkQYEPqJrvqZc26PHdc6YeTQU+/blFdncp4wU8INFZe+jA+BfZZ
	ArQlOd/SEECynjGwrzPDNlWBYb7dBWO4QRyp4TCpVQlwPrxf2MI0wmUBChx5xvZdFdpmBkbh8+p
	hBwLVh7MMRsqB81k1XKqYk5gxLU7Q998JP1n+c9UBs5AHEbLCMQUdCSVmwK5coo36ef326zRw3C
	DNrLd9HUL7VrjWzy/tArLe9vnpNSoJrIJ4xRMXSLqwJOgTa9VhSn8F09ZpEFK6MYhwqLjJfQiov
	q2alev8fdiOo13eQ1K0VPBT6c7bTcCY6qVGWn/5mo0QEJFB8OERNpT1A6yINyWt5vWKPpm+rjTz
	uK6jyqBJ8bOqMYa454g==
X-Received: by 2002:a05:7300:6789:b0:386:b826:3f9 with SMTP id 5a478bee46e88-387520e2571mr4618256eec.7.1796452769766;
        Fri, 04 Dec 2026 22:39:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:29 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:36 -0800
Subject: [PATCH 08/12] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-8-8589cbd35fb2@gmail.com>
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

rk805_pinctrl_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: ea479996c79b ("pinctrl: Add pinctrl driver for the RK805 PMIC")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-rk805.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk805.c
index ff446e29ab0b..b704781c9a32 100644
--- a/drivers/pinctrl/pinctrl-rk805.c
+++ b/drivers/pinctrl/pinctrl-rk805.c
@@ -605,8 +605,6 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	struct rk805_pctrl_info *pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pci = devm_kzalloc_obj(&pdev->dev, *pci);
 	if (!pci)
 		return -ENOMEM;
@@ -615,8 +613,10 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	pci->rk808 = dev_get_drvdata(pdev->dev.parent);
 
 	pci->pinctrl_desc = rk805_pinctrl_desc;
+	pci->pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	pci->gpio_chip = rk805_gpio_chip;
 	pci->gpio_chip.parent = &pdev->dev;
+	pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	platform_set_drvdata(pdev, pci);
 

-- 
2.56.1.987.g2ec0ab4260-goog

