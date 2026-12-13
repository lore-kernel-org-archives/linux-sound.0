Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142520;
	b=21k/ZwbNf5SmsWjMkkOx8hfmkDps3NpNs5QLnyNHPApNoVOm4+07MYwEACMV1W7Ekmjk
	 9r70raWlr4dANFXb422iGPQpDzwWzmr7B1VGERDRMH9pQw0lXIoo2nfy83HQYVSfaQmXI
	 nl5dQf7wtGL22EPsfFzmwrCefiBLq3gR1NZt5JeqhVIwZag0E/HzuZrSuSFS7i6iGij9E
	 ym+rcUKcAEqo2lgM6KnImjvvgK6jKl8nUvxuJ+k4R0iuPm6opEz9bTbrS5I/uV6TDDGN6
	 Mq2HXWdQawhyMP69HljtWILHAuy4aBiEXw3wjRoczGXcNn+qOVh3XDgWwtpDWD7Ganw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
	b=CbJVX9gpfgR2qdUxzddwjrePbSxaeoPHRcJ411HI2NNXmZp8nJC6Pu/TXXQH13sdLlP4
	 927NOor1WdVLdwojimiP3K+yw0nltPzs6eKpGuG0QFKzc6eojmqeYk4N1g2K+EBKuWD5S
	 tjlUtoFGyIUbhACJ+iBKN0O0YLLOI5Bc60pR6lefy1P5ER8I8pDJF+r8yGPfwDAD4wEP9
	 GA26zn6jKpCgIvnLQyhTMUKRbnU8r6p2LiRgAzDAidzPnbIu4bhYWIb0XNiUxdQ+/18Qg
	 U/q4AVgdAWXiNwSNwKlWlACYQje7q3vH2TG5CGLEFkXI6g0Y/NB7+sDAs7F/quQjydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egnojfZR;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29119606A32F
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29119606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egnojfZR
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so3086893c88.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142519; x=1797747319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
        b=egnojfZR4FSJx5fcidEgW0S1TKesV4g3XfSZXejWBSfwcjBbzG7jB40oA/FDZteIPx
         v35qV57odxaPip3Rjv/gkJcd9N/mfN3lB3rcgpAcz/0YuT068r6gDChyPuqQoulaD0tS
         AudIS7m8eskfZFQPYgfZFROYRmWKDGt8o0dSmvWN9OU28vdRpiQDB7gadE36Sui0WY1e
         2zmJ8seInYJWWnbJBoSTXCoKfy5EnbGQ/2+N6mEzRTCjSc5r2EZyx614vjIWC5jh6Hv1
         FB5uGg01NFyDOmBW+pngsFF8LAW2xneln1Bs01r3DZTfkvZPJ7B5dgza+1AuoUxhMX+a
         VKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142519; x=1797747319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9w7+yLCE7U3KNB7W4cG8TDfgTwKGNHbvtBoejRMCZIU=;
        b=hF0T2UkClwLKmX9NNbCqFf5UMA9GhXYqn3DRfsAIw9gWTg3itBzm60JgA6tloqgoqg
         3deKoYeK/UFpoA5m805NbPKoaOCBu5YEIgwluJeq0Jki1fmW/pL5+/2SQDYyqe8cKsoY
         JN55YNRsitx1sgK5PsRvn4W3ceJ07/3O/5QxfafiZtVipY0CQVxExXNBRBUzjuLgq00b
         I+2v/8yZujOHB1j6ZsukGlJbIzl68SASO3iB51YN1s/Q3Jd7aGnU2VprX+01mmANjOpQ
         MCOKT+u8oJh/6tpshhPz9XXDa6/eOv9iU5CGetHmzGFm4UqBnDb2rHRM9AG8i7YmOQzZ
         6s5w==
X-Forwarded-Encrypted: i=1; AL+hErF/euTdBfBFFox7zSS5cGCIqZBhO4s13COlfmIUM6gph5R/EcTh5HCjC+hh52pgj8M6PbtutmI+jY4kOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrpLJ2NJaL/yy48FUobBzBPzZc2DMNtNFqDOOYqkPNaF5lmFBa
	ufCHsrk+gLRGajCn1wGIQb3NU9YQ9/FdS7pPlEjQ/eMX8jTzPO1uIr+Z
X-Gm-Gg: AZFdTZeUM1g0Zd/AwCHpsH6p+giR4xPPeuLd0OmUFdvVThHCuBMPQ94vaG6QohksDks
	B9AUCusyencH83q0sl+E6b1XNj/d3XOD6XeGZv0ffXJlm/s4APLeSzvLuYKccSpmakNqGI29KUL
	C04yw1y+5y+SyxiQLt8Qs/kqPQbG7Y0Q/myJxFTrQYmCNNUUxftKfVDnk9vCeLQEj7O2LwhICkq
	11C4XK2zHPF8TVdjsVP7/O5zHf3dD+5anY48CjILu6fykuPWw6r5za/s9XtNHJSWGUYmCSOD6wt
	fuo9H4tC+cMpYVlW20GJ/Pa32iFGmrznv0hMVqmP9FjoojMnOTlftzD0R/5ApHsI4rtPTLqDqoK
	/XkNvuAiq+h5abgy0ZYhGIb7XY9qiDoML2De67MrlXYNprz1B/Xaf0G6SA14RLtpND0dxoYet7B
	dZDDvzQxuCMqcWx5y/BRzwe5P8g0Jy7pBljMOCpfUhE2WiWYSbRVfwmBG3lKL2qedHwmP0JTXmz
	yjSYO0CZP+c6MzQ983Xdq0V8Rvc5I8HTqX8Z8p8igzMs5HOHQoSHBUXj99Zoi12wOyrCGICEY5s
	d/NZGzgXwr+6B8LQCW1i3tifyXE0xontv9gA39p4NcFdWw5iBGW0x5ah+YuFHHzXE+nuMv/LUCX
	T2NON61EJFSvVZv9aaA==
X-Received: by 2002:a05:7300:72c8:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-389fc945249mr3115149eec.20.1797142519136;
        Sat, 12 Dec 2026 22:15:19 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:18 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:53 -0800
Subject: [PATCH v2 4/9] pinctrl: madera: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-4-f5c24be62f67@gmail.com>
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
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 1d9481b17091..ad49ae87ebce 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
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

