Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728444;
	b=Xqf1BHI2uBqnKHQid6C3PeFJ5t0g6+fnCkLnny2hLG6+pIQhr8oHl3rcHRImREKiz+Ne
	 UESLJY9eyKiV4vGcmzgxfUpn6k4+4LhHkJQMIrdRqHRi3TmnNU+zWM6daDGqwo1oZrFmA
	 dZYSQH6fhIlwx3wxzvDVrfMLU5cgROZfDPfgk/Cb5kCFii5Fz+1g4R/HcPnfBJHxRJlx6
	 5yNMRizNEOp9HQ9ynLUOkd/TX0/X1WJydX2xa/IzgnAa/5IcijU1FiY2/UDHe7XSErA6z
	 E4zJq5ctwm9Bm/ig8qlvwR8SWn9fQ+gJ2z9FeNpeuI2f/rnuuqmmsmO1t4tZ4Vvl7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
	b=aqGZj6vRiHVXgZwe5dJbRFoxuPqa6mAtT2UEjoU5shml/XL/Amdg03bkRBQFXlXAhMVz
	 FLI8v8Jfs6fEDwVd8vTQX35dYMiCaJu1CJ0Z0n9DruE9l1SPEy07beMZRavhI/s35FVR/
	 6g7hezOa/2tm5893mFVfXSek9Lz8HpR8AQbRPyJjg0ssqSkmkP2CRJo/OzYF8XWJFujg+
	 v584fWNP/Odv15rgbs1PKVs2FDK18RAvSKnSR1j+AcuchssTpQ6qYYn5eDMVf7KtIogXq
	 C3GxmjdvDLbpQ85uYXt+qTFQetpZJaSXsFaFo4XITKE5w87y1rc1WuNS96EbZVKCAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmaVMV1g;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4572D606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4572D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmaVMV1g
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so791502b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728443; x=1797333243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=BmaVMV1go9TW2DOXdYdbfmsBDlqwF9iKBeexeuijZbSQ2lksreau7r0UCr3A7MYU6F
         3edSJBZRbQl/PxjClp6+WM4MGqAA6Uotq79tJJ58Rfp21Hml0EihPdGLIO9biTuuQWu+
         J1Yl56a0+ySivJqIHNoMec67HbF0eHEOf3qbhyT1bgjnNmUg0G79nPMUerUVGbvVhalu
         hLBCu06yTMjCl5qWOfIGpB4iNiMzrJ5fea7sNkqmJJhkR2aJ2cuHsFmL86lu3RrnmdHv
         v0eOwbtUJjIvxtU4zYgBWpjJJloEayABBVZoYrwODiDt7/z9MSQ2j2mcIsfqSOc8VHGl
         CSCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728443; x=1797333243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=aX9bhKQhJm9Cmy/NlzatNZWHKcE2fkTApErTfPo9/LDd7Vr48cOiGzVgeZ7+2Ck77T
         CYVAN1m4O/re78ss2nCpwCoNHkbgZlog+LjbofSJBSkKAp5HixQlx6nF9qscrQxqU5o5
         4u7VnMMt8i33a+QbbvJDt8wNWElPyDE5nO83PdxjdylkkDwHsYrHdHXLtXRDIDWwlrXP
         5rPut8EKXbsQWmFrXodoawro6Xs/z5x52E1N1XDKMIkqAujI2QtUp7B8EFF6ku576Yi9
         G2r++Ip7r6Ivv6fpsm1TqSY1z+tSOjnunianDvf4MrufHBo7eW4xYtGrLvcIgT/ks2Mf
         wDgg==
X-Forwarded-Encrypted: i=1; AL+hErHO3EuMHlphfyvAIIkAij2EXnZcq224kS19frgKNFa4foqTfQgU12i6SwCDJN5HXaVorBfBuKFFi6iJZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqy7N9VHcGyg6QRg6zBlzFL1wdnwlSqrPR+75Z6wX+e8QlDPth
	8i4wQh1m7z2jU4oH/kD5fJ3NRlLH/8ZRuYy/gT0sBHzXbLULdao6m49D
X-Gm-Gg: AZFdTZf2uEMPDTxPopVIJQkS+tZkG5jeGB7mg2rNLAjKyISVE9V6IiQheJIL30GGuhq
	jVR/whkTmZWWCutEPMYW4hlbPxJFYTiDi5/ivzIZs7tsaLkNoVqEyMkDse38X7iv1cpIJWW0D8N
	xkbvvhcRbIFhnq3dZqxVzbYrAuLCgVcvSPy/NpULHK0lAOc906pBOKWb0aMJ0gaCHe/gwHvGtRI
	YA96BJEURdmki7HYRimN3NdObcU5etQ9DjrSlhxa9jIWnTvT16KClS1nerQWqVT4myuzoOrRb0W
	XD5YpplV6yd8Ev9Q9pYZGXLwzxJliJX94wTBR3aogoDV6MK7L3tkG4WaQ7KLTWjVST5SqC1v/Jr
	B9i6YUDVw6GSOjJpZEloIz3pwacq7bHOjAkmYfScnHHYoyzjxqlOvniB2VpiiV5W1AF8eyxsxBU
	FwaZvzo9GaKJcYDppdR+wi/N0q1RCLTCkLYO/++uR+gcBjTnkWtOa7yizt/Cq/cyXK5Dwy1etDe
	X6pJBhfbGT1bRgcjGV/06kYi9TDrsOfcuTVAWn51aNlEHz7uvLXuJxbWwP4dHJtMU9TpIvYt1xV
	KcdqCZIOz2TQpSfxF+7qY5RsrCJB54VLU2AgCwiilFBs/VilZZa1ZXU39+hqmzYoF68R0Kvn8RX
	5+o1J3C4LpGRzBoLnw6UzeONwp6QVrk5Rwurl9voLkEsdz580LMxcG57ryNz3CZCFTA==
X-Received: by 2002:a17:90b:2882:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b5e0699432mr11851274a91.46.1796728443613;
        Tue, 08 Dec 2026 03:14:03 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:14:03 -0800 (PST)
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
Subject: [PATCH v2 4/4] ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:15 +0700
Message-ID: <20261208111315.58981-5-phucduc.bui@gmail.com>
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

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt5670.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index c34e7c590c85..98fb43f04a3f 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -3315,25 +3315,13 @@ static int rt5670_i2c_probe(struct i2c_client *i2c)
 
 	}
 
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
 	pm_request_idle(&i2c->dev);
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_rt5670,
-			rt5670_dai, ARRAY_SIZE(rt5670_dai));
-	if (ret < 0)
-		goto err;
-
-	return 0;
-err:
-	pm_runtime_disable(&i2c->dev);
-
-	return ret;
-}
-
-static void rt5670_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(&i2c->dev, &soc_component_dev_rt5670,
+					       rt5670_dai, ARRAY_SIZE(rt5670_dai));
 }
 
 static struct i2c_driver rt5670_i2c_driver = {
@@ -3342,7 +3330,6 @@ static struct i2c_driver rt5670_i2c_driver = {
 		.acpi_match_table = ACPI_PTR(rt5670_acpi_match),
 	},
 	.probe    = rt5670_i2c_probe,
-	.remove   = rt5670_i2c_remove,
 	.id_table = rt5670_i2c_id,
 };
 
-- 
2.43.0

