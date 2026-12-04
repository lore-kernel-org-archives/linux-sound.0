Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383417;
	b=2oaziAw2YMgwoBf6GifX3+K3+ChLyeRoqUlLZ9XIDF7pxYHOmHewwghCcyOGj2K/Hc8Q
	 LxCHqZKmOc6NzBVz5t5bNpcV7PTn7FhqB8c1p4/lYvZmsk0+ChmOCDPZOGZbKk0Kv66o3
	 6oWxcNF/i8UrxQ/yN/TIAoqTAiXc0q+z4V1wpOxqT7CTmstSaK1H6Qgma/FgtIGFz6Mab
	 T4TNp5GUBRCwKF5h1cJZeCFyLgGNnAilMUtZNbXt/03uRh9begdS3dE0G6dQI4W+L0pnZ
	 t5wsuIU0dKsqYgWLulEAcRz2MaJ6jHQveDCXUzCKitrrehzRfSSi2P74rbxQoUTs22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSDh7CLcPN52GKCuSe8EllEJjC4/EOV3gYK988vQj5A=;
	b=eW6+OMZtiH8FyrU4xas0cubV4ua2Wtfryeykss9bL81OHSvc+stt3aOn9e9CIzfxNpYw
	 vBtSVrFnt31obveSRVazWpzXMK57mKDFtpB3UyDImTWBCDp80XgpHFADq+yFC4iBIXr3P
	 2ziAdR2jKiKn11hNaC97cdPq9zIMiuUqWazHItZMGJm8Fq9IqRT+LykDstE+V6hV9nIaA
	 I3MefNlR1eRJET1V+vOuuklq43jDmNv71cGzeemKV/uAeHIV02wmhSckNjZPvVWw6B/oI
	 bmQafEn14GLrdISYOlpoOacdQldwMIOlRj0802cBcCVxUwCisHszGPtzZqNSxejxZzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlEp78AR;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0007606A32D
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0007606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlEp78AR
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so540203a91.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383416; x=1796988216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSDh7CLcPN52GKCuSe8EllEJjC4/EOV3gYK988vQj5A=;
        b=FlEp78AR7boeRHpnQko2ZxGsCWdGke8FoyUYkDQTa1bA3sAlK+1/fmwCdOoJl8+dfE
         4mgerFJsll85QFU9yzdhTti2QIOn5qIkuPdEviVBxMzTSBnlwH8fNZ9PtEARU4qwkzeU
         F8CyfwmjLaYIkD0r/Qz6SEGICjkRXZEf3WQH6ihuV/y9w4bA1IInVTPo7j6aMxj0LU2R
         oGJVtJzjy/R/paWAlSkO6hK8wpQSM9jn7m0lwtSflC8OMCf66kMJbTVJ/M2eCnrdbt4d
         JZCpGhhj7sSMj/hI1xhWSsgwPxcLqtI1EtLb+dYh9FYaEuV0zQiLYIbqPXcZ1ux0RJSC
         9vbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383416; x=1796988216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSDh7CLcPN52GKCuSe8EllEJjC4/EOV3gYK988vQj5A=;
        b=SOO+FhxreNJq2sfFIuPBnYgptM/TRbtrUpwqogPw2DcHasH18ynZmEDUUVxCLL/dhc
         204EjX+r3w75VJdHE0FrmC1jDrMCXnXR9C8EYKT2AummlsY01Ul5m5lEsSNVsBR+mLuy
         Uz32EWgWj9fR0NMCt49dsgVMHW1PREJqjdrqG2gpqutSMgLUS+Gfzz0WaD2oz51tdkfC
         /xaVcwoYaxOJaNfZSFi1cBpkuckzi7BVVGNjWdtpJr4oPS+K0Fhs7KxMezdD+R8yWuRg
         wM9MhptKwckT5kiMytlWtv6U1viPskfN6sWaM0SmGlOkd/wp5uHnxDmSkCpYkilWqGDW
         lmCg==
