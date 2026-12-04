Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383392;
	b=xdCeMXxfQAPc2hxWK4n759MgrUtB5lWK3HBpKHXowoKz7TFYOgNAerU+QybJl6A7aUUq
	 PTFP5Vm/GJXS7cu9wqdps04UmQ71fUUIUn34YPWzLSh8RWilynTgFN+fbpQAtWbTT+icf
	 BaXFAUy9A3kHvEy+6+6+TyhC5NvU1yT9Bk9Y1ny5CSsSnUrO19MGiZesM+JfHuNPVhN9h
	 VJschCN2pwCqDq6abL7PlKZOt/dwO9KOSHKFnXz5MwFfSyP6uFX8ftFBeRR9S9oGAXUQh
	 ZOUFEC82KSjM2YekaDxPtC9Oxd8GmIDKj6prDa6ri8l+TlKxPjs5QfpD4E985wko9BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
	b=aVMEnvxIGWUFH2JVswOXLykSTh+rlhnTCr6WypzX3PhxU8Rwo2QjhqUVgfJ4ZGPgACKr
	 ctj+X0DtL3z33CvqT8gcjsqPFhopirv2FZo83ay/VPDMwcldduTn6rShF0Q/07sjh8TON
	 zP7oqtEHNbeJrPZVD7XxIB6Pik5jnfAuxptPxcdCchFG3b1R6f5i/kGTWNA22MjY5XIRt
	 OQejiUqFzVcaCF3dL8vNiurQi+6wZSzYoZ67dm0n7MD5z7TjWlLEM0hnTIHQqjrldmtA4
	 ktpQceJi+0/R6ICnhZ7OU6o/lBzyQWVjP1h2BjQdUaKpvKNCE8ovwlLRoR26ivKj3pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMwwrf1P;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67938606A333
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67938606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMwwrf1P
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cddc250d815so410547a12.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383392; x=1796988192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
        b=NMwwrf1PrML9N/mqzy4QGNcad4CnuX44bBf5yZkdINZgyx4SWrFSPLyzTJNiiFOQWK
         ucVtCRsfuGOJhskaYvTR3oIa/Xyx7w7k0nrhoau/C/wsswmjinNTlEcu9uMm1BnZ/Pu/
         o8K2wDG7KbE4UJdHY/k0kgmMspJcenHeMtBXpqJyZdiVDeY9hjgmRUhKVBVFzdUEDIKq
         Az9RwVAR4NVI/847IYOYzIjbj/V589SLvI88fVFJSaz6M6at01Im/gxkneqUNHlh4DV2
         rWpxk8utZ4gYp/0evambOew9Nzrv+1jhihEqyWgINfSxkQWLZDPy2INs45OAsKEQ8DUu
         shGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383392; x=1796988192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gCkegJ7MRGS4a+N3TLYbljukuJGcpfT8+UWfG1JRJzw=;
        b=uQbt7WxCvmo7IF3yrv6OCxR7Xkchc2fU3dJShGK9h90FoTdpNCPlTNaSEDhv35gfIa
         9aNLLJEU0Z/OSWK0teIcTAO1I5o+51B1cydez69qB3ehB8J/33LnV2uhCYZxXTDjLUGh
         8l+76LCCth0iEVBduMCLLzswftflLs5y3V2FzasZNz8/+8ZkJbnq3/c1fI/EDCmW22G3
         YYQl8BDEuP7be8JZSfPlYvQVtLue/YVc3m3YwlU4QpQ0rwSCx6Jrinz9uySfa4PPuEYo
         gkgxihAbClNBech3Lw/a8kNSktRVDHkeOlWregxPxyeuv7vDRN8R9XkZFj9ppRS9PnOR
         D66Q==
X-Forwarded-Encrypted: i=1; AL+hErHJ/dvkVWAw6rK3OfPuAYF2TP7qvcU49HiNgLEOUuBBwg6ZMM/pL0gWS7CizbP7fQ1nHj0ZYr8kR+7UxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1IOE6RNbMcsdwG9h8hoR7V6lw8WBP75m16KH9xD/71eSm6l1E
	HcwZGTf3BqbUQA37CCn4ASaGBPZQkWG0BXli3xeJ+k2jDrh4uu5KkhRD
