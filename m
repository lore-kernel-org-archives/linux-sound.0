Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383621;
	b=EhGXLNLLS13EPuyCyka+9pb8r1O2oeGuBawMa4rbNlqIWZ3nJYyc/99n4ya0e/bK46BV
	 LhGn1294br4jtq6vgQaNvrbxpca6P2ePHOM4JvK8n7jcrb5FYQipyjZBfEkvl6ccaKzbI
	 Oz4WZ4BGrZrAUfZkdFCC7cM5I7IAS7BQ18rdTwK+Ed0IW9Gn47VohGyGhZjJLOqLmtrZm
	 VXu/XYFuGN2GnnYIAhqWI2UKbJ/PmKPsz/7o15J/02FRwC1bf2MvgOAGzlNdWGudyxhJ6
	 9GjxeJkyJIKJbYq5sWjrP2YDoehLXgy4ecZtOOLlJlwIr4aRW6CcKi0BsXUzkjj4Vqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w65VuNt+6iQsh8j2heXcxxxtqBotie9x/8npLQrDX+g=;
	b=CPahGcUEAZ8Q4SgDD8SlX6x3TiZtocoA9yQYsO32sXgnjVxgQghvn7v9eXRBJoh2w/Do
	 5CM17UwDFscyCc1mnbGYN2O0WOkqge8J6jYVdQyNREf3IVwTZPrXSdhiCzEGaPmSjKzuv
	 7Lwv7NE38GeeF1kFCwVzUTJyTtEu/krreInsIUN32cPRt9IUqDIeUFjxC3aiPdtK28PNF
	 ZQG4nNbugFzoNfRgzWps9W/0e/h8+g6JfqtjyeR1sBq99O7Cu4OL5EpW1nYHWgwVPtVOz
	 qhjCdaYVnPDRvjeDS/UEf0/Xbo/whFI1Z1cN7fAtN7iuzOXmPo2mLk4HuSKWOF8nZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5DIxhX1;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304C2606A330
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304C2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5DIxhX1
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2efe591a1f6so3352635ad.2
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383620; x=1796988420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w65VuNt+6iQsh8j2heXcxxxtqBotie9x/8npLQrDX+g=;
        b=o5DIxhX1h/DRc60Fh0dQhkPY5FxeyU3o7fyvuVh2GE4JPFc2Fy0gKwaTqcsHg358ay
         KdEyV7uzjL2JgTIpLfuGf/TbxRoXFv3o+px+neBr/uiJpsSA4Tb6F71G7+t677Ma0UmG
         gpaTcsouO3HpM/daPjVDXFJftcS0FQHSjDBeknH2aBNFoZK4XkR4akdrvWInzNKwc9ZT
         gGK84MPdXCgKPDZy2QsfXIqDYroH76xMX9YtbwnCCoJRoUEQq1bS80EEh62v7Ske310t
         vFYr7mO3Ug8Dn7TfWPJbbsXvEUPM1MuaFcmwcgxD+yZJimkImlB1o3kEjv1DNxiu5E7A
         DnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383620; x=1796988420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w65VuNt+6iQsh8j2heXcxxxtqBotie9x/8npLQrDX+g=;
        b=ZdwY19z56FgNmI0DZYtY3spK4VlStiZxkEjbsgsTFMhfI7jy2OQJaqOke5l1KdiOp9
         Iq/gHOptUEqLk2gXb7ofG9S4pA16qRrSEXIE01dI1TNPxWN01NOkIaryyB4oC5jFjPOp
         xM26UlPq7ITuOBHl4tYZpfsfNiZ74waJQnvetTYpStqQe0HwaxpJDh6gnlhzYkQO76Hc
         utkxaYSKVaPP8/LLW4GQ55uNWQc5ECJNtqPET6Mxr5RrJpCUURaOLrMtLgD840sx033A
         oIsRSvzF4HxD6SI25VqR/dzjl7CNBCI3olF99cgwcSoq3kvxe7AkKpK41Gi1GpKylMZB
         hJGA==