X-Forwarded-Encrypted: i=1; AL+hErFZ591w4O1mNvwMZ0coOcnPibZ2dH6UOzjKIGWPEP+d5vPlX54VuQX3nvUEpO95bO5NmgB5dK5h8y9i7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHS2/vHUXLCAiaS+JSXBPPHj5zxUMw4Yl54fh0slBMOPs/XX1je
	eg2XnKJ6QTAT6tthePdXZPxUVrwP2+HLPNEchv3nei4lsX0LPyV4IXVk
X-Gm-Gg: AZFdTZfGpXkzSBggHP9WNCvKI0lZBc9GuZfBsHEZAsnMLpBtgEZy98Su7LOS83/dNVT
	LFW7Em3zFMCRj288DTSon2mnmf3eF+9yaR8j0U4+YLyccIjSvH8amEW1ZNoBE9oR8o3k4Ol2J9O
	13C+q4w5kFOj8hJlssJdcP3fnhxE0W6UB/tdy25soIXqTxm57zJ2HRPcD2Cxg4qZ7dcasqiSLbp
	KA5CRlnml0bxPYpOfIUEyQ3wFXbH148o6VbnnZtHBmqxrcu0qt8ACpWj0fnFUcFfBT3poepkc3J
	lso/114gD4YhnK2e9IoK5pm91on5lOlvUWvqqrLUG7sYpfkqtX2h4nV5+ZeT1tTx35dOva8QtOc
	S4ekR8gZ5qT7C5CLmmc5nWXJZCN59L0eMgBtTrJs4NKy/z90jH8uv7zlFOj+IAkd6tt6jgPra7B
	Epsr8NPs7IC3EqXVeozUOzjen+bG8YX9W0P8AP0kW9oqBNzMuKGH3Vyq2WVlPiABELu/h0JDX7j
	e1fw66S/zaVqFcmIrRTXOtnShqOpnjeXrIZyDjlyJpYpuRtlF3QUfOG96HBnJRn4B21JAZqsakT
	+9ZylBnffl03NXV7fNQ27ts9LCJlBP6kdhVrvnTgajF8yrSBZO6DsrHJbf70XijtrEhBynUk3EA
	fLN3gSdcm8JEPOlbhsEXkhSRB8wKZqftIQyqY7gYuMb3F
X-Received: by 2002:a17:90b:4a46:b0:3ac:e6a:1b2b with SMTP id 98e67ed59e1d1-3b5e04855aamr1669963a91.0.1796383415932;
        Fri, 04 Dec 2026 03:23:35 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:35 -0800 (PST)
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
Subject: [PATCH 05/11] ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:14 +0700
Message-ID: <20261204112220.63695-6-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra210_amx.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra210_amx.c b/sound/soc/tegra/tegra210_amx.c
index 2288656a3278..a549995896ff 100644
--- a/sound/soc/tegra/tegra210_amx.c
+++ b/sound/soc/tegra/tegra210_amx.c
@@ -763,6 +763,10 @@ static int tegra210_amx_platform_probe(struct platform_device *pdev)
 	tegra210_amx_dais[TEGRA_AMX_OUT_DAI_ID].capture.channels_max =
 			amx->soc_data->max_ch;
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra210_amx_cmpnt,
 					      tegra210_amx_dais,
 					      ARRAY_SIZE(tegra210_amx_dais));
@@ -770,16 +774,9 @@ static int tegra210_amx_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register AMX component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra210_amx_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra210_amx_pm_ops = {
 	RUNTIME_PM_OPS(tegra210_amx_runtime_suspend,
 		       tegra210_amx_runtime_resume, NULL)
@@ -793,7 +790,6 @@ static struct platform_driver tegra210_amx_driver = {
 		.pm = pm_ptr(&tegra210_amx_pm_ops),
 	},
 	.probe = tegra210_amx_platform_probe,
-	.remove = tegra210_amx_platform_remove,
 };
 module_platform_driver(tegra210_amx_driver);
 
-- 
2.43.0

