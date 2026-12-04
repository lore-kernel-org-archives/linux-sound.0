Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383617;
	b=RdvvThYynkBgvOzVMhzI1bm+ehgjYZZnKPpzoCSfbr3U0qBeXdPEmaJDD+WMIfHhA7o5
	 8SUw4Xu2tx+U6Oi8d+Oy8VksmM/MeqzqNPTgtR/3ZKiCqFAnK2mawN67DnQ6wT+jlAoZD
	 90Q7iRtBOs8OmvUxfxEXk+OBqnBRrZQSArHoC3a7hx+K4wNvcNAxEtFaibfkIKYyWsV2j
	 fLG0NM/2lB/gliq+G2aMAX/c6wlbT1U66aTmxJ4FRMWIeLRtRzHnlU2i0umYBNYsQdWgZ
	 UXXRfQmYFlRhxref7H83ue5IJzB2cA6b7IbAgZh2a6YCB4puj5JuNacU5zHHpeA0JsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qScKg6si8ihR1HFcct6KWGh1Udq6jNAZx90AKKJrCNA=;
	b=qdbgDwgdEEYnlOCSh6uyGHBVUOTE2UEz9YL6R+bdBAxYuV42t2LcXcRhl4kwKgfYkyIR
	 alju7l+SZG9pAYmN7YifC+eBMpv/jeHSmpKht9vDidvtUjxyR1zAphfk8u4n7VV1Cc4tS
	 6C/dGfLPK297Flj4K7J2F/x3tFaiOQlEqRsDb3NXz7P4aNeoxcnBJDuky1mQAwRPwQWr7
	 Ezb28R1YgbtxORpt2j6cp784mFe1NpOyxe1OKl43iwVSYXVeHrujXORqp0U/LHGHRE0JA
	 0qyymvH6OkiN0jJSLopQlHlgrxPiP7O2uHYD8qjC9YaBmQ/NHOiUdeOuVtDgJtPQYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gllEp70S;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F0A606A330
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F0A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gllEp70S
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f11330e550so5234525ad.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383616; x=1796988416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qScKg6si8ihR1HFcct6KWGh1Udq6jNAZx90AKKJrCNA=;
        b=gllEp70SI+Umge1hQA+JuoUd/g2TMXMXkvwW3QXPXOWjx/f+uWmTPWozrqcCTDjUGV
         tmYrCSpB1swOmLycra3zk+r51SKt5DSm4F2mfLfSZVEPkQWdaHm9WOXH6lCQOFhqfaCJ
         SU5WQT7kJswXU6voPCHeglCgLNFi6pyXw6ymXgkOHUWQM5LrpIzkL1QrLVKGySQ6hMPR
         tFv7M9qe5Wy73KnkRPvMtNvQyie7g8dO5dVgA6kttvNlLVHMhRaxEX+mhEl71lq+RsSl
         +CWNH6JoUvHNedJJniMxSmiYiBK5ltYwamlo4yaM7H+PdWBKnoxetlTfDwllUjJF3ZK9
         NXqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383616; x=1796988416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qScKg6si8ihR1HFcct6KWGh1Udq6jNAZx90AKKJrCNA=;
        b=ZQr4gg9iDXl2qM4Va0B2Xe3qju/geBafGfoPhw5v1oeruVHCY++eod4I39qFPqfiJ6
         Lo+nS9lcvOxf3y5bnIqEb9VWGZ13vAwWonMkKifOn01AzsV79yonwVOrNM40XmULSLuS
         szz3fu4UWrfo5uLkLwHRfOUJw2lzwf1PfT1A+m3PRu0j61b+Ur577BgStS17BpfV49LQ
         oUHvZKzH2hVkYNdrYSlg+HQTlJbCum/nRqMKoK7o/sn8h74wVKR0PXBl7TfFw7bIvo9u
         jKN396SC0H3ncHCm87cKW00fNzfJI87udGZitiPQhptHrrdvSaslCeVKpvOk8sVk5ywa
         vDFw==
