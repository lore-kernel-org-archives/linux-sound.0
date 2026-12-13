Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142517;
	b=3Yc7ek1pQJW0AGBqX3SIlfxjf/RbRRctu6wU6FwaPeJ51TxmUoIgyhVIaOJbaYWGrGJN
	 lVDuPBEg9a2s1lErJs439pRVXjIGaN9DjtGH2Gw0NJyGe+nw5YiwlBoEjQoZV5ig2PWVA
	 MN+Enp4r65Elm/C4TWbHi8P25nUU0KkP+CKdoL7QIC5G8rPVuTJFBju1Z89e86IrPQo4q
	 +p8qy+UtU5y3KnJKhrsNaaiffwA529eIYdnueAzxKDvT8jiG2afVwWr2/nvuhVXHXHTjf
	 a8J7Xu4IbEAComgpkx8SMnrwuHJdXJnpBdnjzd8og1J/94SDiXrJ84rdU0e34hjIAAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HQggYHeSWYf6j2LA0+u2QcG3d74d5+Zt+1ysZ+6aLLA=;
	b=nmQo/5TRFiPybIQfUTEEOgOLbZCRm1CIxRNxsQK0CANAQKjFl+ZOcSxUe7oOlsQDT0ob
	 VPDRqKKmJETuCeMjxMgC0Lk0kZnEZp6vTjZQLSbbVKVaXDyh6gWJg7JH30ZVnwfRXeNab
	 NnnH+jqfypxcl1n31476Aael7Jcjwm77hEkHJrNXYOWy7TqQYo1zZkPNLGEiDizMPJBY2
	 j2ACzi/2ul7TiattnXS6SpVU7TSF+xMzDzN53K4K057o34BnMTXEMzG1cHd7FPGql7CJA
	 4kH5zHvgPBi6GbLfRoBmZdsAk47vvTszQ0adZLNlEW/x5OQ9bXTLPdjuxuToqOz7ICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDo6oOhK;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74387606A33E
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74387606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDo6oOhK
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4208607c88.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142516; x=1797747316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQggYHeSWYf6j2LA0+u2QcG3d74d5+Zt+1ysZ+6aLLA=;
        b=RDo6oOhKGg3+tvurQ6fny2sv8usWQBLTRGsuKjx5NT/PaHfAf1/zFfAJiurL5SNhc5
         CXF/3znVrnphgVMTkqvsYMlvV7MLA25vMRRLHycfbf+dZUDBR0E2BkC6qOHdkBCrIghO
         7Tj5SzjKvDFfahAyn8RBavDhdlE0NyWryt+/YuB/M5w9qEK6V3Vc/DZb0xmcrZ05Rt93
         iGASh3bnE2Fb13k0JjYnYjci5PCxW3rfn5PrVXOp36Uvu9hWJ98M5L/zmYuy1qGN5ZAU
         BgZjf0+IbVfGydvOfp/CZGz7WZMqyxw3skDYTj9j4X4XttAChbbvU8UsXOOpR11aPgsr
         HXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142516; x=1797747316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQggYHeSWYf6j2LA0+u2QcG3d74d5+Zt+1ysZ+6aLLA=;
        b=zecwSA58cmWBf0rH+wM9dWG1e4l7qSAkc7fSlpn21YNtVFcM5vg6IzmLnsmXntfRG6
         gAabrcAhaOnz5iQ4ZSn1wwWThfngNchrpXRkmLySrrDqXwhjaMKJTUtal3dgqVdFTzyZ
         05IW36LF4ZbjUysmq6zqD3i2Wfou6T3OnTAHd2cj7susdROwcZVFgw9b1ffz7IIFO32/
         NiKtagAT4wBI6GkWtxlB0p6W2ONxUF74xZm3CF092zzD3N3UncfDvDVOUbtNTFNBHpkI
         mevEF7tDmLvSmdYjRhWeyMM7sb9NYp2NWtjzdFaSshdjMgZiKZXuD8YAKpJ8dwBMhtjs
         SGXg==
