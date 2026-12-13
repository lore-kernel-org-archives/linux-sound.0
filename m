Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142519;
	b=4dvKrGMdAxB+VIuRa01052VTRQRHcF5LCojbPzQ4vZJtZQ8lgCulSCYLqCWPk2XegqYo
	 xObvql2dfbJts+Q/SBp6NWNmEqsickKVkqXhZiGCG4Z4mFKtzil0eykPVWXKWzXjlBixK
	 6E0VHU5ochTlifu3kaM94zyk0QBJHV+CNzNt1QermZ5EXYUEihO6QfovyME1lS6kRFAC2
	 hn3bv5Ntc93oHzUtta9maiW1fa8jMwOXt986KZNZhIMQR9fLz02NJ4UxgfpznBkcd+/rk
	 54paEwMHnFhds4x3Ud2sX6Y6invwv4+UtJv9/xzECrIjEeuV0r3hM5jXySYnBjSpmWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HZFXd+/0FMSluSsnz759722t+MwHzqmcol1j0dcWLG4=;
	b=SctTqlH/pGMoWxG3MipuQ1/cRxSGhpkk29wVPY++cQuv3ICW56c+eMWvJ3OdKkhbYYcj
	 WqjBgt7hTrThl3wazVDWnpxbL9bqljRSxRRYocb+9PZw0t9I1I0r/olXIqwWsXNjoFcQ4
	 XeVp8T7wXQ3quysgyLTTOdv+tGYHePvfCnKrQulYkHtUff0+LNlKjPwOqqSvgPf1NC25E
	 Kbqh1pwIcbQyMSjEcz1Y6vHTzfzEw4Ms1csLi35gw4rsnGny8oVfbq3NszTN22a45VZIP
	 V1UxWbxOizxNtD+qWGt/O3ZLJHsFoqgBM8B3Fp7JWUp9kxSXZPm8GOUBh3OaDJyxRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUkUl1SF;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B5A606A32D
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUkUl1SF
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so3581802eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 22:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142518; x=1797747318; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HZFXd+/0FMSluSsnz759722t+MwHzqmcol1j0dcWLG4=;
        b=yUkUl1SFhoVrjkZyMPvbdtnCMWLx5VG1NRSZB8uHP1wiljkJnVK8Sdmbp8Pn2PpCxA
         Fe3LeGxNayKJU37UfuIesHxI/6OSge3jZqqRwclH4OwY1hcEBDaO3+l+ctlOL78EJxE+
         HBzy1aVm0yp0JvqKG9YruIoy5j4uAK3lJngLjofuwDeDpCMImpCa7DCS9o0hOoHncxkz
         3reMVhAz1A4lSQLmid3OynG7Lg+CRkWdPd7KyuFb5+7aEeIHoATAKzd9ABzN1grIVAuA
         +/zKAxxJOoYzgwo89SlKXer5ZHc43cfjfWJjYXqCbDf1/UxPXsugxemx64HQaJdpDxcC
         xklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142518; x=1797747318;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZFXd+/0FMSluSsnz759722t+MwHzqmcol1j0dcWLG4=;
        b=x+IGeOdFx13x9D46AB7rzO1Dr0omu+vJKVuKmWQ3GXViVhqzqEftJb4skOlV961jjs
         87lPd0A61RkivUU5oF3cGdAC+bbzTpuIkvpFufma/gHulEAiXHoMXJn+WjI1/2Ncn8Gp
         Nmk89uLaxf2OCHWkgPxK2GtWcau/HObbOm61j5W64e51KG5/c1irXmbbg8/zTelWI9kH
         RjJMzJPpzi1wgDc+WhidL/o5POJzfGdeAtz/JMPtjt88GFmdJlH2lAOl34UdXx4ZSl+5
         opYgph6VyHlC/0+DUtFys1IppB67ObVJLRWaTUxZgumk+buYV2rwywUsXq0F/dm7DcFx
         pg4w==
X-Forwarded-Encrypted: i=1; AL+hErEgwRvnTqzhJVx9a6zNjxS2IEgHRQb/nNvKCrJeTZ8iBi+HHJtaWGdcBWts72AkGkBNOi8ZjV8bWS1XfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHGEz0K6dOPi+SxDgabGdk3rpDyYzB6MgtBjGyuO5XcH12wix1
	9QsRJLsQzDp3NPT+jOajmSnyBJZktObD3ZkAAdxVX5lZPjIR96wtCKWk
