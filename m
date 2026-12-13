Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142523;
	b=x0dWUPFlrFP9RHmJvxn9Gw96ndPq7rto6OiX5eLCGyde9RJeSKCedz3ehcJoacjawHKh
	 jw7JlsQfuFf678j6e7wQrRZZ3HIktEtZeAUEhVBwy8m+3OuV/czniSARgWQsZQmDBbv26
	 /q7siBrZuo/Ib6t4jo8D9bHJhl8Biyli7DUzXc7neWfnKrIwPTZ7r6Gg0Ayi9wDIQJ3bw
	 pIFdryoQeczzNNkwj034qjAbBIPpQ3sFGwNzl9ASTCq20IsjSsOppY1vRqAc4RLW4LRSC
	 RsJ3KlNUMn4OirrtexiTHS+XNQSbXWA0lqmJED4YG4JjmC1CWToYMN4GryM4YylrmfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
	b=vIPnU8TE9xRAcCzMzwnwV2x4bTQgbaxXN91vkAxBkIlGpq5kf+slLjzz9oUpev0JBDTc
	 GPkyxgWMDJ0q5vVuw5hO+XMKJhAi/GU94qni7kzz4aClneZId2F9P2qKwu3zjbE8vz0US
	 ha6p+3ZdZIPs7OD6dq3uzc/EcAlQhdLvtejX6SlPiMRKTlx7NKjgdhSEo8QOKfqwLBeko
	 3TZXHUMMup9d+9DSDU9dv1RlzRN8+cefffutV/dJ/Ig24suffC91pTDPp8UYqnhwjmgoh
	 HdqjqW733OCpmN8U4kUm/yaW2LgTVUSlhc6hWUqT4ljYfUYMOlsmUvZxpUzSjlpj6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgRqzp3o;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24082606A6AA
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24082606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgRqzp3o
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so4903475eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142522; x=1797747322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=WgRqzp3oONGSCkANRZ1xRwJgtV2nQ4GnuquB94BGwHN5GkHuHti6oKjc1EDkXmdIxD
         Etzp2OfsPzdPEAg5a9W7VGqqf471WrxGTyMYNmlDMl6y6q+qTMmnhB00llYgg/ecwYQe
         J+dT/QbWDp1Lt6cO2QUt2QWUSMkQLw+kJ+A4nmM2Yt1iJrIAgiuEW3DvCXpXP7p+372k
         YPpCwnAjiW0DSzZpAye57V78EkVFEj/ructzWljHAjqdPFkgwHeYEZH2iAyp/rYvCqOU
         LE6a1yr+WK7gGIaGaXAhg45nyWRNApyVpqBgEl0i5SGOMaYXJDYj75DnQfBRIKiBRqos
         DALg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142522; x=1797747322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=gjvGnPgXQb6tfUmvPw4GIH7kxkso0zjXptIvH8lsQBpXHEKhChcj/eYQKKGm+it7sV
         4krqBVxUyov7RtBs8qmaMpuwurKjmjEYo/I5mLCbc9/kf09i2UMUZq6xjF/HZ5lc6+d+
         QXEdrZ7oj3VtRboMYctaJ2Il2GdyChKrcPQjPz7wCqHkMazAT++VNV74Z+UcM9BLldx7
         TymIkQQCG5QjBEO57ppkhQnxYUlWyUFo2W3+HhgJg8QPmfxZV7ivV9RLZmOLRmkpqXZT
         RxsvjuoEUhsM9PwbWX41aPTNQ8NmL+WNfnyPPDDMHrol5WjRzgKj6+MltqpHqP102cQU
         BbsA==
X-Forwarded-Encrypted: i=1; AL+hErF+ikqLXdtwiDxUsoOsp80tTvPrpLZlsNmj4s9UDS2AvqJ3CDtABoJDkNK4ZT0a9z3QsHY0fUEh7BCACg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgpdMtP9/agb2itETOv4nSc06nUhy7r92Q6Rje51N+RhsXQpzR
	iawndliA7CP2h0qCdBCQ+gaPV/RVCg0vKSw/PcvpNj0glnHGX5/RiO9f
X-Gm-Gg: AZFdTZfb2CUbinXQa7mGjHJEdqsqsPk7+G3iCSXrxfBYAJ9I8Q6VmIUnnWunnnliJ4H
	3/qBJMZaFgEQf7J5fgY1VqfjbewjrxA/aY9DbPhs3LEPXlb63ZhwIrw1bK7jjcvtiBrwY8P6Bit
	FGXX7Se6jnkv+y25uQk1vzph/YE7QeQUtxDCql14XPulw7zzT1bwsf4qpT9H5m7B6G9jyNzY0XY
	9DY8/rWzyuOe4g8IPrFggCa1xUQuNvail82tWTl5bVOrQrfWoQcVwKu0ygdK5nUPFNeBOunl0kg
	HXFXMJifFNoS3C9AQ2Qs5/NyoD5vvC3GyjepCrnIAMv7tV4GwLnhvFCm8L1YuTeJsJziruw8bus
	07PdNTfjzfgqfybLwuRVLE1mKjNbsTFZ5TXeehGQDR532ougqDwMf66nBzQM4Xu/olqyNB+EYuZ
	bDD9JIwAllPJ/WXof9/P9gudqykkMfA06jOVYbuhs7rOT0Qh2ult0frjl7h+5CoCbKOECeBU2t1
	mvNn0E6otcGmkR+2reUGXTeLQ0HjXlYoYv7diXwX+LpFuMGzl6zOlxifqud3V5j0rNMBw0wufY5
	+TvEO01w06bESaCUh0ECKFz97YiqCHgkihxGjLg9/gIm0kco1H0BlgZhn+YyfMIGNGvQY2aITHw
	lsHI7zVwWF7ygYe2eln2NC8vpv+wKVFKSsFaXxNo=
X-Received: by 2002:a05:7301:290b:b0:386:a554:1074 with SMTP id 5a478bee46e88-389f63a9669mr4091491eec.25.1797142522253;
        Sat, 12 Dec 2026 22:15:22 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:21 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:55 -0800
Subject: [PATCH v2 6/9] pinctrl: pef2256: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-6-f5c24be62f67@gmail.com>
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

pef2256_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 37c646dc515a ("pinctrl: Add support for the Lantic PEF2256 pinmux")
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
index 868ea33bec3c..38b23282d04a 100644
--- a/drivers/pinctrl/pinctrl-pef2256.c
+++ b/drivers/pinctrl/pinctrl-pef2256.c
@@ -15,6 +15,7 @@
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
@@ -277,6 +278,7 @@ static int pef2256_register_pinctrl(struct pef2256_pinctrl *pef2256)
 	pef2256->pctrl_desc.owner   = THIS_MODULE;
 	pef2256->pctrl_desc.pctlops = &pef2256_pctlops;
 	pef2256->pctrl_desc.pmxops  = &pef2256_pmxops;
+	pef2256->pctrl_desc.fwnode  = dev_fwnode(pef2256->dev->parent);
 	if (pef2256->version == PEF2256_VERSION_1_2) {
 		pef2256->pctrl_desc.pins  = pef2256_v12_pins;
 		pef2256->pctrl_desc.npins = ARRAY_SIZE(pef2256_v12_pins);
@@ -327,8 +329,6 @@ static int pef2256_pinctrl_probe(struct platform_device *pdev)
 	if (!pef2256_pinctrl)
 		return -ENOMEM;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pef2256 = dev_get_drvdata(pdev->dev.parent);
 
 	pef2256_pinctrl->dev = &pdev->dev;

-- 
2.56.1.987.g2ec0ab4260-goog

