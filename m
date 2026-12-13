Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145172;
	b=uP3ixNTQjqIUvHyFWCCyag2kxNMd8/mb70U3czLnVL1OiLE6RE1f1UP247G/+i2bJFhk
	 ahWB5FHI2u8FmOL97Ro4ivec35msm/CZEDIIdcv8wDnI0zMC3ssXzOvwCq13gIq7wz07r
	 0kzfABATy+SrOegMTSsj7s+blo1Mj1r/yghgslls+SMTr7KK+TEZSt67tJV177znzOwdi
	 ldim2UnjjvHDUeoSDllc0I/MYLxrCQJV3W7Q3qAULcH3FoOojkTFPXGRfvveIobr3CEba
	 XyqaQKhEGJgvwtVHEZ2T+6oQc3P5nTiy8O7cnlYBn0LP5IdW6rEdWDli5p1Gx2Z8sdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
	b=lzxtOMilhunPPGgqgXjDZMLCCK3llJF6zHIpt5tXr3n3S+dh/r6hIVpWxbfbSuCfvamR
	 hWVlZ+C8+yap1CLDUPP/HUxH1ui9w99fVAduBZmo/Hky9OSh2HX9zbKgj6s3j/bm0X69y
	 /pNe4B+K+XETwVK5w2jYGCFDXPYZdJWnFWY/Rppe6POGwR8A1CtLz6A526iiMW/wa77MX
	 RmL7uT3CNbe3WaMbe5WNOkH2y7iQkCe+10t6m1vSYFDSjNLcXaNQzrNg2KPHCB5wiL2pM
	 2zN7SvqtW+kJSQv/ELqcG6xKXldRQY/t35tSdcaCAEd733If39R1EPiqQVyFKvt/jKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK9eRn4e;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A2C606A68E
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A2C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK9eRn4e
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5872666eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145171; x=1797749971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=oK9eRn4emz1vsYoQsibsdMDrItmVTfS4FDIimnZM4AcnnY9CCe+TycHckYo2K3LNQi
         xl8RSaUUg2UOgeJP1/r8PgAUYWgAUy44d5uQKxvTJE7CJDRqwBZlGmxquKn58tNwzYPM
         IQKx8cCqir4yQb9RerbaoWJ51If+MV6egdWsDczB0yNVDS8R2oLECFFNRT2MAZfNJ21e
         yZ5eBW1aJwgrwte8ChgWq63GLso1Lobjkvikcr0Ckti5BidjDPkleIsLKw5FowvlMFnO
         CEFZdcTq1hVE78mR2+nDtFvexKDJAq7vqT9IGJYD+7N0OC/IM6p2m9TYB7WadZktkMv7
         RBNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145171; x=1797749971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=Ig6pLBlySQoyUr6XE0DfS8JRe/vlMUd+3M2VjLdf3f/9keQkY32fxxEDm0Qtt+1Lt4
         tTsqJFz+a1TYa9+YDFDWyNeHOZ8DbgrVut9Z8vAx8LL6PZzZgepX6MC/4ICsaWM/7T+T
         0W9Z5Hw5rMjrNAb3vaoOMVmy6P2Gzs/iK4y3JLfPfgwppv7FIit54iR/yhr5pG5LZJ/2
         RYHrZJ7dHz/L8dA8afFqIQQxeaQaOFHZuX+o2sDTTOkTVF8cXbvppeJVMQz19XeresAO
         GEenX1SF2II1KhrgmRbxqcwqDMMkuLNPbpfZ7FXZtpivsNNqa+9CgIQ9qntnRnC96Q5z
         RQbA==
X-Forwarded-Encrypted: i=1; AL+hErEw3dor6ZJChS8vFiD9Vl4kRj+HOvYB2NSLfrxCB2RjPXdjgoHMdku0OZJwKCFWnwPxVutgvUQfrNUgpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUrtHIIl/aVu9LramXwGfsTYmVWu34GUNeVyjxdFhj3eDl0nPe
	RnH6MFuH3I8rgvdiKHAWhvE3teUmj5ltslNz+e+wqz9K2KWf9UtLZdgE
X-Gm-Gg: AZFdTZcUQGd66b/p+hKTkZ7l1u5TL6zJHefVy7zdCfoXA0gW4osUwpl/Pv8zbfNIXDF
	XxZw4GIZ8t7R7m5OPrWXjNQzG8SPEufJzKJ4tBZ1NnY+8CCp3/IJ6NCLlUQlHSqm6h5WSIlwpNl
	0ZDTlKzFcL7dyVk8nRyNy0dJobaIfsMyMFhfm/Bo4eqSP5VCiEkAOXbVsjQCyi/QzxfuA/2eqav
	R4kGyIYI9AcULD6ytpubXb2VDMXiJa6yiFqoKpeiPa7FxnVIAOc7OrtqMwZYMGwN5CRTZOQBppm
	eWRgvUnna43t+Ue+IYkAFTWLa2oDlYReKlyGzNxKTG2HpJI6BE7nv5b2UrR4ifiBaNWQyFytlUr
	beQZ9NFfUrtki3A/TS5OLi7VL6IHZXzvF5HgoGzGdUJqrcGMUxWxpocy92chNy2BPmQCDGq1rD1
	aILtKsr+QcBuDZtOy+5+pTzdtHrn6gk91QH6IVQjNDWlmpjNiKu+iEXraGnPqibSvBjy2+JKIa3
	T0M7EwaUzIeisL866sp2Ix0t9x3HFeY4gutcXLOjiZV3KX0ahUsyS05FPT2qJ4ePcEglwiZyLWr
	9rSlyMJ3AY4KAZXDzTC0ZXf0rJT+5jeI1VvxPlIK8/zSMD1+81VyEPZGsT2BKqbsn5MO7MRAiqf
	I23/wfovM0qWZU5PK5w==
X-Received: by 2002:a05:7300:190c:b0:387:5d44:942c with SMTP id 5a478bee46e88-389fc9365e4mr3312911eec.16.1797145171014;
        Sat, 12 Dec 2026 22:59:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:12 -0800
Subject: [PATCH v3 6/9] pinctrl: pef2256: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-6-17b2f02d030a@gmail.com>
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