X-Forwarded-Encrypted: i=1; AL+hErHwcrI0JfBaz3AEPpCf7QmTq0FpdR5iJaSaTck/OPRcYhbDAyegH/kxuzLq+wPcL1dQ4vSJ9iAFwtexrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFog6Kphvdpwq3avw9carvelW7Lj09Ogw242DC6VkPBUc5ZDO6l
	7Fu33oliXK8Sl82HE1IWRGtRaN7YOv9Gw7SsMlWLlpuHkcxG0ZKMrGEK
X-Gm-Gg: AZFdTZea91ak0VHTcaPwhLauwv/Jfa5fGZUMrwJwbBvpLmvWkdHvGHkgj6h/1f4aO1a
	h6tupyj3dB2/8DFfDqIPQDQDUGgG6ojbIzwpGpNFTU5K3MnCh+0LmxojAppy4ffO6mSf72ejw1d
	LzI9+E6U7v2jyidx2YYF5mMa2YxN3I8iZkr527nberPqKDiiqFMC4XygVFeJ207pVvi+yKxfrRR
	AkujsaUi1+4wmMeEDepD6yYQ4K3mLmMHw+034mQqZAxVoeaqMHxDu8hEh0xdbZ7UgjYQk8PgPA/
	MikHYc0sffm8ml4p0wT3wy1zfmxFodLF0u92+cc3OhnIinDHbTumK7tDv/2r1bMO2dY2ha7i1sY
	nJz4gLctsKRrp/UXdBjEZF2Is2fubX3s7iGSdyiNHGOlbpkJnKOUBa6c0gkIKxQ6HgoJsoguWds
	M0Q09jnAVXBlQAWxfveHQ3VUYO8+Vid3SjVmeVcGh7/kuPxiXmDDDvUOmVB3gt1wkNMQq4fOz2N
	Sv/Lu7p+iJd9Kd5ZXOFRhEnAG9/z10SnKSMC0EHwdVOBAL0VqlMQKph9yCbU5bAFGCEfS4l/gzH
	3FMykWlZZtVjrW1U19hY2m9Un/L9QDbxhcWg/eWflZw2c92OSNj017qgoYXp0w5oRHQ5MaEpjut
	SwhFEmK0SelQXgQrZ7R9Dz0oOLGgBzXipQ6BuLA7ML8I1
X-Received: by 2002:a17:903:22c6:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f1b9ec5b81mr15001835ad.3.1796383616193;
        Fri, 04 Dec 2026 03:26:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm10124665ad.25.2026.12.04.03.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:26:55 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: codecs: ak4458: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:26:25 +0700
Message-ID: <20261204112626.63927-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204112626.63927-1-phucduc.bui@gmail.com>
References: <20261204112626.63927-1-phucduc.bui@gmail.com>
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
 sound/soc/codecs/ak4458.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/ak4458.c b/sound/soc/codecs/ak4458.c
index 11b5e4cc11f8..9683e775a564 100644
--- a/sound/soc/codecs/ak4458.c
+++ b/sound/soc/codecs/ak4458.c
@@ -782,6 +782,11 @@ static int ak4458_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
+	regcache_cache_only(ak4458->regmap, true);
+
 	ret = devm_snd_soc_register_component(ak4458->dev,
 					      ak4458->drvdata->comp_drv,
 					      ak4458->drvdata->dai_drv, 1);
@@ -790,17 +795,9 @@ static int ak4458_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	pm_runtime_enable(&i2c->dev);
-	regcache_cache_only(ak4458->regmap, true);
-
 	return 0;
 }
 
-static void ak4458_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
-}
-
 static const struct of_device_id ak4458_of_match[] = {
 	{ .compatible = "asahi-kasei,ak4458", .data = &ak4458_drvdata},
 	{ .compatible = "asahi-kasei,ak4497", .data = &ak4497_drvdata},
@@ -815,7 +812,6 @@ static struct i2c_driver ak4458_i2c_driver = {
 		.of_match_table = ak4458_of_match,
 		},
 	.probe = ak4458_i2c_probe,
-	.remove = ak4458_i2c_remove,
 };
 
 module_i2c_driver(ak4458_i2c_driver);
-- 
2.43.0

