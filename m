Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383423;
	b=OZG+O8MaKnvPyyoTWETvCiW7m4d6EF8IP7mEjBpWzRG1oz0Wa+iHxESHen09y0+7eZXp
	 hhJvYlpBKm1ahV7sgk+NHSZgMQa/28OSdq35syHgNBQ4mMMN5CQsugP8eMvYVYJpSx8yR
	 cYuZh+1VNwB6vsNtHWELifZPRBJPchC+JWHgUgPRnR1Ha7r49A7QFqSJ32v7iW/2y2qGU
	 Ietd+vZRQW6fP+bLFQsmJvwd6pTOBzZ33qVBZ5iXriINTgka48/3TL2ANHmD+Vrncgagb
	 jUMTtXoyGZqj9YqWfgBKYHbir5YK48yI+p4/5VzQp93LKUBg1oftXZPqTrqFM9sQ7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
	b=bDC4El7V61lxRLMrpCB7K1Icm4GD8c/MxHzL6Cf9xWbhmV+ldtzjMAuIXmDdDuJsICIU
	 3SqdVUKl3DQHzGZpmsjXSkXFtfuVWPzoBz+KnzBXPbS9l9kmLvV9N/qk+PAoKnRXCZzjb
	 m6sSlklNQDXgMUFuT4c+yC4VemGMv3bMheyN3ouFrOKZraA78pwFX4JR6L5vv6pZWpPN6
	 8RZHtGWbQ6LnEOjezWeW2X7rOVQW8cK4a6fwZso1IHEerKtoVqw5BzsXVQXnSUUltFP18
	 8HmShoYL2VCh4tyuWqsqXJ5yukXJu1YHVDwID9x5fxPZSB+kdoxm0q3WkKPLPjGKRRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jX6Qi55d;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E98606A33D
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E98606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jX6Qi55d
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so550176a91.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383422; x=1796988222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
        b=jX6Qi55dJCLWVi4C+53c50JzAgi9aGB3vCYQlMiuVfqqS1rw0cXzZECGiz20+W8PjD
         0x69wQ33oLBYbG1RpB3LQLagHaq9lSa4+SnlsxIxi7Lplnwuj59CO0fbhyohFX5FZ2JU
         5ASqq+mG1vtxOXvZ5A2Eov0gcG2KGDhi5s4dEs18b6mgZptAOOQgSa3MZKzcomJYqUmD
         gCHe6JYnoIq6Ce7oHIbVX6XFRwjpGc9TjMiVTjqwh/cHjAq4tQRhpbSn8Ll/EIsSGxNT
         J8URWnOKb1LPVJDxyGCPUxVllA+tAdeHPtDOj35BTvjuR2b7zs4axPxlt9AijALwho7Y
         HZrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383422; x=1796988222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=btma0jrgGsMLItWcZo+1uhu5X87BQy1vd6UkxWy7OfY=;
        b=d38WVfHqDLS1zpSnngK3Zqr2dv2Op44IxB/6TfPPsBFUrMHgfG8wrKsAqreqeZbUP+
         hICYgZi8sWqk/x9GCSfTu9nCsWlvxwIX4P6uH7C+8eQkAU7pMvPrCgXpiX5JgjeL8tq1
         OINRbSuR5pWXLA66sBD/p/qFcqHnWCYMj1lMlz3UhN1ITw5EW/mOQDnHW6p3hhuyQlDs
         sDPN0VDu9gxGb4t2TBtuzWJHRFjUZupfivguBx5dIKKdrR6xCh4nytnPxqKGLYGOLt6u
         v8hwm8v5MfN8jkXyNgLj1mbdcLvBWMXzvIVybZdgOsVB9uuYxzti3JwnLXyxRPQ+JBJ/
         WLMQ==
