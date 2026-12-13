Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145175;
	b=jfKR33ACiHLCat5YwScD4QUzuu7BKSOmvsXXHJ21zAJxLF+NRre0uRA1/VOxpsgjAcUJ
	 Tc+s0YkO+wgtIk+VdL02K6OPdVmMgsUhZYv+f0NLCgQBMPT+xzGupTG8vDGkGENgqdwXv
	 Vp2EhzA6RRZgzvA2HoXRWipIt+fIOnfjjggvvLGqv7NPmRgkOGpXAmqBFamHGRvu5sCdG
	 XjfOGGoeU6NvQdlsXtvfUD2Fz/6MSk0pgvYybZHIm1jX1wiYzFEEQOU0RkoFrrO49cDxs
	 b3Fj0aWyguxdTvQwwkMXU3bJfm2krdGwrCJH85RfpFU2AzDbhLXEc90hFWFEuFPIpDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
	b=wZhysl/CnRulqkJu41Im8IoERjQoOvdHH4I0Kan+kATqgY3joY2jP6CfXce5AaYyLECL
	 wZKYkTlO1S3J5gPLnhmxfnjnBx9TsSTJBGeY3dwO6gt7Mdd0JOcM9NLrP9MDPsKfxLKBE
	 gzKHTX2sF17XT2w3OhNRxMrO5UwpkhlLTNUBR5yBMCyT8s12sOnPvwoqpptPFD/jJ1oLV
	 lu9135PODi9IEWtEUAxKy0ePn4VWuP3S6Wdu4rGsF0zDMBfzy4xh55WxiFzDFfOAx4yjd
	 XKmwhJu8/AYQWTBgcUbEq/uP5+eaoNFSTPm+vARxVccK4cgtiTrkHr7Ddjn+astlZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPeP58ss;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFE4606A6A5
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFE4606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPeP58ss
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso3935361c88.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145174; x=1797749974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=dPeP58ss7Tzjs5DMiEX6JhqPlKF9sCwuLEwk969c7dvVseqF8iG+CBXAbacNw4Kig8
         Cj7SeW8LKkWqO/Q8ddUahb0q4Yqp7Orxjxw1U9HQU39x4IluiYrvKEHtWhML+A2uxFr5
         QetF7Dm5B5HtyIp+FlDcEPXCFAYBBU3c2xofKzYG+ZPDNz/HpgaKwsuFWTi8Ho/9G9Tx
         ZBfHI9ipfgNxUXfEWDB7/sXjG9o051ltOX54YSBVERTOIfZ7XWq9kESOtP+fKIMpO3vy
         Rdq/vEaTybmwU2l7duQ3WOchWrkMuu/TxMTikxUjGuVfkiwygv/bTiHn1p4fuafFLRU8
         851w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145174; x=1797749974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=kv00KrdGCFxFBJpyAgQ6RBfe3hoJaQKYmX9+uymaiMv1qHpJQypoZX6cOAbZqlRpzX
         TGYbDSfW/PV7BqV9gcakeP0QjbKqNSA8J3E+dWkHAGmIXGwePQWMBCxh0eUHXqr1V/Ok
         oVFIWEGKBlbnf5AQh2KswYeZ28klkM2JXo74hKeFqe8xdrMaJFYYEqKO+kk3Fmd778TT
         gbmXf0ah+mb5QmN19T32R255VXBCkK/0MQFg6GwgP6SQQoGgBFbKCUILxflUOIiLMnR7
         pSgk952D7LVr73/2O+mGjdj6wlTGUfEqPP8+Pn9F0IcB4Na9ZFjK9c4MzYcTJiPdVqWu
         Fycg==
X-Forwarded-Encrypted: i=1; AL+hErGiUX0EIELJC19XXz8BV/vB7SxR/4nPVGJCkBQIUM+8Y0RCupCPt2NoP0wUuZlVCGjqZlwV+M7ukHDtYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uErlZmR4iasReOWqL78gFeN7/XXhSPeFK/ga/ODsY5fU6sp1AsC
	uPdn5QjKEb5TYH0earFhFtSz6ePVJXgAJXTCHT/fhCgxI0uegzogQF4n
X-Gm-Gg: AZFdTZdx2jsUs/Mq+YayXEsiG/9cpAYX9q0tbyJnLUimRQLyQrqEJwiIJB9GUpjQHFD
	QWJnqZFO35hTT9pL/RA17gCj3uE9YHzpk2rjzjnEimw7wvr3fJEomdLNo9gdbxgqIE3+BJKDImy
	kbR3Sa/cjfaYDHoltcZ24XRKFR/4vd+go2qjGJotWOt9C9kXKezuGYd8IYY6Eegp48By1OrxYqf
	8lrqgPlkv+trUzyoHVPRiEPVuXzpcUIZsa4UO3PAdE0b3t08030t2jH7s64fJr6QMfTEvKIlsuA
	i6na6LcLlcbOVjvKF377v6MAyPQVu5IL7ApkOwBRCFSv4dJ6906XutMZxNGkurLDzWV1AilrDJv
	dB2d8irfS+eGMOeGHSKxt7cYcTngenNTWPbHU5lnLSQUpa553hSmrm6k95YUF9aWUC1IwNWg+L4
	h0LudEVFJImFXuQ/P3GhAfN9mwzErKzmyiDMOzMQ65iEeQMoE6CC7BzW09CU6TVK3kkjYXe9MsN
	pZiLmujOKn46TGTzjEvHAwqWt6iZlGhPn2M0AbkbMcjxxS+LnBVqZaVTDHCl+cn8qI3lf6FrzH6
	r6Nnwfb/fv1gQuxCW+yWichZJ4b7PERxiKgwxVJ86xqzp+Sfbidc3rO84vC4KkwGvDzzv4cdWjV
	teri7hvbTPG75gqzevg==
X-Received: by 2002:a05:7301:5f09:b0:386:c850:1f25 with SMTP id 5a478bee46e88-389f638465fmr4933941eec.21.1797145173766;
        Sat, 12 Dec 2026 22:59:33 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:33 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:14 -0800
Subject: [PATCH v3 8/9] pinctrl: max7360: Pass parent fwnode via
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-8-17b2f02d030a@gmail.com>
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

