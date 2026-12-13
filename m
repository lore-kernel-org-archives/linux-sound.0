Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142516;
	b=HmMKgJxKJkimpSbQqN5t6vH/UT4WC0kHD7WMICjbSC42EclyrFAqeqFKA4wlS80SG5bn
	 CZ/oD+CxFF4KfghqmlEol/STBw6tziHMDYQXR62++croaSZ2mknHR1R3pZ3NJbkAy4B9d
	 bs4fyW0Com4T3nDp0PInSyjtC9LBMm+gpPURxeQDvuQiUOwfATIq5n52ZoJBSNF3k3cxa
	 FU+CIMpzALtCHMuQ76yRIAGbaa7+sdpCW8s5V6FLjUw3GOvODKxeABSJqhNIAF5pN4ayg
	 SRyIxL04/psqcmrPrRNXrzfOCbDkPOF56ngkdb+a8kaB95rJpUBIJ56E09imm3Yx1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
	b=eRtGiHfqtyi6FtSJvt5z4eprSxvggfH1dR3y9Utvbbf+cWL7IpaK6+cNVPFgzYW/UsWY
	 898AlUO1dmQZekaPH3ciiJBtbDWZjnjqjfMhbc0yFvBzBe8haysFd94CNpCsPFVx18z2y
	 AKFdTlcgIqWwo+aa0hHtGCp53zj2hq45K4dHcLDO5ywElyEEyhEBkrHA5JvjOZpaxb7c1
	 xB8BcATwIfRqbqCCnZSD1U1g052l8cwU+KWt1i0PKqdC0ScpZxz986iTM4Edq9+QOZY/e
	 ldcLJgUYFYITnfr+DZ87svGURZsJv3ppc3GBwkDjtyxo/gKZ8K57CMibJLn+QFMFGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpbhcVgh;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2981F606A331
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2981F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpbhcVgh
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso4202662eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142515; x=1797747315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=FpbhcVghxeKb3P4tUuINzAwNY+u2DS/Hwk3f4HSAe7X35TLvhvILrcLeDF3W974xiD
         nXnJ+0y9rjsOEpXo5v1Tt9J3O44LU9gsJClyuGnSLWXukDeSTAkHPSzKjjpcfuTqUHZ4
         uBx8NjA1fv1m+2jXnskliZvs6tfI4VL+/E7/hXaDmjx3SZ2jCLPn2xesHV7mWnrAV6XG
         /TYOKcexGvAoeMOl/dnoADkdAz1fv9Z6t15qO7hPf2sd8M5p0z6mlHGX9f2ps1InKxuo
         kZVHJMlQPyGlFleLXaUixWWAlD1j+d5/l22szPnTCWzFAJVqVJMvMFgP+UxDNJeqbof9
         jPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142515; x=1797747315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=QNd0fdJ8SZ8F7NiEih5qazjj0YDTPcfVaDiDa1qdjatRJkaRrny+RvUMZBTEyzWd8+
         JBtP9g5+bMuU4QVxH29jaVdrHs8EUO5u8iC9y6Jc33iicn7KL2NIMwAed2bInc99zYYJ
         x06/i1OFf1+0gOaM8GIZ04j9Wbt41zXz7BHiZ0YQGciJiyHw0xlpQVr17JMFb/1T5JSf
         ynLJJsjTaCz0Rbryo1ah9w4ihNfas93JarF9wBRj6zanNOWXW5k8bAh2d2yIgsf+6v66
         gpaLjhUb7VhejHGYyn9NlT39IW1yOb9XT2ueTNe7T3tIwwxw+mSRaFIJlfNrgfwX7gB/
         +T+Q==
X-Forwarded-Encrypted: i=1; AL+hErF+HQlv3ippv3L5G3CHRx7YwWgUfOtbc6JqzoJ7vUm2BxmbSnrWYHC0T+epzjxNZVdIpzH7ekTUIePLTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWLitYtRAmJFz50EsoWQgxRJLNnyMw3XLBktXaLLIa3LEZZDA3
	cDFDiQeML9hCtlbk8Ay6FKa/9vlVL7UTqkLmt3XRn4EXLRR3dMeTJJUJ
X-Gm-Gg: AZFdTZd6boSf1cYegA5bQ05qo71k2cgLHK92y6j5512WT+PuU8rDfOG9HeYs6K3IFkv
	cCat5svDiTqZ9ayVd8p81iZdUtZwur+BMyqFiwkQVEOSPupdUl7+//gekvsIel0tPgAxh17DSgc
	GRxa+NM371AiFiZ4McgCqZP1w0tvKqoQsQCmpKHYIXB2CoFiVWPb0AD1w9b4X67hgfbp0XuFX6G
	8EqrZf1WWX0SK21b0Z/NDpVOesTF9FsHv5geXiJ7I03taAZF1fxTuOab1ohiW9x3STqYYtVkgG5
	1KvGTa9U40NXz//1QvZOgI9kRHL6Yp1b6sjllh2sxcohuI8DonZYu9Hl3BpKRRun4dlr0D+wZyZ
	uRJZVwsZFrxDJz0v6+nBEP6VlfhmbklWkXkQqHkEGEVviSHYfXToXvEHVIL0dkGYCLe0TwvZdyV
	f8c8wPmQJiPdFCVRjKpLFBX+9D5491pEpbEKaLsI7Fp4apf4LxrNmIC2C33D9HUkmqX740aAEi8
	llzffwIdTpOsbRotKjmvw9rTYQMjlWLn8niOCVqbadpukL/VlnVkzc4Z0JrM7OheucaEtXM/034
	DoaX3Br1nW1qgLB1Qn+BsHjQixzpH43JwpRK2B48XAR0nACsdrL2OZj75na6Ys57QN0HnMK7Qzy
	k4pGJASqaODOaV527OS1q6bI3ad6j5Vvnr5T4lDw=
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr4010280eec.30.1797142515198;
        Sat, 12 Dec 2026 22:15:15 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:14 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:50 -0800
Subject: [PATCH v2 1/9] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-1-f5c24be62f67@gmail.com>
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
index 53298cbcc5cf..587378d4bc72 100644
--- a/drivers/pinctrl/pinctrl-da9062.c
+++ b/drivers/pinctrl/pinctrl-da9062.c
@@ -250,8 +250,6 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	struct da9062_pctl *pctl;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pctl = devm_kzalloc(&pdev->dev, sizeof(*pctl), GFP_KERNEL);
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

