Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643661;
	b=scfVBPVv8Q1FaBaoojRqIMBAgDmGi4eKdYtzsoNjuQQGDVzVVImXuJE3bPXmMrfIN3hy
	 hqRDdKXhGQFr8ALzhqvKqR+fN9HMBKZ/5vbtzrBdHW9ud2AajXW5XtX/cyQqzv6Fub/gI
	 zizh52YjHxwVUXbkeB1R/Qwjj3NB6xy6NR6fpL6T0astWTiWyISKRma3Ow7jiHOxQXGpg
	 gQoEfi2JS/kYtXJ7IbvJuvj6KXA/KgwgNI5h76yd3SwQV2ZvEnVsiDr9fAbtKxV+swNoR
	 DaovYudEnGWOdz/ShYDK/b+9s6lay4Lis30YXzo3mhTYylCJUl9ogs0Q4C28bscLunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XuawyvoAf2415tD/3UTwoP9QbY4qIuxSAaKxr5cV2WQ=;
	b=r+W1gpMZnJ8iap420lnPQ/57fW6O3ze6gnYim8GgqCKKCCENtnTPEcwUA5qkxv8TNOfC
	 8jBwwwLqzHBemNX4IAqDXl5qPMMERdCw2cHhmACxU4+rOuDnode4rdnb4t4h9s2TKEVSz
	 vr7279W56GDvZagjLvF/47GI5YkzQuEhITTOME8yASJeeGAWVSPm1QMEDTWEfWRwead4A
	 ca2KLi5AJ/DyuuZgm5+xWuiH1z5n1fko+taIYDzpl27o2BE6WRpoWVEBapYLSC+Qi8vTe
	 IhQfHx7Q41TgfhlfQ3Pv7Nk6DyZwi9ghDEHXFyhoZvgMF5w6qyEKb4xIeaERyWSnnxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbrWuZDo;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3E6606A33D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3E6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbrWuZDo
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso1708207a91.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643660; x=1797248460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XuawyvoAf2415tD/3UTwoP9QbY4qIuxSAaKxr5cV2WQ=;
        b=MbrWuZDodsmY7SlL0rwKanKwEE0Hqi2LWW0vEzjGgTwioL21dRzyji9R8QI4BT/9CA
         nGLUZUk6hfpIDtXmSMFFc1iXOcXVAGBToga6oJgY8jUNbbilRRG6P3uQcaO5MzpJnFNo
         ckDjjs5bWhd/f+i/y1clFoLcKEzo6TB4MsqFpi6XMgSAmrhW6wYQEGM59QXisWZc6sSp
         P2/2+tjQdM7PfCZVk0+rpjF0q+yI3HX0rAsznn2j4JWCr4kTssqaixik8m978Zgoco9Z
         76hRbTS11EbA2OWCcCJ0wN/xkQh4GH8lz2xSHIdhGbRpTGsD4zMglDDRJMgrjUq/NgXv
         tCnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643660; x=1797248460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XuawyvoAf2415tD/3UTwoP9QbY4qIuxSAaKxr5cV2WQ=;
        b=nbCF25Cswc2g2gXu9+JNKFJWt3y1siYFQdnPNttijrIMnuyOAh8RrPFHxK9xRUgEXZ
         m4lAUe/XlAGFAkp6rLPXXFler7d/EsISMipbb9VktkDmE2vu1/rCnYTjLkLb0FelwCkV
         8wkm9xzMbaO1C/RC16cNbWKk/dkLMn33Ovq+5oGnQBUGtdhLIPM+VSjQs6vCnKsqYUcf
         qxf/n4WSmWBRV1TaIRx6qlVxVKaEKOSsR8iRx/Lk5wwyZdghZ0zPTlS6frFe0znX5/BK
         2kcx+EVVYxzpb1do8T3NV9rkclEM0VUWQNmSJ/FBiWetLUSgXM6zSACqI4+UrkIYuXEW
         fBYw==