X-Forwarded-Encrypted: i=1; AL+hErG1C/rk9keCpdUpmf0iU9a65MFXe93qZDJmIOthoFAHRU8k244VhVSSFxZ0DNyGgonQpkF3ZlTtlDIKrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6YycxeBQYIrY8/Ol94CpTSZPKONMvwYjTV/mpHy3g5XJ2TLbX
	fVnuxVHoXVSehWaEl9uYe+ME1m9P0TvBLsU8VeWkI4BioVZFxVcNpblIsHh9Vg==
X-Gm-Gg: AZFdTZfjXE+PJCt3YKjKt63x10PV2Y7Guqyk5Mek0e9DKqkBJpFqOux3/V/zDr6jjI4
	2OeFkrnDX9vD9NuyX8+ht3XPT5s/8jrSRoAz9OV4vmegHB4JHuknhTEl+dctfXWMgXYbAUmUp/h
	4Hd0twj1L7BDBjhn0pMOY4R4jpvX3p93ztmiQJKJeoqhGnzLr8M69FvU7Vb2Ug2KHuiUFexYPqp
	ZMzvK4Th/VhE3jfWf7PGSyj7jgxxO6YjaVcl4Als5fzMzkPQ4glfMr3tZqavAJekDJbbavvt0Ra
	SCaeYtVnvd/haypZp70lbwshhEcwsd51OHLy/vaUgLfZWKxnfTd5U4Fy43fcj9q0t4nREWsguQB
	sSR5lfqAyleM8lkbqPEMhkY8ZOivivPREb2jwLotzrT9FMGndo2ior3oIPB/viNbpYEtWfZyEPw
	1JxKysmmdkbdf7pG4m8/wR5fh14/acH6S+aMoWNirB1Qx6ql5XwSecPetHiDaOCfL8xHXBJKeCV
	2LEuIAOuLc+cGxEC6xyqgaTPzc3eFqVGSZuMvtL80Qxr7LzYfVNo6JQIroKXrMuWZr693lbRew2
	i8xUS/85SpJW4iH+yKhdr4MIacpDDEK0cUCjkcW2rdnqx7aW0h3dBCY7uBITkyT2XtHb+HAs36T
	xcEaBryFOyt7n3hy58zhcdWL2lQi0VcG7fZPoy7ZzadN/OpBwOY3kg21qcQfouqo8aQ==
X-Received: by 2002:a17:903:22c2:b0:2ef:e13e:779c with SMTP id d9443c01a7336-2f1b9e66074mr17002425ad.6.1796383620413;
        Fri, 04 Dec 2026 03:27:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm10124665ad.25.2026.12.04.03.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:27:00 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: codecs: ak5558: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:26:26 +0700
Message-ID: <20261204112626.63927-3-phucduc.bui@gmail.com>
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
 sound/soc/codecs/ak5558.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/ak5558.c b/sound/soc/codecs/ak5558.c
index f4b3cb6f3c00..9cebcaf8b74c 100644
--- a/sound/soc/codecs/ak5558.c
+++ b/sound/soc/codecs/ak5558.c
@@ -465,6 +465,11 @@ static int ak5558_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
+	regcache_cache_only(ak5558->regmap, true);
+
 	dev_id = (uintptr_t)of_device_get_match_data(&i2c->dev);
 	switch (dev_id) {
 	case AK5552:
@@ -486,17 +491,9 @@ static int ak5558_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	pm_runtime_enable(&i2c->dev);
-	regcache_cache_only(ak5558->regmap, true);
-
 	return 0;
 }
 
-static void ak5558_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
-}
-
 static const struct of_device_id ak5558_i2c_dt_ids[] __maybe_unused = {
 	{ .compatible = "asahi-kasei,ak5558", .data = (void *) AK5558 },
 	{ .compatible = "asahi-kasei,ak5552", .data = (void *) AK5552 },
@@ -511,7 +508,6 @@ static struct i2c_driver ak5558_i2c_driver = {
 		.pm = pm_ptr(&ak5558_pm),
 	},
 	.probe = ak5558_i2c_probe,
-	.remove = ak5558_i2c_remove,
 };
 
 module_i2c_driver(ak5558_i2c_driver);
-- 
2.43.0

