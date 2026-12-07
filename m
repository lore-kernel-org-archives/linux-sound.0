Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643603;
	b=c5fic3jfgX+kOoEbuWwzCRSUBWRt9Zgy358CKUMw+5cz0dKmJmUnrBnUvj9XnKN7msjS
	 wc87Kj+eZUYqUugE4ASNvOa9nsWltHmTbOtTJJduNvkstpOs7npFEoJGnZdrdvPtjhPgV
	 NF4V29vkQq1w56/qlbrSpC1Db7UhQpY+1nqV/YZOvo9z+sGbz97a153Wdf2RX63cC+jc4
	 qMPbSjB3nvoR9246R55oC1yj6ENaccgHiF2eQdj1q4uWN27BpCutU+6osdZlhNrA8NaKz
	 weoQx4wEFCkax5F5cJJWBZar+M6ABDaxv9qSbs5o65i3iaBiA3KOV0PqSKZp/3bjotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQUsoA+AJAMKPNwSmVnLwtqo6HmYr7TMaQ2DY6ilqpk=;
	b=mQYhCqFaXjchUW8eg8XDRunsJwnGuwByFCpVZojL8v+QRQsaLu2k6Sq+UGn4WX3VJQvr
	 ANDHC2NZE1ZN0bzI5lauibI9Lja6uzU1oa5U5KL3S9eU/YUv3EWpmYIiB/J6RHOF7d4Db
	 IcPJkl/asZUzNVZPXPkjQyLwCbofWrbIBQ1DWUBpPv2s+9aBvsV03At3db9TX3+VjFD7R
	 ueKLBabK3OtCr50iPnMwXQf/483fhiJKKbV3oLGJxIkNXQtYTtAja71kJSHRTD0k3I5XS
	 lMap9OxAXUjxbT0ox7DWXhQd35+SOHjgXCjs3ROHOs8adtwTn+3RYOi42/1vf6lkMEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmPRO+Fa;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12F4606A688
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12F4606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmPRO+Fa
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso662231b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643602; x=1797248402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQUsoA+AJAMKPNwSmVnLwtqo6HmYr7TMaQ2DY6ilqpk=;
        b=qmPRO+Fa1X0P3LQcGJs4dM9NFGX86El0fbl2UseXuOx7rHFImsO3bepmr8m5jn8VPC
         DAhPIZ3V5UnYXppKdJsXTM0jF0cqA4rXnh85ySTXXvbpJ93xMmsa1ZInAftwWKKWpacS
         s+I7U6ou+sA+g+ixBPYfpAJu9LKqyBRF+eHke8QQMKtFBc+/J99TxzRTyt6wb7Ie5RMS
         s2hgcz0r+xF3pppC7Wweurwr48AHrPvZtKw2fS7aEaP7TnbqDIQDT6CA7DTA+9OWI9Xq
         lXR/fTS7YnmQ24tv/ieRrfW0RcpCfPKQ6/w8d0uwYoFxfc80QYibkRIPDiRI9YEjsSFY
         OKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643602; x=1797248402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQUsoA+AJAMKPNwSmVnLwtqo6HmYr7TMaQ2DY6ilqpk=;
        b=qBybvVKjODoygRqeosQBrRClHbYadiaowvqDe3ipT2RrB/kdi+yZCk3aKTN6hhOyNn
         vPbPFJJl2lC1n+xsDyNZU+8N6DsN52ns49H7jqG4f36GeMzvrXrVAWxr8S9rCmCHe8l5
         HG0y2m0au1Eixgw6ZLkWCuGccM/NXoDFcvZDR15GaP9XM2tRTzml/RZ5zWyybgpjmZHK
         2X60XNdmmw0Gzy4S64UbWFPKC2Cpxk3NY+tbgTvgbYnUQ78j73kVFvRkOejbHUvDJG64
         05swIaAJJ+LAX+PcdxVCeRv8Pb82nUvZWp0QQ/p4EPXvVSdR3T9W2lwmbdywV7NIvKY7
         w/OQ==
X-Forwarded-Encrypted: i=1; AL+hErHgH5/Ih3g2pm0RQHYNk8kFuzMOQx/xzKF7XH2irk7AAcqs0Qg5y8InY/2ilAwpAtDv7Aj4PP8QIbH+eg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnsnBNNsOQ6DDbznQxINEUOGXK5aKkNY3ykNqCqfFSgrqRLjsZ
	MgM1Uc+C2ahuGGGmeVTZKe+sknI1WggDLr68/XPGty0cxkXB5ZfSP6so
X-Gm-Gg: AZFdTZcptYY/F1DKPu6Pb33CrbT3QHqEpXY+IYDNMct4CO9c3+uXZbVQTo+P3GFYhnP
	GFJRfcfbMjaroDeExxOQ7p632qVOE+VASW4TugEXnX0dKSd/foSt6YTUaiLskmgL6k00xpC3X34
	EYRDN94FW/X7dsDDr7/MLihCoC3yqQiEbtEtbmHwayE6W0S9QqYdJL6dTNybacZ8UcF7Qr7mBCM
	DuGKJhT6gnPefLLyebw/RFQNTOL64EeCR8N3sVINnXxYecz2Z30gtuAbaynfKyfsGaFw7Z3NvIL
	QkmTL4jVymYffJlbApgWOJvuLJ8XgZYzMFjYI9TUc3+jZPZ7QRDGxCgg9KZLUCGmC5So6q8J8la
	xDsqwYqEcaCmkLOuKqcqrT+0nMthtrpFJtRIKVtZVqmBSp6Vs4uu6aqcVJdVDtPei1Z45JMC6wu
	88burY4VHZhVutLcLLc9J27aMqkHZNY7jlF0zezai0SAFQbGLtS+FZc3yVCtgE+fDwwG2k1/VzP
	V8C4Y3hXmv8fsr8LKbnUDVBt32yzi9aj2rhzQAav2zXEcvfYp3t3KQw0zfSYStgNMGMSLcpNSTP
	WL1EbdlR4SiPF99Qo52fSv1XFzyP+mp5Xiv6olfhBS5rJuQ3V9M8LNUWAg9JmtTp1DwPjsu7Qkf
	iUqXF11dXWM7bax6vOOshflSx+WnZhQ+u4m/DDuG13pla
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr8969738a91.14.1796643602175;
        Mon, 07 Dec 2026 03:40:02 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:01 -0800 (PST)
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
Subject: [PATCH 1/5] ASoC: codecs: wm8994: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:22 +0700
Message-ID: <20261207113926.491450-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207113926.491450-1-phucduc.bui@gmail.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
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

