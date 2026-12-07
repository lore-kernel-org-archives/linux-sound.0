Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643739;
	b=jFpMyGodud1K1GShxgZ00bQB8pp1nF7IpgvajxeV0rFqAhvRj/1BvvgobveWAjPBl1D7
	 h9lJsl5oqEkMuiBRNmA68SVPbjotpBUYjFOaZumZ4e1vHl/S4vVz+BPKHyW7QtSQM4eii
	 gYvCxWNLmvgZhhwtz0TEV14y5QsOV+j1SG82m3IYoDHYoxRCz9Vh6X5ptys/50IlbOPhE
	 4LAMhpNHHztqKyU2zf75XeHUZzdfmWgPNaJsw0Rq8W/cOsr4e7z/hq+pky8BUy3v1VuYq
	 LnZ587RebDLzdDgd6ENiDVL9r1RyrQPv2o1f0TKZ0Hd22Em3tBEsZMo5P2DV16JeA6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
	b=cr0Pmf+FfTbA5/od8lnQxLD3yM2yUlM6RddXku8AnazDsl7gJ/DVB75tgKtiIp6ZHR3G
	 coUTLT4I/1wB5NV2asa8hgTPhIkg917nm6CUCPaqFVT4cfCmqKFzjUFSXZjQAKXpOxvF/
	 9koVXjGBzujrL2ZebU47AHR07GRp//y/aqL77UbSFyT2w5I0p/avFfSBlsLCWh0Gw2xYj
	 QZMEJe3CJSKTLjKvVV+jP7lsKYZwAvIWDubaZA2XzkrWjVV+7ySfKoM0qmMkrGgMN8DZK
	 PFnwuhQ/YJB9Ed8Y6WxA9wHrNIi0XHjCdDgwMck+ncNlsMv41xSZvo5rJu32kcbcEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnqmMD0z;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180E2606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 180E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnqmMD0z
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f07a960666so32023005ad.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643738; x=1797248538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=UnqmMD0zJu/bg7b6FEreaE+Wh4rNxgcEVPpobfkZhBDq8nGgdUW7Nrpm3RFjPhZoAG
         uGq02jrTljYb5mR6Cg8V2n39MyqbGkkwuB6kfw10sNfVuIgZOpC7zW0JuqK7xWFhtXFD
         lIIol5NsXUOz8iR+n7VxfFy73a/w372cUEI6yHhideq8quZd4kvA9aff8VoM3GYCedyN
         RTngL7s3FsVrqZn+MliNVZWBqn+my+/LHzckZxqeMX8J07Kw4ckNNfzG3ieMKD+s8RQO
         N0AwiIwtsivbbp5wHaYttpkswj5+fW+z8nNUoVmchSXtvVyWJuodtcXXse8DadDZ5+Va
         hs4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643738; x=1797248538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rda8deqWZcOl0HxPSeZO/YHZ/soztbALbYf/JV4OrYw=;
        b=wh16T5Yt/tK/sBauJFrnNgUTpcyZ1fimvkTCgNOCsvN7j2gE5Q9L1w2mtlOjtiLQ1Q
         c3EJKgBbeX1/dRvruMvWkXq3MNXDF2YNK6j/5jhsMbql5N0sVHKjI1ZFflzIksJc3bBN
         25DRNiWDxJsuxk0XF5sJt7Scf56F6oqmv2NqVtN5VTMam2SG0uXj8inT0I0BPlu4ULnh
         ek0EqYfb8eTx6VclVlxg3xrW1bb1xFiC1HQ7pPhESJ9dZ8YlNn25Y9N6h4IwdUGYiHIC
         Bulifk4HWOn4YLTWma24uazru0xrtsCow74yA4bGAFkbXYpnVyfrqFwaBpgh8whUDxl6
         j4xQ==
X-Forwarded-Encrypted: i=1; AL+hErEqUWX2IOMXzrhz08DUSLuMebOtXbHTacCt+KmOZlRBg73urtxtsOlK1MHENcVPGjdsgbUe7XlyzrZPaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSxpZcy2MJM8hIZrCtyYnmtPb0uYqOuxk96ePf5fmlicFP7d3I
	qlLLnTB+X53/q7OoLQdjWditksF+GTlh1qCzT4+1kWxSUA1ryZH/b8W+
X-Gm-Gg: AZFdTZdNBJld76xBLjJA+l1kVOMnvyeuqQIOKoK/lcg2C6irbAqK+Pyy7GUpKRLi4AK
	ywBy8uiCgA4kpKC8UWOAvuyKsBYOgAnBWlrngCXV9FIeDPBFetXq2B2/QtWXaQZRi4UfsohGLdQ
	YaepTiNX6AWiH5P08MyAEixxtt4dWT7fE7gvL6qmtTIe/k1zJdOG0rScZ8++G6n+ZyJmCVYKGKq
	TRSjNpBE5n5+nrGWkfAyUP5EBA2xUsFK/XhPLXjSZ3+gK+T2r1sVEigT4CbSNw6dkpGxuUyicPr
	iitU44wSFl+by5UW/r2OuRGIVhT1EHSLnlrFakgIAEyBM4MspgzckZki//dnD1FlHU13vHQjlaH
	acvlicFqIq8XJb4HyhJosr/B9bQVq6EZwkmJYlDR/pS+1YzxfBw56Rm6l7CATI8THGCohWdLqkY
	Z/NmRAVQSy6MYos7zWZezAPC7E0cebhmp7Ck4yzGOTg31YRDQ/5lmxSe8LEPf4nJxwMVxeaUbtV
	SUjljf6yDO3s71NtS9omHiZrTpSRfcPDPV6/O49Qlg+PSNaQibljaV/rD4GU19FoA5c+vEzzko/
	Ispxq41VDNMYY7rPDOdKxrNvMiP1JRuH0gx3STx6aOXYBNdyU4ov5bhdmI44J2o4laksLKKWAJ2
	wozE+6ts+AieGIBCF6OrHHQ+9INESwB6baegM13DZngTa
X-Received: by 2002:a17:902:e551:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f1ba25a8damr106716505ad.61.1796643738350;
        Mon, 07 Dec 2026 03:42:18 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm48491605ad.1.2026.12.07.03.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:18 -0800 (PST)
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
Subject: [PATCH 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
Date: Mon,  7 Dec 2026 18:41:40 +0700
Message-ID: <20261207114143.491580-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114143.491580-1-phucduc.bui@gmail.com>
References: <20261207114143.491580-1-phucduc.bui@gmail.com>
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
fsl_micfil_runtime_resume() in probe are never disabled, because
fsl_micfil_remove() only calls pm_runtime_disable().

Call fsl_micfil_runtime_suspend() on remove if the device is not
already suspended.

Fixes: 367365051b06 ("ASoC: fsl_micfil: Add fsl_micfil_use_verid function")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/fsl/fsl_micfil.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/fsl/fsl_micfil.c b/sound/soc/fsl/fsl_micfil.c
index 976cac4ba383..e5eec68d0d91 100644
--- a/sound/soc/fsl/fsl_micfil.c
+++ b/sound/soc/fsl/fsl_micfil.c
@@ -1692,6 +1692,8 @@ static int fsl_micfil_probe(struct platform_device *pdev)
 static void fsl_micfil_remove(struct platform_device *pdev)
 {
 	pm_runtime_disable(&pdev->dev);
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		fsl_micfil_runtime_suspend(&pdev->dev);
 }
 
 static int fsl_micfil_runtime_suspend(struct device *dev)
-- 
2.43.0

