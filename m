Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452776;
	b=p8izcB7jRVrljpEWKsU+RhmPRVYBmAGM/RpOnOIYqc1jeUJgiO2Cj8kjRr4uRwzT72Nl
	 hSgW0hnqIdlrRw2nxg0NvoUvM3KzEQeDkfy3WJ9BgfJh+7L8N36Vr8o9NKKZHWSc6cbae
	 BXZwOUdyZlu2vDRpwzMosuTiu3Ap4Keszs0wzwaPSdgcXqz6xpDjyn2gAf02bRAeXFsEA
	 h25rav3C8tZZtQZO51bm34ylJc4IHDtQsJ1jARE+RPyovc6BforGNMyBgPGk1sX6AHtIY
	 +gYmaJa8Da71H4Ym7HdolSAcZdmqj26XPRGKX1XzFNfQQHJ5aT5cWYzal4tJBY+4yFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
	b=3AsixyH2pWM4TxtChODSu10c8M797FRsddgqrACLh48WLSOGCBFrQCJK8AhuIOWufEeh
	 WyCuf5r/FOtSvzcR/av4FZQl/elMDtrXE/6bKuaECwxNhmXiZc9sUZgK0wFdHvGOxT1Vl
	 /Spmp9zeaR6wevEVfGDYya6iy6hvHhfPPv3tinXqRuJlo+yz7bEXRj6h3UL45m0ZfMkXo
	 CS0nAJqq1HAuUOPtzRjgX4vgZoRRUL/uMommFnxELoLmRsnTWsrET1UL9F/AmXoubA+86
	 cSkVQx8EBSKUyyzoBPTrWvvztFP+w3fcZ2++w/4uwvWAUp7a8YlGkjo4URHFtHFMwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3scDI6u;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882E860A381F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882E860A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3scDI6u
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so12891eec.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452775; x=1797057575; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
        b=X3scDI6uyxeAeI/z6FUpHWMXAn9yJEsZIlmUQzmuaZ5R8FA0uaOWXOfZIQSxR/nKHs
         pxDzpxTZP3cHrz9uCcEpDYJUw54fVjV13iypN8QHOQ1Gl+SrvwJY2kNnHuR3j0mdrPwB
         2pZiNAoibJ0FbJ+71FXetOj9tBErqA32PkJSZAU+PEQklBaObHX/0LIMmQfOnWGlvOey
         8Ry1oMcHFeOsLZnXnFXLR2RHRg9eKkhuATZcTwF9qU1Co3akQ1L0mWjP/0/uCWWmysN4
         kgdCPd5SsUNKUz/RFqVBCyawIu7yj+fgW9N07CDzrFK6yaMFu6lo8CWyEVbRxGGauoM9
         TPng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452775; x=1797057575;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
        b=A6abK8S+hO8OSJNvshHcbsGVERJOvx/Mh5F9v5iVb0nAQrQVmNc9jSYc+v/Dbkbf9Z
         QoUDpgjesXtnoKJm1Yp0oiLEMfP0RINyIp843Au9IIqzZdr4jlkRpygLhQsprHNlMsCz
         CbVB5zjR48leKe/v6XfhmRc9Ck7d0g0fuVY8DN+NigUd5B5hQAakavi07Y+7pWy0u1Qx
         4KkbekGjlPEgEUHXZHZGl0Yptzk8eQXjObK0YHNIV6sVZxkcy7/4vWBIK9m0TTdwe4je
         oMOLHOZ3N9l9e8uUNcsJ0p544Mm/xpp+/srgrdYAPcCV1jNdFWdsd+C/1KrvhMSMu2ZL
         iBow==
X-Forwarded-Encrypted: i=1; AL+hErFf119QrYdyntFugfu8p5zeW3/Zww3Uk/7ydMW1txs+7NPCLvX7NdKifd+T3iLoAad0TURb6kyn3CEikg==@vger.kernel.org
X-Gm-Message-State: AB4q+uER8/7Lj+/Dod54SliHaKT5UDRgXhgm9mIsPBu2a9LNAFoArCnt
	g/H+82h+dwxGgStwMLwUe8Ul+eZCAuzfSl0ALeRBpg3daUnY9JslsW2G
X-Gm-Gg: AZFdTZfhp77KbLeQiGWmFD3RTihxYBaLNk3JVTi4KFRFPAMHnS/+cTIHCnLYBwEHOvj
	8gAYPPXyF6AyDUuVVMlEQmVFwb12SrhbpXwkTCxIRCTvqrPfxktyHcFbq3S1Zuyj+LDazcI5tWQ
	wVKfMA2U1RYx+FDJdHnso/W4uk+Vpm7lTigpsMaG8Im52JXsG4/k3Q61N3mEuO5pGrRTRGl+JWs
	kbgkOCi3MxLkF6Un0UFJmptE8OW7v2ZTemC5ebMaGgVkEUtVBh88k5SqF2Re7pT1zH+DRyZUjdt
	veKp7EibktceALT1iRCKU8lFzlnqgSYzXPIMjQYiA8F6r6YFMhzDfN3DK3CMT519DJ5y7PQbSeg
	/0Y7jyoZ3fS3VR3eCdVt67+6JJm5nU8xLTF3CjzwUjDoQoL3lDblV66bhyJEub2tDeCUxkVtXmv
	n5hEp8UxalkGTzmg+NVOzDXUHolVYASQvcsYbIIQyTMFPJU9ZmTwrUwOh4gPniGtJckK3RzoT0N
	viWOmOei00D2ui8LvZbYLF1ZDBBQBcwwWHOUvVgP3Wh2omDtXfXa7U6WPsnVW744jJYl9RYAqWc
	YiV7p0Ly0vDGGNHZjhOslEQJFVcs5cMpRTC6Vuvy4fxsLGLMkOxQBA1FW00LLBdrqwQE0cvIUjU
	rSrBs7O40FHtpimVaCg==
X-Received: by 2002:a05:7300:ff42:b0:377:678:2309 with SMTP id 5a478bee46e88-387521142a7mr3830681eec.15.1796452774633;
        Fri, 04 Dec 2026 22:39:34 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:34 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:39 -0800
Subject: [PATCH 11/12] pinctrl: max7360: Pass parent fwnode via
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-11-8589cbd35fb2@gmail.com>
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

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-max7360.c
index fdf2ac8276af..dd2ad55b78c6 100644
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

