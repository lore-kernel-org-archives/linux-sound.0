Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452764;
	b=TW+5foxehDIlA3UPLqgoangLXHqSKy1dwKg8XjWO0FKygQzOUckeIzeDgH+t6B2zp7l9
	 jFQZbxztrynEx8iLWYUYhD0i6/3MYeTi8yqszOc/gye23yuBu2QYYWD12qeLDpBN0yaPB
	 9Fiw2TdTWIjHA5aG53QUaN4G+eCOcZREPV2aJmPAKsH6y9+WWq0MgjPKwnsm6MQgiO10O
	 TqCcQxe8rfPfS7lZv2BuXk4R9OaZeIwPqZQH4c3Nvc4m9/Kdewu9zCFrajJ/3gz26Fzg9
	 l4/Kp3qyzHVS0nedfdGiQ6pjs5QDihYBdI+NPHhvh5m0L4EJr82Q8K5q5KZA7o3c9TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
	b=V5BGIz3jL3KslSE2Sm8SAwBd8Bl5vIc7F1v4go1TG0R+M40MJlADHFNzUDus+elt9LkK
	 x29tDfs/hPVCbRRm5ba5cQSmmQ6dEsGFttJWy+q25yM3KvIWnW0BoCsKpuzR4rb4h9arp
	 04PuaJo4+LHTYVvhU93tE0XUtqXXpGJBgBJEtmeuIr58W/iYuv0LejoPJRn8l8KNB/iMO
	 TgVSmlZJq1zePsoP+QKLGfxjEM/dwNfyJHGFsUu0AF9ATxGjOL8WDz6LhVJzzi05hA/bO
	 uImRSOlx13Uh8/FrdPzk4HgqhdrSj38ek90ieD2VpFp8LuIuD44ST2ixVvYFUhxA3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKw6cpZB;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CE8606A6AD
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 06:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CE8606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKw6cpZB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so2982703eec.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 22:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452763; x=1797057563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
        b=IKw6cpZBnxbPdLAIARDqQZmtLO75eunikm9y4pmgD0Acj7n2Dmylb+syo58nFh/XIx
         rdXmt12kaQVjkAjWNlYaiIDXCVkxSlAtp9nZJ00ASXoCsrwsc8MVFiLvnGoum+d2Ra0F
         P4mbZPSQG6GUmFxqMyZfa2qFBPs3/uKKZffPqU5LDbzk1SwShKRFAiozg3GZ2RJUmCZG
         FG4hazx/VbNQMrrTYRhL9kuvHy5zuMglD/Wlm/BWZy78G3SlHMr4++XQ4d5YBGZoV1gs
         vIx/U4hC+tvp5MqHBnV37Iez7mHIR3u0jgpzEIyesKaPXyNUFNlUr5JQnS5UHcDLugzf
         RcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452763; x=1797057563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
        b=DmAvSnsBoigY9+CbvaORThkDZpShGhOPC7dzkYP/DWFWcp5TrFzGWdndCvYKogMaog
         y2OrTjdAGP9KXEigtYGcINHf71oC1PwOptHlcDqUlYC/s2ReLirUU01YWOhxjcccD5va
         KoFf1JCipouLYUSBgiXcp1LuQhjDQbx8+xd8Xp6laiZMmGrE7jPOk0Jk3oWPpNE90wPc
         hc2JbVsTMK6dfSD0JGibTTMccVEANEns1QT8nrF4Vq8qCVz9RMk9WSV7XROYo/1jhrLz
         dhB2tEKH6ss9Ca9wIR1e7nLflGATrwgJf1bROcPirNKgLcNjEJYnEcco4zdl23racZu1
         ZMxg==
X-Forwarded-Encrypted: i=1; AL+hErFbjp95M27pCuBSId0/G+pXOPXxyXg/hQ5KJyLXU9Ny9/vIEuI5cWlOST1p1fC8Hzn2QCvaE9zPXdQ95Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnYM0MesxuGff2lVcPa4l6mwHyRrhNVe0lwCh8X7ag/yPCyXC+
	FxQCyUk4Fc8eQMcYchUArwQVIVqsXQwT8xGeGEIG4qiJI8p4aN4htjQ0
X-Gm-Gg: AZFdTZc6QbL3Jm1d09scp5A7JQOaKdbjtGCAqnd+RJIF/U2Z2zQbADpO7kvcaR7O4ga
	GFiGeEHjNXbogqYB69ncZQqE0bdKHKAwhDGEed8hMe8tVgdnORt4wWQ5pZLWVYuc4jaixJ8Uh3+
	CkF2bQDQ4Vtn1ny8AvYcJGc6pTULm1i6C6iZNFfPymYW3Pwarnb+/xZ+0jcKNbYUux/zzJIBM76
	+FButOfBBqIzdVit8R6jhD3z2w10BnI/c88GyJqVsFHIcdgYkQIwBJ5Z191AgpwANbEetI1Jhyb
	ZCyrajudrXV4IVvq36VC4CbpoZJ+vqENyjgFuCgA8YDbEkJTOrjyT0Oa2kXaBTrTzp9NXxktejs
	zGnTAiH4otiQcNL2N44JK5QU72lsKKZCNo8qb2DMkvlU6qd34W8DeV7pbrwxZRxVSXSA8SCE+pv
	xTPcFT8u3BxF4cSACHKm5fq6mKheY8edIr1yrKHRPMBiiXJiSU5FOvyVuz9KmWlvfmS3voNGXjz
	KJsNr6VmIWBbleeEO1e/2N0px6RSPEvfVRLwY4nzGqdu2yyJutA5o87oNwKgpmKf7zGItEmhKNe
	/XfpKwMiB+mbvyH5Ti8vtosP+ry+gTROlswBQbk8pPd2gK+pbvh4NII7/GOkUEpxUCtThojdl+N
	wopvfwCf1MJYNFpx3Rg==
X-Received: by 2002:a05:7300:cf0f:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-387520d05d0mr4414928eec.8.1796452763237;
        Fri, 04 Dec 2026 22:39:23 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:22 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:32 -0800
Subject: [PATCH 04/12] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-4-8589cbd35fb2@gmail.com>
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

da9062_pctl_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node. When MFD matches a "dlg,da9062-gpio" child DT node via
MFD_CELL_OF, overwriting the platform device's node also leaks that
child node's reference because mfd-core relies on
platform_device_release() to release it.

Since this driver only registers a GPIO chip and not a pin controller,
drop device_set_node() and pass the parent device's firmware node
directly via gpio_chip.fwnode while keeping the platform device as the
GPIO chip parent. Using gpio_chip.fwnode avoids mutating the registered
platform device during probe, preventing re-probe leaks and
platform_device_set_fwnode() warnings on software or secondary nodes.

Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-da9062.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-da9062.c b/drivers/pinctrl/pinctrl-da9062.c
index ab62b802bae3..40a2535dbb41 100644
--- a/drivers/pinctrl/pinctrl-da9062.c
+++ b/drivers/pinctrl/pinctrl-da9062.c
@@ -250,8 +250,6 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	struct da9062_pctl *pctl;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pctl = devm_kzalloc_obj(&pdev->dev, *pctl);
 	if (!pctl)
 		return -ENOMEM;
@@ -273,6 +271,7 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	pctl->gc = reference_gc;
 	pctl->gc.label = dev_name(&pdev->dev);
 	pctl->gc.parent = &pdev->dev;
+	pctl->gc.fwnode = dev_fwnode(parent);
 
 	platform_set_drvdata(pdev, pctl);
 

-- 
2.56.1.987.g2ec0ab4260-goog

