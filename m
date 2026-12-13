Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142527;
	b=Zi/fW/v27Wy7N4elkpgL7i3ogIqVBIz8yT935mBaAK91HnDHOH/mgO/YPoGS6ETNJIt3
	 aHAUwSMc0cb1AQD5G/kJp7kvyX5RW0Hc1vVKp4ABDiyV6kNk6LsONszCYHqsTb3J/iuJG
	 EYGpvRwuImko10Nd1ol839QnOY/jlLX2JLYdYSanORqqVuxfhGERZHF5o7hEMOY3cLWTs
	 xufCmLJodPrQvBu2tscYxab46sQWxX1pMcYMBAe/QCjnDtgcsvkn5Gg70VU8RGpLDMsEv
	 u+BgqRNlZI5hMSZHitoTm7uLfmPf9XSuQWinklF1volcEYY4YmxXVe86rgyJI5BQYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
	b=KnytujZhEcUF/MC3/yIwmrnXHNK8Xe3ZdUcmxe1AaSTLadhFSRw70ftVOMHSDX7xJIv/
	 +voy2mhpQzwgP+gSSTjeK0+v1eeAya2q9TaNYxoRiqJA2ESLuYSu52junUpyoFiWGnUhT
	 Izc69zEWGJjo+XdO450+OQR67QHxscvC+O/y1QdLQ7AgzbUQfwZ5TwysAoZ9l9IOBM2sz
	 +QNJlKdEAvpGTqY/ZjUCx3muOn8z4mUrL9czCjI+h3a9B51+diq4GduGOvamGWXk11Psr
	 BtPMPqLe4wXkLXQOUVoPPBkMW3y9SOp39ZAuvuehsTUdZa2MNNDOLVZQmsoryKcNQrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfM1eMzJ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB92606A6A8
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB92606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfM1eMzJ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so3453451eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142526; x=1797747326; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=WfM1eMzJQKxLyrcN8pTlFeGqiCAhVGZwGB4kgbtT19ZAtGuWJIE5i2P2U5/ihuBvbc
         W8Euw2h1XCefwyjz+iRauH3bms2cS2/PwcaeenU0eEaYB989gHYmcF3DKHycQxk4Lw3v
         GVIfNT29sGYkylz/GSy7G4PRxQrqX2bF7/tgcYOteOBP7vbOaHQHCgubdM7ECB4n5oy4
         nY7pGKdcF32dZDrR3bHPMFgPG1JQ2vkjK4bjmbpJtuV83EYx/zCxZyd2nZhLDWGDRy20
         dRq0YKJ0TgtITTLZOHCQUY47d6XciofRqFX1OC/jeBsng7fMDMFB7yJn8HU5yl7Ps5Ez
         KHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142526; x=1797747326;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=rYHOckTlt2OcQ/+RkK0Mr+KcGFRm888eeMTeG6m6Dc2I+Q/BIGadC8T84J094NEuu9
         NJXEFoxd1DgxnT9jT3j/7HMeFBlgNlJm62eFYhU30/ES1fN3qY4NqNxLZFh6B2S5bmIL
         OW69IibC80aj4FsQThU8SJ9H7MMPphe1BS4to3XhJH+T2Z5CU7TORsPBN2fiAbEZpzdb
         P2sun1aledTOBzIqMx7bTBthY1LsyO+dNxKMCoFDn+6aLXJQjiBWpiCHabgxpy8tI4ur
         +TppQqsNSvfhLUiJJJe7JzrVqe2yIgKLtDC5xqo+MrC+2sZL/WEHYqEzOMprcLVcsgh9
         amEg==
X-Forwarded-Encrypted: i=1; AL+hErF5rDq7MyuXz0JbbH7fK8PnOzrR4pyLe+jOBemf+djk+8CFP3WkHvw8CqrgRBR5dyN97YM/dQ1Lp1xIFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeVREjgIkC79ah7yuHj9ebkgj5mRFEvyYSp1Mw6F1GlgB1iqmh
	9URSZMBTwPff0TTqXR5P2p24zEVLVQUiLEtdza5rklz+bOClltVlIUym
