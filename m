Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728423;
	b=iW695v9arGiO26SaQHN6vIUb0uIJFncwMgjYeRYJJdfsrb/j765av3vKBlrG2KPyQ3ZV
	 l5onvWhT3UWSErgK/RaZI6LiFPfi6AY4N4kLsD3Nuk/L1LRz/h+oYy2PBf6oirQCcmQT6
	 98Z3KNlGmwDlbPlekTHoyKovYMI0/t+UuphZnxblGUdNnWCFHtPg5L7uY5ZF2uIzvdeo4
	 LDarZGMCOYJ85Xvbq+CsnfDhPA4gVfhzyWklY2b0YMP6jeyKj8chxS+JWoJPPoYslFmrl
	 EHTb+1Y1heLlMIKF/uNGfCo5KSQ8wHU/t6w4TuRQ7L5mCwY6wJZXEpatGh/n7j1B47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
	b=XfH5Vq/ouUfbu3vJLkUKS3Y9cbCZ1VgIjmIQUrMjhUCjDm4vyy9uejXVV0bz0MAVJnDG
	 gh7W9iHCi7Cx7WjnIFz5SclfFuc6fKuMde/qMqZKHlqk0HblSEERMJKcTIWiw4sCBt20S
	 y2P6jSXHsXLDWz67Jazpc7+MnugOXn0IbWC9D9FzQG9GPvaA8M3G0kdtg4KF1L6H/dDJH
	 kHds74emWWpjqBYn7DUhMYivQz3Yx2omz+RxSeyY/IGSPsxKSiK4ZQVXELiDsqVQdFYV1
	 z7dNSae8eIToMgsMBox7NQxGxi5BTGFl09YfzAkXVBKJpDOrXkB7aM0O4L/vuKRb2xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iySn6LND;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3213606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3213606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iySn6LND
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so151441b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728422; x=1797333222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=iySn6LNDI0rqHrTxMDHfoJH+48i3AazgXyIRDVkDZsYF455cQIp1Lp100X3XE9sR/r
         PSGxUjnyWQ61tlleOVF/cfp+wpq4k4VhyT/saymdCJsnrfP7d5bT6Az7G5gcabh9ipkn
         pU3AuBo+EzE/WVvZTo03qTuNyxoJdmDjgpXNSlTWrs8VNONBbMB9ZdxmuTV1iS2yr15W
         k1wf6tyA3M9gLJdcfxhUqukYu8FZyRUeUf5V2XV5igcY1mS8UJugLe0AdlyQ2l3xDgl7
         ptgKRuWWp2uJA+iN6BKQQsr7GTc5J5hoRiwWz3UN8LMoUQCcx0HHWOeiaq+SjsVLPLFn
         nESw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728422; x=1797333222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gr0PTjAMu6P4Y3Eo+Ul7BlazGhzywRDyPmks4J3MB6c=;
        b=l6WF3Lqs/AAbij5+kaAOcp45YK+25MtgZtplK/DebR7ljEOPmLbexai6KYmQvCYhbL
         cT3LJYwqLUZ46K14y3Yamf0qpwmFMqnVREmYfVyNAvGWct07oiSLGJ3IGOGIEcaHFQP/
         W8cfjyI0vIEgUIHDZWD+zb/MWR8zJ5rtHGGEGI6LQY4qfcIu9XcRyjQJx0LjyfpfwyJ6
         BwhJBUVaVdG56cQ3oBLEepVPxVwgsr+lfgSf9ehFfmTAXe1cBXnlC9XD7I3tGxLOPpq7
         bSEPwkSmBgtHkBASiWtQNGx0oNu6/eFwQn6DA0yvvPPq1u7tIWezUWmnmQF96t15yElF
         IAdA==
X-Forwarded-Encrypted: i=1; AL+hErFrH/upmxKqfJur+lQ9yZwWxXIxxUWCqQepz4V7qwqFgRCppGPGscgT7rEsVhcgYTvTC5/A7TQ+sIayfw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+tM5n/Yb/iQCULzRw2MVIZD+1CfBU6AlKdbpOq7D5I1xPAdjkp
	WrIxaIed8Z3qLq3Qhxu8wpdF9yRwCBpAozqVjVnRaxKLZesbk2/+9U3P
X-Gm-Gg: AZFdTZcokRpvKLFCeg9CWMCt4U2VV2OT7bkKzUC8JTotOjMTnLWy8+0cTshZBr64eq9
	yGUhY3PF/WLBuFa9YmWJ/1u9REaIhiH7jUCfPh7cu09o6CHSoHJ48THSByUMubg+WF9OYboK77T
	YtPKj+Lo04GKoh7H2hEC0oJbryHyvhwjUwVqAVNckglG32FD/XzpEPZdRwEuQaqNVk9rXk3QulP
	aJo5XtbxmkbFH6QYUx+67q4GmwC1s7mJ8lE6CmqNBKXvlPJyK8EAQQ/sl9KhH0tceR+OuB/2h9c
	HFsyek3yANLI1Yw37zROu+GlMHdY3ffiVpK61PlIHAbjWs024j6KBLbm0CWi7mXf9uK69Dha3Om
	qiPC0CfUdywTh6WIRoeESMrqefufSMYyyGSRAyfsvbiQQ5PQS6NjHBjp/WDhIZj3ihwYrfJ2vlF
	Rv7B8dE7Myi0Ncxlr3+Chku902wz/sBUiPwSY4ZcONl3BBNq/fvasSoYggqx+edTcQavsSWR2zo
	bJ9DV3sByhRNX9n5QfA2gHl1lP+C0yJywoFTpJv0uzvPyhhwzmz6enRUmxVOJ8ejwa27YsCbkmi
	DQTtoEkapm/1RrRdwQ72LxmSKjUQGaUyBvnNt9iL3RvZ+D7CMwEVp7sqRiFKBkNvPUnwVXEQ2Wg
	Zt6DCtjsJVScYVa5QiCpPDqtrEEor2AK0M7RKMQer/5Ci
X-Received: by 2002:a05:6a00:a83:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8e19dfbe6abmr5974022b3a.39.1796728421884;
        Tue, 08 Dec 2026 03:13:41 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/4] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:12 +0700
Message-ID: <20261208111315.58981-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111315.58981-1-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: bui duc phuc <phucduc.bui@gmail.com>

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/wm8994.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/wm8994.c b/sound/soc/codecs/wm8994.c
index 8134be7277f6..77bff17147c2 100644
--- a/sound/soc/codecs/wm8994.c
+++ b/sound/soc/codecs/wm8994.c
@@ -4738,20 +4738,13 @@ static int wm8994_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
-	pm_runtime_enable(&pdev->dev);
+	ret = devm_pm_runtime_enable(&pdev->dev);
+	if (ret)
+		return ret;
 	pm_runtime_idle(&pdev->dev);
 
-	ret = devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
-			wm8994_dai, ARRAY_SIZE(wm8994_dai));
-	if (ret < 0)
-		pm_runtime_disable(&pdev->dev);
-
-	return ret;
-}
-
-static void wm8994_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
+	return devm_snd_soc_register_component(&pdev->dev, &soc_component_dev_wm8994,
+					       wm8994_dai, ARRAY_SIZE(wm8994_dai));
 }
 
 static int wm8994_suspend(struct device *dev)
@@ -4789,7 +4782,6 @@ static struct platform_driver wm8994_codec_driver = {
 		.pm = pm_ptr(&wm8994_pm_ops),
 	},
 	.probe = wm8994_probe,
-	.remove = wm8994_remove,
 };
 
 module_platform_driver(wm8994_codec_driver);
-- 
2.43.0

