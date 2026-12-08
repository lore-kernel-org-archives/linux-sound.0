Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728353;
	b=VQhAYRVEcympnwoZqglIpiXipTyncIUwc3YznkwDIZVLU4SpsLW/k99AhR65TAx2Pk+/
	 TPPYthdny0fpNoODvb/WZXikoIq1BkGbAEPgULqr5+7Y3ZnW/7kxaLN6xQ8jqf7IO98wf
	 H/b2Rm3DAvy0OUSKrZ1CI+/bF16dxJYOJ5MsFou76QlfXZy0BCtKBB6rvbxjE31/ZbYGg
	 s/RoINTRxGOgKKVQ7UUQewSLlkORdtNrSAnbls+i37YyrZlRrgA4UTskGoC+QomFV+NII
	 UpI6j7wkfNQBGpwiAPIb8TQktyHOtdjFAvahJB031UT+r4Z7F9ttOs1qohM2HcDl+MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
	b=l9jnJF/o27ATOagh76Po7LDBezkQKVT6TDXl1LCbTye8SdzmPYBDj+3lMTKS/Ugmt0ny
	 BcvvxMJIcSqckd/vvxHnjFLNWcGix3k7QW2kB0A3VLSQRLYymw4kbldlIGpa3SyUL2rmX
	 8O3Fx3xTtckzWpqifiojnkkt8De+84Jwoizx2QCIMEDfGQh2W2Y5jTjN0zQF3wOBQixkI
	 o9CyoLwQTHW6cE+V2RRXdhOZhVDTqjsrVORgrFbAvdak1Bl5uPqxm2RZTniae1Q/UVvA3
	 0FeBHG/8nXmdFtS70jsMcuqR2uvmJwJL+asiwtCmiw4+XFdt+r6f2eUyj4GlXIAW5Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtfCVBZO;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71838606A335
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71838606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtfCVBZO
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso398103a91.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728353; x=1797333153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=JtfCVBZOXSWk8aLCMfFaolfJJqfLDJ/GVx1vbuj6r9df+G0YQwsYWM5HPPtpIPeURv
         LunxoEXa/cFbcBtOFxOSEXfXa3BTsUVkE+rVJJIMVpeoVCdNzJJJrlh27Cv3B3xGV9n9
         E9oC/IP+AYtvAwojyGSHquTCy5NdqEXizuLmT5kjVTmRTEiYIQCVZi0LdKS0axfsKQS0
         LiTCFo8erVHsvYm+3Fxce1o3e4vBnOFec+buwcUhcSEU+We74rtCWy4f7UC+V1ZC5jg9
         bub8YB71YXAwhYnJCrYTKZ/IkTvwVX4a/MFw9gOykA+NLs86ydGU1U0dzXIR3MJzwG46
         jR6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728353; x=1797333153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdjAa6uGg3P5ZNFmV3QzX3LLCKifcCZ2KYZeXyk/Nwk=;
        b=fiRXpAw10KOwshQjWkDrKxZjPnKmFwbpaUfrl0ndaN1A1Y4snwIv8mhthkVFHJJzy1
         5j4+p0bDsTacMQGhBu87QyDIG5Ql65B1mDO5gIb9x75XEodRKJg/+TTdn2NjnAh1R0Ja
         of+aU5ORIYzW/HVU+VGBgnm7KbkndA9ZtyVohnS+C2vZobKIy1yg7hcuM2wdcWhHvzzU
         x+AdzogV2rEqMYs4aiLIioe6AsJsPBO2OjmrJbQFw8AC3s5mmBcEXYw8o1h6HEVNilx3
         vcPVIx4Z+IyQf6DDw8nMxk+cXFKw07qFSWt9b8lMjPkAdGWhP++NLzxq+9fj0bqbUt+3
         DS/A==
X-Forwarded-Encrypted: i=1; AL+hErFthTga6Ue3xlBoMjn+e4l6cVfnd4c8bN7d0GoqBuPrFASKe1oQ8yC2qdlA0j7i3v/VbB74OyvtLMWesw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFigQOTSw+urOUnTaaFWc/21QdN4QCvIKjStYBm5z9BopdYKvdM
	+kViCP0L6JIrGFguBVPIC5jJksPdWDhii3J5u0u9CwXea6Uq2pMNq8Hg
X-Gm-Gg: AZFdTZdtHJHP3KPK7cZkesuQ1PHb0LsAGtHbErJqi2JPJkvjf46Ow75LdWIrjV2TQza
	d8LlG8DvPLqsJvbxUXJcYlE/9NhHeRkqys2o2CNOywxd6P4rdd8h/fkX/qArBvMOhgHTIDyeHHg
	ff55nyFiJQC80APUsyGUvM5e4Nd4B8QUvS+feepGXCsfdgs1ibi38+WKsky3e37kPgChpfqY4kw
	vZfZ4tRJzdEV3lmUCy15riCGOMl2aujacxv7uENQ5hwyO0xX/33AhZTqRqWiLFP9bqx01SemeSF
	0HoxtdVsdi93okPz5VKV640y0Lh69G5ujerZovTzRV4gD2hDLXne7CUVFdEScG8Ah60d2TD14Hz
	YbX5OdwC0AIdAXiYG7YVoP1PZvGr6OtYKmvviPniizJlYFlShBZc74G+DXDr/qOVti8yG08HVGl
	4Q23MpTClXR3dLfZ0XnfXLUL3KgYhSl77nDsMl4gRXneYRqPn+XiHwjzdYiYruzN7aEaL5zirOI
	z7aneysL/aUAFElLIwJlUtW+1Q8IRxlQ15DtnnvZhavvV4PLuw2gu1dU0Qh5OVI8V+VNB9mP6GF
	Owrqw/+gtF6MwLZhu5PN5eQy9a+huNQN6SHIUIQF5qxnBPY6tuvXsUifpaWtxdvL5SR/N6bKAjm
	XOZ8kQSPdvbdMWx0ZCdhumuCEs+i1choqdCvjOC0es24C
X-Received: by 2002:a17:90b:3bc8:b0:3b7:e55d:1fc7 with SMTP id 98e67ed59e1d1-3b7e55d3068mr6611274a91.32.1796728351910;
        Tue, 08 Dec 2026 03:12:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm3845968a91.6.2026.12.08.03.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:12:31 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Viorel Suman <viorel.suman@nxp.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/6] ASoC: fsl_micfil: Fix clock leak on probe error path
Date: Tue,  8 Dec 2026 18:12:04 +0700
Message-ID: <20261208111208.58926-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111208.58926-1-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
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

With CONFIG_PM=n, the clocks enabled by the manual call to
fsl_micfil_runtime_resume() must be disabled by calling
fsl_micfil_runtime_suspend() manually if probe fails.

However, if registering the PCM or the component fails, the error
path jumps to the wrong label (err_pm_disable) and skip this step.

Jump to err_pm_get_sync instead.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tags based on Sashiko's review.

 sound/soc/fsl/fsl_micfil.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 00711900b2c1..976cac4ba383 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1665,7 +1665,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to pcm register\n");
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	fsl_micfil_dai.capture.formats = micfil->soc->formats;
@@ -1675,7 +1675,7 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register component %s\n",
 			fsl_micfil_component.name);
-		goto err_pm_disable;
+		goto err_pm_get_sync;
 	}
 
 	return ret;
-- 
2.43.0

