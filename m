Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322629;
	b=BzI4wZ7fC44y6+j1MPYNvVKVLC0vdPsRRo6PwHVoE4ybRYNjRe7LCUXSrjFij4pPfCLa
	 CJZ7E0VL3bj/N8fiy9V7VF1UhJjPMWvPKcfJN2rC60GCTfELnQihE6h1uI3IOavvtty/B
	 hriHht8BDhIa4Ivz2peN9z1+5PIVTkIwL4SHnHSY8/G4i3k13l1VB7d4GPxa38j1spf9m
	 ShKp5oE6Tm21s2lgpfAlN01mS88y6lWOr4dzIQnB5gRtTj/ZqgDBzGGQvCSKmVplion+I
	 23weffNX9z1zSy3FXJeL1Gs04e8tk1hSzcX6jEBl0KgCTmLJ1B9YQGzO3iytm1TBC0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
	b=4fa456LvHK8AOnToNgv/EyxeiDJyAELq/gA/iCG9ua33gZyq4Te34i6v3BP/6h+ql+T5
	 oZxwXSRiIbi46bN/Ph7UY9VFS8PBB3RlVD5vpAo/QJIlSBdFIdmLcvDBYxWz9deZ8SKrZ
	 CTCITJ36CvfBYVyth9FuiJvTnl6thmna0JYkbE/6MgzGu9ujPh4VktRr6yc02z75W/Kfw
	 XHpBszKVR1Siop3SsnpMD+Nb9rfmDYL34joxofVsDVRIndNmE6BrbDNXqrtIZOIXtDZa1
	 7GRl7ggP3IxbtBilpl/AFxHItP89cjSI9OhBeqPrR9KRFdGbnwRpN2+/f1j/lF1P1+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/kHj2s6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFFE606A335
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAFFE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/kHj2s6
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-677d35fd1d2so94929d50.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:30:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322628; cv=none;
        d=google.com; s=arc-20260327;
        b=d4VsFCGVN+LsGruwXiahuAwoiq5OcSRzdRu8YsrssRd9iwZogocP1ZkU5Vnpk4PZyZ
         AneP0yiWx4OBNxFhp5XrEvjhdx7BXXYLoBLsrTxTSwZ6LblvHn5mdCbI/pdI4AFNNC/x
         uWWs44oo/SohQVQkDS5f1lZySU/RTmzRq9CwRk4aR6wHkwWrHjt7/x6kNtnO2MZ1WqeD
         IS5gCm1LloQn5HA7OZSzGY9kkruVmv9+IMNMt746J2dXFsmtFkq4ieh758VSF1sLbuil
         AsbCDKAaiPzb1HGE/XMdckqnoUgjbwF+FgYorPAOBz0TuAkvlI8lCVlKbC6gblXBflEc
         iYRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=bdkiOLbkb2o3vYDyM8YgIURBtLsaGBVV62ilnsB4TLJreycNBRbDp5hMaNFgv9Btb7
         BhpjsRLKkowsAoM2AWYu22kJSWAc0SlRu5d1yv8njbiAy6k+ZRe8wpp2HLD8QUti0OjD
         ueV4nFBAf3Q1b6vq2YnVBlGSbhKMYamiT9G1Eg9yopyX1pC+Fq50ZLj84bQCazEuR54K
         d/cwoPG+yC3RPce2MAf+oGfLoFFt23WWDRahCy0LVAk8RRomhGgXs4A+RUnxhR+e+dTK
         O72K7TiLFXoBccVUq0F6Iy/bIxyGS807v9cCAe1cFNBHAhiZSKODW97AThM9UV7mR5Ha
         K+Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322628; x=1796927428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
        b=b/kHj2s6c8P9u9cWG9+0AtHT7+KVvn5HPOTjDrFP6dGuWu0gpotdnrlK0e5oeWc8KE
         Tfi6x0oWdI5HPhRByL1RXXGJaRKIXb63TVClb+OYxhmKMRHK2NsuLsuMeWWTJjh/fHQZ
         STw18uYJSjVk9bhhN7UvfkTkH5Q8sKM7y/edrj5U+bb83X17YxMaq/4Lr9IEQl/MFvyx
         1aOf6qCbKvhvFwU5Rt7JR7b3VWbbkti9athWlp57MxK+TS+4/Lffdqq1RBP0Yo9IX2du
         elMXtBZcAPBnd06HA5EaK4lrWJsxs2fSCNnn8wfyd4G4naqX1BcZSqO6tMr88Tza4+LG
         sBsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322628; x=1796927428;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRniahpWLgifpWyQOKpOxVA+jk4AzRxmJ1ht3Pg4e3I=;
        b=gMGAicm0RgiFj2vb2hSyW/d5qODhOjPJMWe4/uBWNeeaSjWxc8hBAB6lXsMaLLmiCV
         uhGrGQgveZCpYyzmBERmhJMCmWGHNNOfGKy64tpkAViRtKUm6vkFhCMrUHJTs4wtEu6i
         RuYdjy4DrObXnE0en7YSwAI3CITUhXbMbWn2KtKmKr7CeqjuuN6TScjWc9w8YqHKs/or
         ulUFUHqKcjwV1DKiZvxxP/PYH9Nb3x1YQqf5ZHgohJYUuPC22Uw6gjRdqwvhuPW9ZUZ0
         ZmPvLVOm14kiP0Qf+8kGNYNOsLTJWxk5uGd03o/04U531Mm9gfAg7/c3H6ZEc5macqui
         i2Ew==