X-Gm-Gg: AZFdTZdNxqjaDWt5KbkpWiookwOcVXJJqUEQr3m0ctfwbVm5l4JuHj1lbMC88ZcmF5D
	wgTwd2t6HUHuQrIEdQmlV4KE6qM8ogvJK+c2D1qigrwezjBNWkjcJfHu18ShBLXOnLwjbUrOcrh
	VEzBlpg6tKz3AEp368kpPy0EjakHlO0uywsMmNrcX5vppDT48z8cJ4zbQvgewR5gC52KGrxDDmB
	sVcW3sDG1QNOdtvdq1WdQ9O7xwf6gj+ur78v1XtSkgbesjlobfMj4CdLsxAOpMzkiE5O3a8VkiC
	NGiNbU24ixQIEeFAyJaa50DL/gg4Q6S1cHXV1AtmseUXLiYco4V3Bxw/89htcy3JH7cTcOQx2zn
	ijuqcedAI1S0ikTlIpKKA4wHSyGFAExa+jPKzf9E6Wjdrx91mHmfJ9Yz8s4AqUbD8sIkWxbs538
	X8DyPshq0UZ7e9hOhrl7KiL3iIuPlkXn11ian7XuzqdrtzlDlBv9yuWnhZQwycwTsQPBJrq729o
	kYHpXJt/cW4wGzhtdJvA4ADuUX15viXWw4LnbOt9W1/UzSRUPKvKSoj0gbEfizOLJr96vwmWwzK
	k8Gy+gvE5qNCF/w1j+EP0wjRtlpw5ddbwOxrrrib8Iwcx3RfhTB0UlLMtCuGju/jwaAXUUKDcG1
	HBiWgSA9vbWMICcRUjUlJslrBKr2zG24/g3Zez9s0KyQt
X-Received: by 2002:a17:90b:3852:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b5e06ef384mr1484571a91.59.1796383391608;
        Fri, 04 Dec 2026 03:23:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.23.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:11 -0800 (PST)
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
Subject: [PATCH 01/11] ASoC: tegra: asrc: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:10 +0700
Message-ID: <20261204112220.63695-2-phucduc.bui@gmail.com>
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
 sound/soc/tegra/tegra186_asrc.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/sound/soc/tegra/tegra186_asrc.c b/sound/soc/tegra/tegra186_asrc.c
index 07ad7b3b8604..a86db35cf920 100644
--- a/sound/soc/tegra/tegra186_asrc.c
+++ b/sound/soc/tegra/tegra186_asrc.c
@@ -1182,6 +1182,10 @@ static int tegra186_asrc_platform_probe(struct platform_device *pdev)
 
 	mutex_init(&asrc->ratio_lock);
 
+	err = devm_pm_runtime_enable(dev);
+	if (err)
+		return err;
+
 	err = devm_snd_soc_register_component(dev, &tegra186_asrc_cmpnt,
 					      tegra186_asrc_dais,
 					      ARRAY_SIZE(tegra186_asrc_dais));
@@ -1189,16 +1193,9 @@ static int tegra186_asrc_platform_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, err,
 				     "can't register ASRC component\n");
 
-	pm_runtime_enable(dev);
-
 	return 0;
 }
 
-static void tegra186_asrc_platform_remove(struct platform_device *pdev)
-{
-	pm_runtime_disable(&pdev->dev);
-}
-
 static const struct dev_pm_ops tegra186_asrc_pm_ops = {
 	RUNTIME_PM_OPS(tegra186_asrc_runtime_suspend,
 		       tegra186_asrc_runtime_resume, NULL)
@@ -1212,7 +1209,6 @@ static struct platform_driver tegra186_asrc_driver = {
 		.pm = pm_ptr(&tegra186_asrc_pm_ops),
 	},
 	.probe = tegra186_asrc_platform_probe,
-	.remove = tegra186_asrc_platform_remove,
 };
 module_platform_driver(tegra186_asrc_driver)
 
-- 
2.43.0