X-Gm-Gg: AZFdTZdMw1RvGmJnvhI/1LEVtwkXNe+e4AI3o/NQC701uqm7cMpRdhDZM/eF6mP40yX
	2JJ85W8+GaAkMkszfuvNZEvS06mCqJVCIe2DIwwJPtRdOuuAKN+4M1/lAuJBOGvf6xS9x0aPe1u
	8o3fmsTHtz83Wj+ZhGgjxfoMRHPKcVM9oSFQnuNQ2ynB119dJVotarEG1j3zTXdrpiwp9llOigg
	sMKKjZH0dQ/4/PmFEPMW8LyUBFXXXW73ObyPfa7iyNPoGtzHzEh+0qoJI0d5PE+q5wt5ux+dA8l
	799qnPmKziapiF8H49VaJkRWKtXXEXfZ/nF5y9dCLF3vrNm2GAQJUKqfIy+8Hvkx2NaN1k5QPm7
	EleWW1JyC44jYbr/+exBC96jDYO9T632L0uid8kSXFmbZ1f48lP6pliPBBl7/NzbjFCAQQCElFE
	YytxVvDjv2Rz1jnsscpXBswvTs37pRwlkaDiyGWnfph4Pzy6YjvSqB/9+C9up5ZDH2u6YouR/nV
	4G1VdBzaqFWDIxQMCAxleqWr6kgzfLfg8bI5zsqJm3F8fIKME5sjDOYsKEdLjEvBrQdchj+Rnfo
	8hPzc3Yc6ihxnMJRFAuzweNVhTDhx7kfpyTQJb2G1q2jV87nRaAFbD20xHWEbljw1Z3BzTMNiBw
	WS1llWfM+0HayHwhxmA==
X-Received: by 2002:a05:7300:7b92:b0:387:4814:2c64 with SMTP id 5a478bee46e88-389f6428ca1mr3990453eec.24.1797142525836;
        Sat, 12 Dec 2026 22:15:25 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:25 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:57 -0800
Subject: [PATCH v2 8/9] pinctrl: max7360: Pass parent fwnode via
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-8-f5c24be62f67@gmail.com>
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

max7360_pinctrl_probe() calls device_set_of_node_from_dev() to copy the
parent MFD device's OF node onto the child platform device. That
mutates a live registered platform device during probe and leaves
dev->of_node and dev->fwnode out of sync, which leaked the OF node
reference on kernels between commit 7b5b51b2b05c ("driver core:
platform: count references to all kinds of firmware nodes") and
commit ff4e64e69415 ("software node: ignore primary nodes in
device_remove_software_node()"), and underflows any secondary software
node attached to the parent OF node during platform_device_release().

Drop device_set_of_node_from_dev() and pass the parent device's firmware
node directly via pinctrl_desc.fwnode.

Fixes: b4b993c0e394 ("pinctrl: Add MAX7360 pinctrl driver")
Reviewed-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-max7360.c
index abfaff468bad..9532d4612cdf 100644
--- a/drivers/pinctrl/pinctrl-max7360.c
+++ b/drivers/pinctrl/pinctrl-max7360.c
@@ -14,6 +14,7 @@
 #include <linux/mfd/max7360.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/stddef.h>
 
@@ -190,10 +191,10 @@ static int max7360_pinctrl_probe(struct platform_device *pdev)
 	 * This MFD sub-device does not have any associated device tree node:
 	 * properties are stored in the device node of the parent (MFD) device
 	 * and this same node is used in phandles of client devices.
-	 * Reuse this device tree node here, as otherwise the pinctrl subsystem
-	 * would be confused by this topology.
+	 * Pass this firmware node to the pinctrl core, as otherwise the
+	 * pinctrl subsystem would be confused by this topology.
 	 */
-	device_set_of_node_from_dev(dev, dev->parent);
+	pd->fwnode = dev_fwnode(dev->parent);
 
 	chip->pctldev = devm_pinctrl_register(dev, pd, chip);
 	if (IS_ERR(chip->pctldev))

-- 
2.56.1.987.g2ec0ab4260-goog

