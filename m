Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145165;
	b=N0cd0l6cMshl6FfpCu6dTnI9Pu98LrgcRUWaJBPgPGTqk5eXx/xmGK66rrYjCwBLvXY3
	 nizQce/tfv9G1GjblwYF5x62DePFtfso4RE6Sx7LYJc0j6cwy5zAQsoMEKC9H0EN36TKV
	 kl4WBtIvwLLVTQgm7LoqJrANSJNDvM5moGwzWMQAY9kX/Mca9gFAhDKOdBpJKNA41Wynl
	 Ssx/h9q5Ecz9yfGVEcQXe7xCKcjJGMIroVN049ff4/pnh8U5hxTpZr96xrJgB50QBdtlz
	 PUaCN6YyTUqzjda3HkwH6fZaYvCntAU4/3hR02BMgzYHMmowxJex30Vr+bQBqI91v+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
	b=mzSi1y++eHYiM8fhuapQyT5SSM9zgV+EuHFMeXFlOGVOtdJP6MpdwQXUMZJ+YvwqU3Uz
	 iMmUv9wOdI7Slc8KS5aPRAnm1ytLsV5+w02fZWYvcp8w4sQPm/QY1cTsSozeW2WT+9Qsf
	 OTKKaHiOK2U3MH63aWS/+2Xpw1WdbzGTmcMIsNUTLECfvtWrg7M8fU8BNihzcm2cE2ZKR
	 FdT1OWcTvVQpOf7FOYPkyd8MGxs4M4p0n2j33Qet6Ljl5kHpBa5jl7/1FXxsOTGE2Cejo
	 vT6g2SfwHv9dFJV4pDyMXbcD38l0DFNVH6RVRe3ngOXKQew6/NHSuCh2OX7K/58FamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZ1eYo1;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64DB606A32F
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZ1eYo1
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so2975861eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145164; x=1797749964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=LyZ1eYo1MSGbpDp5jqWZg2pRjv0nLs+FyL0nFYOLvlffMVDYABJfWl8XZlYv2XjXF2
         pJI5MO8nHsvPcroGROoW8vym62FstJgvXU+bGm10aQMNczntW/GLDxjyYwxvy4ZTCOiP
         gCaWfrmzlgYfl8bNVem1KLGyV4K8ntfIuK84lS+LDRbPXiHvybBv8y5AbFmrVh/b6Of9
         hpgHi3hEsHKe9OfcNMLdKzKOHtRVw88iClXoO136LRKduiX+2r0zvGQJ+xGXq1rHgVHG
         Gkgk9Yg6yA7mzU1rwz3+j1Hul1gZST5LcusFr8AsGX8SnU8tSjC6kMhwQo1QM5UD44PZ
         gHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145164; x=1797749964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=mcoKHzML+8FlTlQnj1EefmmY0UUx0cyTq1O1I6euwjoaHMHv4SpLrtR8KiLrRKwnwt
         LIDpxejfB756Con1juN1wbggMMXtpELVEXx168Iu5tu8WO3NxohhCd4+Lwv1dUiqLl1L
         BIDkeY4/38UfiFB3SSjPp2BKOj9QHRkwGV6U/2jU99VCw0vPi870wHxOt8FVBDYsvoU0
         p0NVUKHqEPcwkDg1rUMqYxkNUAAyZbSRg2GeDqD1Z70DEtdTPVi9Mjekdtn11Q/lOWeh
         +0k0sZHTppa7kAUmRZ0u9teJ+6JN3osMmZc9PC+iP8F+gSd3UKAcLNnrzlnbmOeA6jXq
         u8Fw==
X-Forwarded-Encrypted: i=1; AL+hErGwA8bVmkMZLQSaLg7GiLao8v9SHnj2PKQruLMJ/Uz42JrJAiVkSrAok8ByvqRNePYfNTy7YO7PR+76fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnYE6ONF4FYc6RfVlZBckeUuX2WrNrfFy9E9rmsm/DBJ6K+82B
	CYWNybh/U0znGpEAzWRnu6R/+yG0wM7W45ST+7bLB7XJqUyWjld9E3iG
X-Gm-Gg: AZFdTZdEt0SlPvLBUPAy3FMHAZV0yo19USQtUm+BDXcR4JZ1jHgE26r9pKYzmWvMA/J
	adJAS6JpGa+ZXtoM1q6+5wWnOuMEjSZ/QxITnwXs72KPyM5ZfSkoYtxtNtNNfTAYngxqGkL1jd9
	bDqcw6HYsNi+GvWReIpctnvVoix4B/rTBGY6rKrZofEXZBE3p/0PxRiw5QLbVNrgR8kk13uOGG3
	RVtvOUiD1p9KPNdvBn8SHUV5yfQN8mKj0WProfYkwnnUk7RBFQTyXcPXCSQAiGWoFFJXqR3dBBy
	NnTXLyrPdRfwmsq7bQomnQekVrInMmtkGh2QaC+1fhauQwKn+KEVFc6btbLLRAIjLM5JvXrltAx
	aFZ5aRqiqaOjMgakAz0NlX+a+R8Knw295a11rTHZyq21CXX7eYld3/yLUJLJqxKwMY/ZsZiPEs+
	K7XwCGR2+MhrbolvXemo8QRBWaDEMOrj4EXRj9MvQS0Z5ly86WxDGGWgls2GS8reo5YwdStFVzq
	kVtYBt9LGj9t9jgfT3ljylDCeL2idkxQHHYBgEzSF70iZHP91HI/3USW95qtTXNwCVasTPzqaEL
	6pmEk1JajiK8MxigiqIbe5/fxaqq0Dcw/GLEC44nIsAD5nzx+rj+TnnDn9kZHMHmM4NzSa5wzWd
	+KM+/IBLZGKVxj0nSHQ==
X-Received: by 2002:a05:7300:30cb:b0:386:548e:e533 with SMTP id 5a478bee46e88-389f634911bmr4511059eec.18.1797145163797;
        Sat, 12 Dec 2026 22:59:23 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:23 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:07 -0800
Subject: [PATCH v3 1/9] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-1-17b2f02d030a@gmail.com>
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