X-Forwarded-Encrypted: i=1; AL+hErFUj0re8q77KXCVsBSFMlroYXWojlv3R3DINViOeG4cqSs+z8jiOv7SNqUIE10dO4wIwNPwvWo9XIW0OA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFp0C2OfZfM5Zb2vLveDoAoZj/ph0TiRcerpo0E7KfFb3t79+I8
	s70cAzOSd4egjuI7IfVJ2kv5VQNcuDBB/WuQBwizNjjhys3YW2fjxeWY
X-Gm-Gg: AZFdTZe3lCRsAmZ115ckI2UGspFP5/y0/92XkPr0/7B9YIjMqlv5B6b6Oi2vtzeKthp
	9lkATTSuZpQwA+nel3uHhuguzKNhzfxZtpX6dDaisgE7agkG7JnAgec4IdGxdGa4sToTVZeO1vR
	8tjDmm9pdXHIsJexLFshAS89my3N5EtWepTcBtZO53qMrEKyaX/Rr3Gt3d/RwoLyswMORo+Q1HK
	dG+ofbK5P+1LQuRFK7P42YzUVxocroEfuQDXQPLjmb4gGNxRZWSFQC3TUoDZXUUiB/bDM58PLAr
	zINyHI4xtoi9mftS6BZvz1/yh6oIFWByVCJVpX8bopTlzRsiyevM/osm5E/Rh8/RIrB5XOIXgTG
	6khTRcXN+pYT8DDm65YSIlcxPwUV3NeBfy45mjXc4tXAKTlVrDiGw3On+cgYGn5+xytfaZAlm4K
	kFxXgCKmXnXPx3id/t+AqJ2GClCPE/buq2O/qfjTBzH7Fzr25mDoiCqZauIvbuFc8spNbiz7Xt6
	ZdwdgoSomju4Y/b3etRwxg+BRTi+UPD+3uxSGfB0xxVEsj+Co081OMEBFUj2XOIja0IbH2NKeFp
	cJeKDh6mWNBWgcFrLOkMUoogLutKpD/RVvBaF/FrOc/2qDV0m2CvbUGyeYvJK/QfEfEkQsceiXS
	SHeeEuulfs4b9rFH2AalahSJr/n6nEldoq3Ldl9TUr4OpS6zkuuGf580DrGqQYfzZMw==
X-Received: by 2002:a17:90b:528d:b0:3b0:e388:d9c9 with SMTP id 98e67ed59e1d1-3b5e0619995mr6039557a91.12.1796643660118;
        Mon, 07 Dec 2026 03:41:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:59 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/9] ASoC: codecs: max98373-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:31 +0700
Message-ID: <20261207114039.491528-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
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
 sound/soc/codecs/max98373-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/max98373-sdw.c b/sound/soc/codecs/max98373-sdw.c
index 331bbaf8d12e..a1b8820849c3 100644
--- a/sound/soc/codecs/max98373-sdw.c
+++ b/sound/soc/codecs/max98373-sdw.c
@@ -768,15 +768,13 @@ static int max98373_init(struct sdw_slave *slave, struct regmap *regmap)
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
-
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int max98373_update_status(struct sdw_slave *slave,
@@ -832,11 +830,6 @@ static int max98373_sdw_probe(struct sdw_slave *slave,
 	return max98373_init(slave, regmap);
 }
 
-static void max98373_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 #if defined(CONFIG_OF)
 static const struct of_device_id max98373_of_match[] = {
 	{ .compatible = "maxim,max98373", },
@@ -867,7 +860,6 @@ static struct sdw_driver max98373_sdw_driver = {
 		.pm = pm_ptr(&max98373_pm),
 	},
 	.probe = max98373_sdw_probe,
-	.remove = max98373_sdw_remove,
 	.ops = &max98373_slave_ops,
 	.id_table = max98373_id,
 };
-- 
2.43.0

