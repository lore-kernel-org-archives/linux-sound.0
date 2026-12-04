Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383448;
	b=vuiB6wPGlhU9ywOItDIzqyvivzVOFuoCUohIz+KX6okZMRPBrWbQUiZoTC7WqBoCzIfd
	 6GneVxYPJ2imAdiTCkiOHgV1IIWBj4IraNHG2J5B+6vNwbG4swyCjZ9su6vuqToZDe/2r
	 LNVqM8DLbtgjCTYLIUuPAGH9sGEzbx7H7LWmEloLvQG4nzneVLgyGnUHvHIvSvOtLCNXN
	 h4+gc4ni8sEwFfHSf60snxvb5+i29evh5tG3xU7L7GGkTn9t3Drux0YSAB6afFs834zQf
	 mxkxocPD8shQYbKPJZK1um/4CMX3n9E5wvPCRIZwQQA/qZCj2ndDfuJDUY3HLW9wO8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
	b=dLKJfszeh1FGK1s25S3T4AIjJjX3rxAWmo/BXgmneD5EgRaP16vY+5XlmV6WUFPOX7Uc
	 fF4QrMZG2JXQf5Wi4Czoe/xMoK0gEu+ZWDr8HxjI7SZjsq6H08I860fhXBQ0F98V3SK4v
	 wb3it6dcGVs2ncwqxUsEzGdjeaJfI0gXuh2uqEdahHmCHbatId7g1UGE01BZiVag0hEkf
	 HnBV/tfDFLzMt9ocOwobJ48hRqyYreG2yRfj6BDumnRONzkSF4kAfxReFIbWEJKuux16u
	 BGg//m1C65D/vjy/zerGIDdujlLhVYo8ayDBlrj1M60wg3+Ox0UEG3/916T0vesnRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4uvmPAO;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B488D606A334
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B488D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4uvmPAO
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1289454a91.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383447; x=1796988247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
        b=K4uvmPAOMUfjIW6DUN6QhqwFwrP7IbV1lBvoqNG+xXR6gOqK9FMpnu1i3uHJoquVFf
         p4JVAbi61CikSF6a8XLgdab/5OQYoBEqhOX0MzmTghdxhU0Gz7UMSO+LO7axU+5i/F0U
         w5DuqDWYwYUfh3hMNNosP6A/fwSZ0n05KFMr1EBRpZCpGH8MA3Ydsx2IbqdrtUrfOEG8
         qlhA5CFXWXLp8d67uHF+ms5nAM7mmHrnWHxgX1AS+XcPk8PC5CkB94uUlNhqtjTxBd6S
         qUZomGWTgZyqKIslbOE0umm5KEtNlH78y4O8MAsQN7/YpfHNJuTPgc7qr7G+QbWI+XLL
         1u7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383447; x=1796988247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tIWuB4GuxYwsF9Jul31hfiRSBEb0GKdeTAAEyLXrDwI=;
        b=J9N1Gb6xYBK3Y9kveUwfmAtD/MhrEuhZAyGDB5sHRwPdXMR3fNHByVXZLJTnSCjIDm
         376YYZkMC94nxIe735/UbqkFjVAJHUjiSfiPYrQ9KflzyoeDvQgB3qJzfPIYoFcFNvtW
         UglY8ygAL2sqMClSuQubznqqo6I6G+JTNe/I6YoShXQ7shh8vapldEUO32TqeV06cPx1
         pWZflCeaJXLrf4WHlZNmEk+HNOByd+SRgMV4D8d6MDyDcCeWT70Ni3/Tl6XS6UNrS+3N
         JaPkh0peiord2FWOOf2OVsU1uU7+ji25JJ1slLResA6LZKX/bCAz5S6/U5MfQM4g/jE9
         6l0Q==
X-Forwarded-Encrypted: i=1; AL+hErGoj8mUlSf3P+3wpbAxjl4hPT0FQv4skhS4pbLmO/NVluY34mVz1vKroHnZjO5TLj+XNFSCoA+7OSb0iQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRVOA1KURkh55SZEPsWDNnfNUYIfQKeIdx7rwl6m1yVr1Cy+Hm
	KMoyfqWEjdE9LYc7RPgQj7nBbDHeJ/f40vWlUpeplh+jqkRgdmin38st
X-Gm-Gg: AZFdTZcxN3fpaGXLBqvT+h3OUPVCdj0u8rdgQfzt4Zzrbn3z4U+meAqpTXz8Kd+KIpE
	r7JBluIIyAmVviS6W+wIl1DGYE6xxAex1u4/u0V33pQiaXzmx1HNklRVsCUAFClsJJ/WNcPpX3y
	pMQsC68O+V1if1+8pQjqLUBVpITUrUbgCCSXOXGGd5NNRYFK0L+YqQcAY5Za+jClbyfPOqFwlNo
	jXXDS9iF5j6cDlatoIV3R3a2zh+HoH8z12fUKIsJuk1qV75a69fHS5ILCOTeOKF9SJozIu3cfA4
	MFFKqSN/Nw6EVlNF5Ku9B6TcZ4oLb+GxJyv57B+9G/sm0SnGu5q73M3pCHQYs1upxJMQsFPIICD
	Usq2OC4Kgt/3leLRYkKfOG6KZtFfT0BcxmPTRZEnLhzwGbQLQ+qJ4f25tqbPloTVeVKt9faYFkV
	7/RzaXbkTJ6waDjydGQ2pLM+EUxJAH+sd90ythLY9BXQ28/ssoKzvLk4cyPJoCbxf/mChUaMcP0
	CWtW8sG65gQK2hgcbZE4098ZfxqthJxZ96+vke4K7deAmxHrxKoXjO6jNls4RutX4W/MWAckYM9
	CILG9BIESxf1DJADQYFygcOYfgFcxv3rC+vvUYOw4bgdOh2uOEJ58lt2VUAD0h4piBdjyAUd4Ca
	3POaf3DfnTJSZyM/5lrOIF+uJsb3V2SoGU/VbEGqygXB3
X-Received: by 2002:a17:90b:3ccf:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b5e0697cf5mr905343a91.39.1796383446940;
        Fri, 04 Dec 2026 03:24:06 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:24:06 -0800 (PST)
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
Subject: [PATCH 10/11] ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:19 +0700
Message-ID: <20261204112220.63695-11-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_ope.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_ope.c b/sound/soc/tegra/tegra210_ope.c
index fe7ce939aae0..e753664e388e 100644
--- a/sound/soc/tegra/tegra210_ope.c
+++ b/sound/soc/tegra/tegra210_ope.c
@@ -333,6 +333,10 @@ static int tegra210_ope_probe(struct platform_device *pdev)
 	if (err < 0)
 		return err;
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_ope_cmpnt,
 					      tegra210_ope_dais,
 					      ARRAY_SIZE(tegra210_ope_dais));
@@ -340,16 +344,9 @@ static int tegra210_ope_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register OPE component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_ope_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static int tegra210_ope_runtime_suspend(struct device *dev)
 {
 	struct tegra210_ope *ope = dev_get_drvdata(dev);
@@ -405,7 +402,6 @@ static struct platform_driver tegra210_ope_driver = {
 		.pm = pm_ptr(&tegra210_ope_pm_ops),
 	},
 	.probe = tegra210_ope_probe,
-	.remove = tegra210_ope_remove,
 };
 module_platform_driver(tegra210_ope_driver)
 
-- 
2.43.0