X-Gm-Message-State: APuU4Z9VE7iz+2XIGHed1zpF+99g/2O0V8y8lMCFcP6dhEtSbVPGTZ22
	yaXCc8AVTGaz+KPv+cpD3/oZJpBYDfjaR5oxjwRumkNBOVjkYwOa+cjodyqenXJoz766aYX4oOR
	5o8CcP4eys8+mKR6kzZOz8wKUHViDlvY=
X-Gm-Gg: AZFdTZeF1PyS9lOQEtALiOKTeGur3UZoBXMkZe64t7Jbb4dpwVK5cQNJH/wZRcBOirY
	ftauOjD65GUHYa2mVwLL+GMDHmgJabObAMZrZgEfWYorvAJV3fpXFNY94DZjNcrIn8BVJsqDnhP
	G5CM0L16VXP34UxpiuEBcFLZ9QHdnsTLAxAWiAFG6FBky3GBkJ1SZNZvPbrcSfH5RaHlwiKgxah
	V9becbcHW3E6IObPWdufoMpxVi+MKC91FGazvfYq7kY2Cnj36v6sSpXcDOaCzzCJPySOmQweyue
	bgLczZhY/oQdqDeixv7sRY6SHTnDCPbMupLboxDtP3verW1yM8CbXfKA7eF9WOlO3PheBVuV9nx
	XIcCOc1bLyvAmYJNsbaP+fC/BNQ94S7aOKhwjKJtRxnzxAipV3Psyv8k=
X-Received: by 2002:a05:690e:128f:b0:67d:c8a9:c607 with SMTP id
 956f58d0204a3-67df447fee9mr18206827d50.58.1796322627772; Thu, 03 Dec 2026
 10:30:27 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 12:30:27 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 12:30:27 -0600
X-Gm-Features: Aa3M54qHqatWPr8ckQoaQTdYLApOpq7po2u4EkTL9bVFyEuLMRXK_HL3puIi6I8
Message-ID: <CA+gYdc3DYp8VYtro_XTCP+C8ps_+r=Gguo5bWahj_Rpi1cmM6Q@mail.gmail.com>
Subject: [PATCH v4 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The IRQ handler dereferences adata->pdev[0], which is freed by
platform_device_unregister().  The IRQ is released only afterwards via
devres, so a spurious interrupt in that window dereferences freed
memory:

  BUG: kernel NULL pointer dereference, address: 0x10
  RIP: acp6x_irq_handler

Disable the interrupts and release the IRQ before unregistering the
platform devices, and return IRQ_NONE if the drvdata has already been
cleared.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index baf2baeb9952..a961e38c25ef 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -133,6 +133,8 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
 	val = acp6x_readl(adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 	if (val & BIT(PDM_DMA_STAT)) {
 		yc_pdm_data = dev_get_drvdata(&adata->pdev[0]->dev);
+		if (!yc_pdm_data)
+			return IRQ_NONE;
 		acp6x_writel(BIT(PDM_DMA_STAT), adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 		if (yc_pdm_data->capture_stream)
 			snd_pcm_period_elapsed(yc_pdm_data->capture_stream);
@@ -355,6 +357,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
+
+	/* Stop the shared IRQ before the platform devices it dereferences
+	 * are unregistered.
+	 */
+	acp6x_disable_interrupts(adata->acp6x_base);
+	devm_free_irq(&pci->dev, pci->irq, adata);
+
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);
-- 
2.56.1