X-Gm-Gg: AZFdTZeSeTwNF30yXZyxG90LFO11/6ZgymOcvPaTTOqOVhF2HSsjSlzSCnIU18kUXMO
	219Xa4DHN77D0RS7O668+ul5FUzV9HqxvAoUP9xVZNBlX6apfidBsahRKYP0DjMIAB9Wg/uB2Ri
	MMmFBpw0kdbtIc84CmhHgvf45DF1YwDVU6OhsNjDYBpWSXTlZLK2lchgkkrDR6EOTnyAbdnkqD8
	dMUfn61D36dl28tpbkvVXLmISPvfNJJOW5HX25INi98T0YPFV3yaycZzySUibu9jLVFIziEdETc
	x6fnbyRcCq4LNaDOssTyKzxKV0ifmoEuTQPd+5Kf44D8M+PJvuQ9yRxaM9w8qTHi9toB5n2oWC/
	CZ/KmSkEK2it3LFjX3HBvRN5e1mEhTAtxiaWYw+SrAevAKo9XIh2TKy+r+c03XnWAXmQ7tu6BJ2
	K/XZiTp+5yTRE6F8VBRa0DB88r1I98xu+o/9qoFfO7+E/rJnEzQ7wTSIGHWV+GNdgCGenj40RrW
	aw3gC4xjf92QLeL+k+SOy8V03IG6sRDZdN0GtmeQ171ilvrfNK7q86SRg3sVMW48tbxckfKggSg
	BGvMyQ33t7wMWCojErKhbJA87lOPJuuiE8Yu3jFAbXlHgyS8D6uUhCarhc91WIjkVTKgop3jFQN
	6tlkvJ3ybUBSxp3/MQQ==
X-Received: by 2002:a05:7300:6115:b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-389fc96b18emr3206318eec.28.1797142517737;
        Sat, 12 Dec 2026 22:15:17 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:17 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:52 -0800
Subject: [PATCH v2 3/9] pinctrl: max77620: Fix firmware node reference
 count underflow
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-3-f5c24be62f67@gmail.com>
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

max77620_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in
max77620_pctrl_info (avoiding concurrent mutation of a shared static
pinctrl_desc template across probes) instead of mutating the registered
platform device.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max77620.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b141ca8380b4..bb2de35a3fbd 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -101,6 +101,7 @@ struct max77620_fps_config {
 struct max77620_pctrl_info {
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 	struct regmap *rmap;
 	const struct max77620_pin_function *functions;
 	unsigned int num_functions;
@@ -538,7 +539,7 @@ static const struct pinconf_ops max77620_pinconf_ops = {
 	.pin_config_set = max77620_pinconf_set,
 };
 
-static struct pinctrl_desc max77620_pinctrl_desc = {
+static const struct pinctrl_desc max77620_pinctrl_desc = {
 	.owner = THIS_MODULE,
 	.pctlops = &max77620_pinctrl_ops,
 	.pmxops = &max77620_pinmux_ops,
@@ -555,8 +556,6 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	struct max77620_pctrl_info *mpci;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	mpci = devm_kzalloc(&pdev->dev, sizeof(*mpci), GFP_KERNEL);
 	if (!mpci)
 		return -ENOMEM;
@@ -572,8 +571,9 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	mpci->num_pin_groups = ARRAY_SIZE(max77620_pingroups);
 	platform_set_drvdata(pdev, mpci);
 
-	max77620_pinctrl_desc.name = dev_name(&pdev->dev);
-	max77620_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
+	mpci->pctl_desc = max77620_pinctrl_desc;
+	mpci->pctl_desc.name = dev_name(&pdev->dev);
+	mpci->pctl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	for (i = 0; i < MAX77620_PIN_NUM; ++i) {
 		mpci->fps_config[i].active_fps_src = -1;
@@ -584,8 +584,7 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 		mpci->fps_config[i].suspend_power_down_slots = -1;
 	}
 
-	mpci->pctl = devm_pinctrl_register(&pdev->dev, &max77620_pinctrl_desc,
-					   mpci);
+	mpci->pctl = devm_pinctrl_register(&pdev->dev, &mpci->pctl_desc, mpci);
 	if (IS_ERR(mpci->pctl)) {
 		dev_err(&pdev->dev, "Couldn't register pinctrl driver\n");
 		return PTR_ERR(mpci->pctl);

-- 
2.56.1.987.g2ec0ab4260-goog

