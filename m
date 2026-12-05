Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452772;
	b=fXJuw4Ew7GCIFbJ9+lY6sCBSOkIcEUocQxy3CaHdsCaykWrwueldiA91jXWdkiVo+3sN
	 erwK0uaZN88dKKYlwni0Gi0HdfgMG4GUnhQN/ZbKDrQpioytD8/05OI4VaBlkENjQZXEn
	 wzz3J22yVPv4UboXjamcm2UMJal8vncXdbQHX0MtIVENL8+vglc0rxGzYcPysk3SOi84k
	 gkR2smTJCHApne/aGjq/cGSyIoHOqCiLOgH7O95hzK5Zy+jyGovB992OnBV0jXMRcjO2O
	 kvOwJzNJ/dCv4OGWmbMJTOPOciw5uBMLq2FhMJ3F6Nky0W/NyqflO7jLLYVIvWfoTcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
	b=tjzySojpinVXn29xsvkHNRD2o4NAlUfwPSb6/000UTEY4bwZF1pQP5jX2uBwWLhtr1oo
	 toSLFXsmYISSVyLVxHdOv1SZMCyYg9aw5Tiinqut2HZzc2e8MOtFMybcVZ/xRHUI9+Plt
	 oVbWjCZ5SH/9McNLhajhLyiuDF+TQODoSa7XpLJNK8nrUpL5nyjjzQOHSXwrxxTMhP5tk
	 JtVFpVHS1f8ct1tDcNXllnCLlcEUn+DxA0ERfEyPQKojT7N7BLn3BM1Key0b3hC3Cm/0y
	 dbdF/zCx0tQhlosLHWiEe+6r5Q90mXqyVFSlbbaGiuHu82enbcVlqnTkJRfNoaItdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LwbC/btP";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F0C60A2602
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F0C60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwbC/btP
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso2280294eec.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452771; x=1797057571; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
        b=LwbC/btPZO0UNEUo4qHvXapGUlLDekKSwP+zNEw26ZXQp8+zUJrEfOiaIC5e+kF/lz
         vXWf0YxOgGhilMZW0hNj2MuSt+8pHGzsS5YqPoGfCZHRb7SOCkDmu/MUMc1QpRAMG1aF
         cCzLk8g9j9n1A2JotdLMMPo5PAkhoAPccHiMnsyWQtFauODNOqhaK7iADOJ40H5zlYD1
         3W+vtwUgNy10cIFx75SBX3lE/8DCNAlRoXHYmJd8e5LRb6VbxleKoOYa8JRM0Xhf/Bwt
         lPaQig03TJjhf34m7CH9wvBNTeO+/tEpl5aQZBE9TWQkASsYi8bBUP1DFiWJnFkYShSq
         ts3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452771; x=1797057571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58dzyVCaHYcl0ThWD2Yu/AOHUbDJocU3mIhWnZzoOXM=;
        b=BBxBa6wikqaej6XnPAi5DTZYM/e3V4xSBxQRQMv8SJVGeEJO4dIlpWa7T4UYCPVOCg
         PorcpbbUZPTNniByS6/TGOYBSiN2VdHd0c+RRvEoOoRuQ3aOPga6h81TBSKTFAftDGfk
         8uLTaekddIYhBnmq7OSbtPZHetDHclN48FIn3i6NbDQiQPXP3Zg//ilyN+nKBkWjnrHK
         00y7Nck2xgpbHGQk97N+Vt95QpUI14FqPIpcqFJ9fe2PIRe3X3cHt2QAbF8aoJFuTmQK
         nSzNuKzetul3l7iBAFmBhy68NXX0PvIV59jWajPoeWx7RpMmeOclAcScppNURCmE34hz
         6whg==
X-Forwarded-Encrypted: i=1; AL+hErFZ4qUFx0Y9bKCxODZe/8aCd0Fa3uIBZVDFpH+HT782F9xJNAVsX/gOKwjJjlCPL72tOyl6mI6MmJKBfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGE1U20yAfleVWxGQWd9EOgKeyDA3r3itvQqK4XLgrbqzq3pyQ6
	rtVhP1va1bvD3cTfzlPKu2f6HaOkohklx0VW9HvkVr8QqX0FkfN9spCK
X-Gm-Gg: AZFdTZcPcTzJ3w/HYe7vdNcEUuyRzbNgJZcnHf2j64xCxmYsrSX53rYUWDnqmOLPt5O
	9KS/65363JfIi1iOUKsHSgMWCXas4VciJ/qGf3pejrw9WHbf/GHv5+x+/0UfYC1iV+6hEmHSVUX
	NZOV5aJHJa4alcR1aaCzJj3D6VSNzEzgk2Z4KmLjlrtOAAPZlUlawL10i3HAJdOhjz6BwA4xrdf
	L4hDbtorFTUKF37WaLUTkgH9B1YB7ee9RWCh2z1t/gM2/Sx9ju1jddvgFXgY4yLsJOn0oGKNegH
	vLseHwdlibmkri1aUG1/SdhAEAV3F27UAhOLrilgV1ZqhedrYkauwGwJSg2atBy8qEumeVorWRB
	U3adT9rShen/8XBkOYlGQDTQQol6Z83WA5/BXaZRF7nto0urEKTtvSpoWuH8ViMwgF5LXxGcqeg
	gP1hx3Jlz7VQrjgkDJymTW8AsPcrDLR2bWeqGFM+4xDmL7JwkyvFhjP6Yiv26zwVTtfupa+vjxf
	B+BnOpV0XADV2oDkhZmUMbKat/yHh8MBtHIwQQGf3ZtLDhx91oVXhIgSrvoQ7IkHE1DVLP6pDPt
	JDEHdkOSmRriUfmJQTKWRTVkFTyYAFJ2Jv8F7wPha059l/sKnPgI/jXyiKhtwnjV4Cj3JMDtsw8
	wWQtYAuq2aOf4Uy9TiRQ4apt2S0iT362iP6A5KUU=
X-Received: by 2002:a05:7300:3aa5:b0:386:a728:6c11 with SMTP id 5a478bee46e88-3875211c357mr4360577eec.17.1796452771313;
        Fri, 04 Dec 2026 22:39:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:37 -0800
Subject: [PATCH 09/12] pinctrl: pef2256: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-9-8589cbd35fb2@gmail.com>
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
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
index 70101e3757db..53e64b85dfaf 100644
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

