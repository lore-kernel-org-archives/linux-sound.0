Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145170;
	b=URC62FwnPHw97gTiuwDbHcK6h5SSvmghrk9CTFlqBhwqtLpL9LnUeDBgwe51mf7MnHWP
	 h/BHmSlS2hkkeha69vayoZP/6zlwQ/nortQ2t7MCYkKgWGVo9dTj/QP6gm6VEFybfZ6TZ
	 l1b/8syAJIY1rNOfyF7D4kZQ3HJ5eihU2bbjznN93N+Nyyg8+S2VXlfH5x7bhyIpimY82
	 VMtLQFK685p8Mlej2vh06wv6/wbWdnr0PO0qHzd9ZpsPRREvCKEsokjRhigJy53q0blRH
	 jNJ2clP0rAOQepPVRtueBMCWARi5DRXEJqd5CkZ4Xcc5YJb3L/9jksZlrBNFoCJSEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
	b=oA+2WWQPO2iQaY1eL5LMYMeQFdU7Bg++FchlHghXkQTExppp4Ynzx85+yYre3yGI2JnQ
	 iqJWnUYsfrnktcmiebK0dmHW3zB/OSafl79ysFtJZ7sFkgvdn7CSTtVOjBgQAJg0YRpYp
	 wk8UH9Z3THvNirSZ9xxeRe8eptw9Ecla4sQ7XfPk0ESWytRRtF+XG3pBWZ34A19CW5dIQ
	 dtKCzSwhlacaTDqEMJ/Vln8uVc370bjzrpBIV5g7vrLmgh/jCIcMt2LlkCwBS4g/+CZf/
	 KLZW8YKgvnyoPtYK+UHp6C/TnkW9YYn8O8HqeGrZcB1N153EJErVDlL2ebDsCLB/6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7NPcjJh;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7AC606A682
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7AC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7NPcjJh
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so3642201eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145169; x=1797749969; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=Z7NPcjJhcYGg5qK+Dbtd45qlgswGXYextfbWIUO/Mwx8les60vin3qItPR5fVuE534
         9AhFiDUOEcqfqW1WlQWpSaMYs/V82UOjgK6FRxfTSwvU19R9CVEZuGv8J5cuq6IUEii+
         leKGG1t3crwxNotTEr5Rb4p0cRJege5lFgLrt/ECMDXqSReY1nTsVQSRcJDkDReXV4BT
         ZO8TybNm2wlQMChwWgQE6KDO6DOoESu50WRMy2d0dhp9NgPvwQNGjrMEM5bq1MZk4jZB
         3pTjCqA0d4KN7No9h8+4VFsnnCoB5Y1IhhS9VF3hu9rWpOeu5IS/sYUBABFyMfFhSbTw
         izUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145169; x=1797749969;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=WnLIla8JQheoPzROEr6VpUF93iWbudpLlZvYIVq3a59LGQIUzSLnSP0eLba9TWoZQI
         G4OiN0511oZqStMUDuAQgpr9uL+GRVzCnTQZ9nmpUdmW+l07uPx+v1QMkdr6cEoRxERt
         XQ9V+9YjpMZM9jnwQ6qhxXpcBeFInD5qa01lrT2ZbS7ydf80Nri9qP0toozyUElVuSMo
         GY6fBNnCzpxwQNUgs/VcLEoMR47w4ZiGTYcMnMb6yW4Tx4aC8DBjAFYIhnplT3KDOilY
         RXs+oC1Xgz0VjIipc6fVRJY3IfjKtNjrD1JtanDil85U9fFI6tlGjZmD5YfEkQBhwFwu
         QypQ==
X-Forwarded-Encrypted: i=1; AL+hErEizOIbvHkG8fJdbvSYA0VV8Ahe5xVjl5/UWHCr1mpyWCe/pEkzvyWF6dS6/12D/i+Vy+VxyaxiQahG1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmmn21DcxoGuQxYjGf4Knka7NywmG9gAgiy1RLCLA73n8fqIDB
	LEsTLJyeW4bsGMGYhdCwHC67PGS1G/rmdBMqjHToUgS5y10NmtQFql3f
X-Gm-Gg: AZFdTZc1gVH4f5lnXJw/uFYL4tuZnPQjVOlDWZX5n5AGYjRbMbXsVDtxSffhTvaiSKC
	Wsd+h04wg2ZT8wOb7nLzLGU6+wrLhetmp4UBD4wObDHIqioLSEzsiFgA8C9fdmndvOOuOAdAqvZ
	7eT9nvwAOZb7myA0zuCWrDnEiFr5cTrhTlu6tUOXFMr6gn/52YgJvgNXg2Mb2SBzBA/DqMM2ovm
	/YB3ke3Zf6CGo+2N2/BFMHaPHa/M899erQbwSGeGlN2GgvKcev/WfWMAWdPTDP5gdByV2s1IqD2
	h/I3DKaoqm++NloA12t2fSZofR+K00R1bV2F2gY9q2lk+Llbof1k5T7C1sqNyuclIeanKvYh7Va
	Ud2IPPXjCbEJezKG2KiKmMbLtmq1k93VVUa3hSATawdrBRpJEcpkjJr5o26gaBr0JN+Wb70ndAo
	32lTKh7vZeFgvEJttirWygQwtlCTCDB/ulwO9D2+GaYDVtoBfLWKOOps2I6MLr+55uCxhb6+Ibe
	qI52UhRReiKJEZGS+gBGyuhnqt4lLU25Emuy/RwA5mkwPVSaCdUI250rileOf65srWZG7CEMHiZ
	/jBowLO5dnD/uQj8a7T7kVxocnz0DSFRqbqQ5gl4XcfCjoRKLSmcYGxhRaD0f2N+dRed6WlwDKn
	7vZZFMCpkW02BNVUGTg==
X-Received: by 2002:a05:7300:7b81:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-389f63b1d06mr4224525eec.28.1797145169320;
        Sat, 12 Dec 2026 22:59:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:28 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:11 -0800
Subject: [PATCH v3 5/9] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-5-17b2f02d030a@gmail.com>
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
Acked-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-rk805.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk805.c
index 694a47d95e17..092c0f0e82ec 100644
--- a/drivers/pinctrl/pinctrl-rk805.c
+++ b/drivers/pinctrl/pinctrl-rk805.c
@@ -605,8 +605,6 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	struct rk805_pctrl_info *pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pci = devm_kzalloc(&pdev->dev, sizeof(*pci), GFP_KERNEL);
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

