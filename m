Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142522;
	b=jSBk0P55BImPVQBg12WyO7B8lP4UP+hKS78iDUlPqqDfE7beGUrgyE0pCM1CaCd0ttvU
	 cclFHtEM91Ea7H5jDYpKd+oUvZQ1c+IVtE6omqtV8SqsE8tGIC6F9wOSd6qdn+PkFk+vX
	 UcmtWOVFroqmvNmGZtUPPpS75Ruo2wqaixdX0TsTr24MIfuaGImT6DNaEoJ1HrRyzR1V4
	 2ItWnQdOFw4MnZhMRB9+B82ddxbMtvrZlddmRmTE4OmlZWmoCgItHVqoigOwijbYsqQ6O
	 WqjEmjppoFSFEovm6AvnsNBeGCPUWST54zBFRB8jvs1QoqxzsQgZGj4ZvrGDxdOA4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
	b=XG2f3yNcA+YbBWsrhdNxobnQacCGYdz3lmEOScYT6LVRrYYmKAE7Vxgp6sLeoChdzZQp
	 EmHmhI55cuUYicP7FkPoes9Cv2x5VPiVcEmgZe2JuQfYT+bHUs6rBC8bJdwFmX/b+X4SH
	 YiGhymp01kHh2pLYS5f9GaG4o2JEX7p/mTeHFRn6XaEItemhUpAW9mOluK9iwANoFw2rV
	 R7QmgU3aXT197zqHZ+TmZsgKaAKyeUEW9BiQpYMqUdVsO5srRHGpjegHOCxbnx6QynRHJ
	 E1dZRRDJ+71jPPSYvlGJPSTkQaJKjuarwo5os00QQltMTEoHhCFTh8+Qzss8GWVwQZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSI66GJa;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CC4606A69A
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CC4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSI66GJa
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4202729eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142521; x=1797747321; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=FSI66GJa+tN8u7vcq8FDv+oeCUKkDbWGssVF1jymVUJqIME9qbK2ERuZVh+4mQ/26c
         oWVa55UsEX+rKQGWaVhgNjXsCAg+/6Z/Vc40JF1CY64gG1NX17nHf9wWBilYEkl6g4/C
         kd/ybOWw3E0zoG6yF6AyhMkbdq/fePXkEavvpqGhctY4w6lqhfnTgmXdgIU5Aq5IYwkg
         pP7JKzACFbtw4maa2Fby9Uhpmi+IY3Y1+MjDEwPcxXIgEng/MNT0UbRZRP1rF0d93Art
         Wsn/nScKR/fHJC3m5KPZp/loKQwn0+wX6JEzu/0KddKoxgqrxQGvmvLksqjsYQrzPOjW
         Aqjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142521; x=1797747321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=gZlISsUsqUIC8ScDFBrUH3tvCaaqWsP3yCBUhlOyw7dt9qJoA2YXSpJVZ1SUMsO0qL
         h7TWzG8rGuw6/EKAeZcxiPegRdRsT5DDwVxK8UuyWh/9sDjVMAFJJUAX7WaeY30oOvK5
         OacCDHArZdg5AIdDH3KBrw8PZg2GPw373IxMOEIExI15vAikkDwVm7EzOVl9CEi5V53J
         o1WfQNQPTNBwMPWXSbIbAWrHBM6TA/v0uoI1ebPBbqRIcErSGt8L3zn3D/z+ZMuTbj/p
         yC8S7NLJggM72ACEohJP/SRkuAHfhqoQytXKdGAAHGE/LP/lF/PjteURPlTJmGsvJyc/
         e1vg==
X-Forwarded-Encrypted: i=1; AL+hErH4lPbP75d+ffIrrYGcRUyfHwci+LEdk45+WSwVJmSNYauOZZpKadVE6gcmJBGkef4nht63dF1KoZ7UDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQYvbHu/cvL1X2gnrT6y2Zs0fXKne4hh+8xVX3bBY00o+6NIU/
	4HiI/JIMXidr+2nQKrZXxdu3a+QRcAn9nGpR1DC3imLDdPg9zXZ7+bQh
X-Gm-Gg: AZFdTZeGjjdroPRygaNbQ61YCt7mMR71FaaM5IPksZ0yd3bCEL2eVKUSTRVm1gYn8s3
	GIBci9oceTkXaGot7m9SkcHc/BjkT7mnXyqDut+46zVdGdp9o0xKMU2F0oza3LPGU44PTaqZp+9
	FHJrTIRCsURu/FpRn9mA9xBKrgWTyem82ps+kYsKspx998CdCFNK6WeJbZSzJi1hhPf44X+5KEv
	cSCVum2UzY8f5k2hZg1Zx/oHo8AArbEXYbHntbx5FXWMIr8gI015rxRRzGoTgcIGSvpzqETxOUH
	vk/amociRdaqYcDjbSFBdNFxYRZDyskfT4FnZNP+vTQIcwUI1wWaUNBfBvKRy/FtOSJ7SUyYpHp
	7d8a5LPCF59uBTq1YRVHSinunvblCP+1DOSAzDJwcXsCUG6aiAayEd+L15+t9xpxQmZOM0y1KH4
	u8RJC79glMdbIZa9w8UmO2yN+36nOsqoYuiR1uguXpZpvIa61YBhyQOxoItq4+32N1f1yBttzsE
	YVUiXknSG5b7eycKNruH3Dlb8S+TsgjUUOUtbEvTH5jjAzHE8iKp67WeWh4qZWv983DoFMibGYf
	IUIpXuYpvcwSVBga+NBem62j0ZwGWrWygFgG4AfqWkYQa2V7K+a+RNWc+Rzq6bw1roe8qDwll7O
	M1QSbfmxrm4Wrhfp6Zw==
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr4339872eec.38.1797142520968;
        Sat, 12 Dec 2026 22:15:20 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:20 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:54 -0800
Subject: [PATCH v2 5/9] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-5-f5c24be62f67@gmail.com>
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

