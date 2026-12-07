Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643677;
	b=khkxYNuJBA81c955+WJKKc27UjaNnur5qUk0Nv+Q3VOkG774K5dJvBmKcbCWJ2yX6YMG
	 xVuO8YWVcd7EXP66/7IradC/WnwEVndV6c0qzFFTGbITar+w7uaLQ2YjvfRQdL/D0955m
	 gDBewz5BiMchwDPcRUCzt3MqVjf5PuHWy5I0MWaQ7LsygN44sHyGVzUYrpDMNvHvqELRC
	 0E/SQvZJl0EQfrl1jC0JeXGVcTQgmSaqPHuApxCgCfUUveXPjTuPAn6+zAGt6z4ZF7b1e
	 twQBtnMOK4/E9SXXsmB7d9nX8BYgtxFaPjy5qmUHGmcIP+Zg5iuHVbQnOMVqE1WJhYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gWBSXvy4obU3QVwsToU7crFmpKzFEIlqaQpcbr+Hfeg=;
	b=p6gWiO3AXA7i2/+nW5ZrLJBpdl+uonnANJjHxYfOE/c6GLLvwhXRrapS1lByKLdpeIna
	 TFFl5fe0xmJ5TH5aG/AFgA8qtKYbWaB6kCRZJnmIUicb8hNrO77fmvMV9qrfP5EngKh0I
	 8jp7MU0ixYlK1Lz/tgJyRkxfxfgwL3xGBq7Lae6o228nBpxgxjHdXpA3nvR6uKMuRpuVY
	 Sm8V4fxgLBwgCozFeYqb4wDzvfvVnvkWVjCxCtnAxdxxDPda5DkPqWpx5QIKo/vPVZI0/
	 CDQkJLF648pp34F7OFqxLkZOvgBBwmCqV7iOCcj/UNSoyvZLFjeLmoZnQIUkaoOxoPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzLDpDY0;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0133606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0133606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzLDpDY0
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so758188b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643676; x=1797248476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWBSXvy4obU3QVwsToU7crFmpKzFEIlqaQpcbr+Hfeg=;
        b=jzLDpDY0fvK2QLrTx9ePI9wVFEi8+kiQi94YyCasBjCMd0Ea2CfDwB/oaJ2MjOqSE9
         XKaF6+h4+r2i6KrY5vIVDbYVzLN+fjGiy6qG4BYg+K0yWXJNlInuF4CBBmK+yZmD6dGo
         n9hCw1qk+VUVfwbO7ttJBZEnPtReoHlWQFrxsTcwJzNX3K6bR3fpLkDcu7xvtHe5+lqZ
         FQNzdiBFIVxz04HLQS7ee0T02Ems3PAnT49Dpn56aFW8rkxD71D1niOQEDNhns6ZaNK2
         oBC9mcLN3077bVTmbqSl+Qmo/zU8nMMAXH0bCmg6M36ObSyNrxG8RkHJXYRDV72b8qow
         Ajbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643676; x=1797248476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWBSXvy4obU3QVwsToU7crFmpKzFEIlqaQpcbr+Hfeg=;
        b=0nplHjJR/HT7qNNb4NtcdHXs5LLM5x1NC0y9pSrsoCBq5mQCtAt14jN0RSsyQyTPpR
         UgJKVBs18nr+L/FcsORptRN3hSw7/HEz4IcjwsiaAEW0i/UF+8JBSBjBUN4dOfxTkdaZ
         qYDw1jsfGWrAXd5DwoOpyr7bVUYY7DvnskKYcAZeXDnxJYpbKYy59L7OiAmlBr6wqOvs
         slZ1o6sendaKmisV8mm1KWE8zq4Q5oNCtFsxZ6ULggmkBD3n0kaDhaq+tATZUtLHxMSA
         rrV2MtfqYO9oIj4FYWZdHWQ4NpFe7EzCY7LLSae742wXdsx6ei4zID+TEm0anpzZg4T8
         84xQ==