X-Forwarded-Encrypted: i=1; AL+hErFopWc6rvsGILtPggeW3+UzyQM28aHd7pF1TirGsoXM/Ea2t4iV8OcXh093+Fx2DEQYtpAdlAnmwREIzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgC7fji9882QvtVdEwvG6ste6jCM7iLBstmcahoS1FaNUwq7Yl
	/PyeeQGvWEYYb2EGoI5je9AaKuITK6ZY2Ks4q1pBq8E/rSpF9FFRojbt
X-Gm-Gg: AZFdTZeJWJ/fyPLqQSXFIkKxY2FWPLghzn0KA4WW0HaKFULLUD40adenkWCl+VW4S+7
	xeDhfp9nltHgjucZd9Pu4PrgIx6bmXldN70ehD9sLmyxB5f5MCZISxyfk92p6q7CFHm2I0YtBT4
	UMf2kGwNQkCc/3D/xI2kSiwUe73ieGmGTvH2uKkTQdp4t2dMhTxPztU1fsSboEPE6bNAO7xP7tW
	SoikyTPbnhogqynWCtnfsu55iWDgIPcPUCVyuoj1ECzSdMR7PM9DfeL2Y21JkXcuZwwkSq5CpiQ
	XbRWpKk/OWb3x/LMw1D1HtTIm3XAB21QZBHiicj7f7+WewlLPS1kek9Mgf9BF0xWAj3JBagQLcV
	osYM1S/ImKRadpTN7JTmEmpqpRPgRJia4nSF3uyz7E3XaXhjmO7Q5Km2jbtSDeyFEAdkzQTsVMo
	4GXm3srtwmiw1Sm/quzo5j9nEmYMQA1T7T5LFC4mz4TmRTVNlvLoJG40YR4BjPZCOAfNTosHbx1
	A6VWib+MlBVkpVA5zY/xCKSiKfkLUpwRvRkf+N++eSORjQAYDCztib0i7qHA+ITxdBHCJJo8dU9
	xC81tGpVvn7MD1XZxSyEif9gQY2YidhTq+bCwZf83ZEUERVI4c5lTebYypuWXGvl+pL4lUIzQ7S
	8G0JhZPFCmPenOMnU7s1IHq6NmBceMQ==
X-Received: by 2002:a17:90b:4d8c:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b5e0653970mr1614072a91.14.1796383422031;
        Fri, 04 Dec 2026 03:23:42 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:41 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sheetal <sheetal@nvidia.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	u.kleine-koenig@baylibre.com,
	Danilo Krummrich <dakr@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Piyush Patle <piyushpatle228@gmail.com>,
	Chen Ni <nichen@iscas.ac.cn>,
	HyeongJun An <sammiee5311@gmail.com>,
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-tegra@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 06/11] ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:15 +0700
Message-ID: <20261204112220.63695-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204112220.63695-1-phucduc.bui@gmail.com>
References: <20261204112220.63695-1-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_dmic.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_dmic.c b/sound/soc/tegra/tegra210_dmic.c
index 3123057abfe8..4a9e7d0f1c57 100644
--- a/sound/soc/tegra/tegra210_dmic.c
+++ b/sound/soc/tegra/tegra210_dmic.c
@@ -522,6 +522,10 @@ static int tegra210_dmic_probe(struct platform_device *pdev)
 
 	regcache_cache_only(dmic->regmap, true);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_dmic_compnt,
 					      tegra210_dmic_dais,
 					      ARRAY_SIZE(tegra210_dmic_dais));
@@ -529,16 +533,9 @@ static int tegra210_dmic_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register DMIC component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_dmic_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_dmic_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_dmic_runtime_suspend,
 		       tegra210_dmic_runtime_resume, NULL)
@@ -558,7 +555,6 @@ static struct platform_driver tegra210_dmic_driver = {
 		.pm = pm_ptr(&tegra210_dmic_pm_ops),
 	},
 	.probe = tegra210_dmic_probe,
-	.remove = tegra210_dmic_remove,
 };
 module_platform_driver(tegra210_dmic_driver)
 
-- 
2.43.0