X-Forwarded-Encrypted: i=1; AL+hErHbWH7WGKpRUh/4GtoGTJf3u3ihMNjlubQiVaeyaw2hARO9aX/yYHXUhkNxcZ37atLT/h1z0ybe09uVjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBcyEzkADSd1mUOSwS7v4wcLacHt9mE6fczTHs1nd8jEWBDUUw
	d/wdRuXsPxy4WS/BWz71laSKH7Q/cjS7m5uUQLXN9y6L4jeQ/nPOOnwX
X-Gm-Gg: AZFdTZfDKr9zUuE3EyeijNeAMstFt08XCdxQLzEvMvTH7ieZcc00hM7VN7pvkvJYsHx
	AyPc7zJiHhD8RmoSCXQlxE7H6byma8+ImCNE/BOymQI7iBikYy+czas1KzcZr3T6VYzUbljtIck
	CsICsb9Y5eyPKtiQKJVs5kn0XWvc+JKqDqI+vzWDgQ0f4dUAtI03OenXyws+jjZ6fqExt/tbBlO
	Vg7/sdGGcDm21lwapWHLWWuyfsvEMHixqdlqtlZrlHVmqxudtyup9Ba/YvqOm2bIRk/Taam9yjG
	IPiWg7y6io2YKQfqNt0tZDZq+nXi1dEOElTAO/ZGjUjWWziGf3cCpjQLHgDHCqMOUe3qqA7Dlx3
	pMgmCwCC4Y3MPnk8eeBbmaTuwM/FROyZyXLTFcWhVihOvbrVIswK4pP4We2Qj9gC2R6Bni5IAN1
	6YAA5vZroU20uvJ1Hpv+LS2DRU0C0BnUu3E5lFh0ouwoCctOItyrFFSVjjEIbxstclR0jGY1ddV
	+nXlBFazPn4GLVJbSTQSsJtEGkXpQvksYQStdV4omU159Sh8XOb9sn516uNtPixFI1MuH64kUnK
	t0rGcknCsh2XcQIIzSGGdSlIwFSp/IKuEJ6aQzankHKvxwimJ5k810XEaHCY4r4ypLg90Q6BA08
	jwRQK+AzRiEwgK7XlDg==
X-Received: by 2002:a05:7300:5b83:b0:389:9f1e:2354 with SMTP id 5a478bee46e88-389fc98443amr2822972eec.34.1797142516445;
        Sat, 12 Dec 2026 22:15:16 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:16 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:51 -0800
Subject: [PATCH v2 2/9] pinctrl: as3722: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-2-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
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

as3722_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: c8ce87820607 ("pincntrl: add support for ams AS3722 pin control driver")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-as3722.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-as3722.c b/drivers/pinctrl/pinctrl-as3722.c
index 3d2f477aac9e..99c9fb9a7f67 100644
--- a/drivers/pinctrl/pinctrl-as3722.c
+++ b/drivers/pinctrl/pinctrl-as3722.c
@@ -542,8 +542,6 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	struct as3722_pctrl_info *as_pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	as_pci = devm_kzalloc(&pdev->dev, sizeof(*as_pci), GFP_KERNEL);
 	if (!as_pci)
 		return -ENOMEM;
@@ -558,6 +556,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	as_pci->pin_groups = as3722_pingroups;
 	as_pci->num_pin_groups = ARRAY_SIZE(as3722_pingroups);
 	as3722_pinctrl_desc.name = dev_name(&pdev->dev);
+	as3722_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as3722_pinctrl_desc,
 					     as_pci);
 	if (IS_ERR(as_pci->pctl)) {
@@ -567,6 +566,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 
 	as_pci->gpio_chip = as3722_gpio_chip;
 	as_pci->gpio_chip.parent = &pdev->dev;
+	as_pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	ret = devm_gpiochip_add_data(&pdev->dev, &as_pci->gpio_chip, as_pci);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Couldn't register gpiochip, %d\n", ret);

-- 
2.56.1.987.g2ec0ab4260-goog