X-Forwarded-Encrypted: i=1; AL+hErHXVjF6fOWF+5Xgvs+X38h/eMPtFF8VNkVipeqhgaBgxV/x3rZWjR7GFUORkZtxkToYfPCaVLbg0//tTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGaD/xYm0fIpRmM+nVfOL6YjMI4bEaYdHhFWxpqogC/3UG1dNg6
	oXsv6qE5LHHBA0wmgor14QTh/4iXoOGdQC8kt83pirnBftmHFUH6BL7Q
X-Gm-Gg: AZFdTZdzYBZmn5TkSZtAjrRrrTRjgXMQ7IDQF3tBnxwI99JUt3rBXGCzUwQFSGgURLq
	J5ExC5XquK1nlhx6pZlunOjMLk6iw6dm/j6EbxR015eJnRLXHAyrQsq+jt9UA68sduuO9vOml6B
	el6D0rLmKZvkUxYC86z9VfypqzsR60wY2El+rW0eNC6W4uG5umb1EcldxL/iGHGQQlLq9u8liRJ
	vfNatddPAkGnsyTE74A3yOH6eZRh81cf3xvav7lnKuE/m7SlbwsSgbKSi3eYhzDiDfro96uxdWN
	wYCuuvYf3N69jre2JP+S4r8sc+WC6waaPMyMVYKcMpRtIK8o3jasR4kv2t+SjgTffriOrFuZagq
	TCN4OJB1cHjimBH22LBGHlW12lkGTDoWVC021bC9ks1z7pO6HcaCi+G6yAYIjpv6j6xRhPZL8d7
	HmIQVSjJdhynfA3kUT95wOe48MJB2VSwPP+I41538b+L4NeYsTVWDXurq3PJgfJIM7vkJaMrnpU
	siUO+Vp/S3GO8xlMsdFa/8KF+k63TkuLNtF7bzxG2R+eLnFMKNwZEnPOAkTE+cNu52VtjEXPTkS
	K9RkO5y3VIXOiF144P/bCBzRE/ZCbjyEo34aNUv2e2uqaM6BG/jNN8jmAB7deAzpcWT46FputmA
	qbBvUenH6c6hmNSrfl3LW9Aw6IEzNlcsES8qFo1BsUoAE
X-Received: by 2002:a17:90b:240f:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b7e5d32f92mr2795821a91.58.1796643675962;
        Mon, 07 Dec 2026 03:41:15 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:15 -0800 (PST)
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
Subject: [PATCH 5/9] ASoC: codecs: rt712-sdca-dmic: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:35 +0700
Message-ID: <20261207114039.491528-6-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt712-sdca-dmic.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca-dmic.c b/sound/soc/codecs/rt712-sdca-dmic.c
index a3ebbd65d3fe..2ce5106c75ae 100644
--- a/sound/soc/codecs/rt712-sdca-dmic.c
+++ b/sound/soc/codecs/rt712-sdca-dmic.c
@@ -786,17 +786,16 @@ static int rt712_sdca_dmic_init(struct device *dev, struct regmap *regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
 
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 
@@ -959,18 +958,12 @@ static int rt712_sdca_dmic_sdw_probe(struct sdw_slave *slave,
 	return rt712_sdca_dmic_init(&slave->dev, regmap, mbq_regmap, slave);
 }
 
-static void rt712_sdca_dmic_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static struct sdw_driver rt712_sdca_dmic_sdw_driver = {
 	.driver = {
 		.name = "rt712-sdca-dmic",
 		.pm = pm_ptr(&rt712_sdca_dmic_pm),
 	},
 	.probe = rt712_sdca_dmic_sdw_probe,
-	.remove = rt712_sdca_dmic_sdw_remove,
 	.ops = &rt712_sdca_dmic_slave_ops,
 	.id_table = rt712_sdca_dmic_id,
 };
-- 
2.43.0

