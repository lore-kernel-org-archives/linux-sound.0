Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044451;
	b=AbsFQ7PRZ7ANh1zYoFDN08qMyfSTQAlSxxGh6GJq0wd8Ppe9YTgn0NLvv3Sr9rQQST3Z
	 lz3G32BoFg2UkJ3KmVwYsZ0oig2Xy/s09IjlWOU79+hK35QiUCq6ze7GYsf2mLlvPBV1T
	 hsaR/G9BGjvX6zo2/LKRqWMNqKS2IQLnbd5+Dkdiie2v3FxVp+fYhte/b7PV027fGEMuw
	 6lcpQfxVPgWMNojQzWPVyxKxm7XIQ/nbxPbiiyU71n2ecOiXe5xJtfWvDKt3PzoW1zseX
	 ee9c8uyn14+mFFC6x0xinb0npw34xPaFBLbsuSB/cg/MV19SpctSxJ4i45ZFxhMnwKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
	b=TiVmWUGD0j12DQ5LpHepg/g0R6LOhMI9FzMMpz8NaOGb5qPZ8wfvzNg/yAnH2nvmJhzu
	 pQlAILmQ73aOX6+ZBaK0JGWXnfOJX5Oq006FxgwQjU0ew6k2YGfZyBIQSl9NXE46Oie+V
	 cg0eMe3S8yW2TaOAYXk30pHqzbyZcCxouvYjbamRdhxITdo3tEUWyh451UrqlJJMiR5QJ
	 wzh5Ag13lh+P6wPNhxQvyUDsNv9ZNXiBB1G1Bbiztq53ojkxHaNC9x+6vDaXOdLCZEgd/
	 YBLj6BAUvxzpWgOIKw75+kHOO+G+au31v8J5uQGfvvNxplhFgxro0eCcQzwFccDrj6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxeDegaq;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FDC606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FDC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxeDegaq
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso9540778eec.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044450; x=1796649250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
        b=DxeDegaqDPFuSfHDC2hNVVjX3Phk7ZdVfPD9Gqw3/n14N4/eBPE8fVW6trlh0VN/jF
         oOELHo+7CfsJN5t2dz2JEHxQ3xlbwbCn2/9SfvVh9OtmnBwIFvwh9upBJSl4UD8LNDx3
         6GJaQqluYaUh/zihKNZy9TNHoOoiM7f3koGxKKqe4brTz1szaN4uDqkpHkLWLNJA7BKJ
         kvXDXPIcwncKd0YtlxYx6ehPo+BRUlrlD42jbyA3cYZvZ+DUHxb27eGe0ZAEfS9DOyYY
         xRurIl9kdOJRZaQNl06Y/5CDXsKP13K4UC0v9/iHDWem0MKLDlSkVqhx4AGrw1L5Vpqa
         v1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044450; x=1796649250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
        b=o0ZqJthF5hbPpsJacJCMrCoIshu0GdmIj25HiFrAluY1tpTgrr9b/19oxn93fn6pxS
         7SbOX1vlYPa7ZqSrNYn0VzomYMVS0AHhBAC0O/NWzEtQ2i/SXuZw/XeooqMgKGnwW4rO
         wgCOq/a3M2laDNifRPEkKBRxX/8/KbpoFMGJdbOUhi/Iat2Er/HimCI/KaQ2aT7tXOQK
         rXLgACpnFiHaGGnzDxVDzfP4IPfbkOjDtaKN+XWJsuOe0fALjmXfdbBULyTGCuMvt65L
         PzoQdLq580Z2BJ+fGr17YCsMmB0DigQCJSXy66Jdea90v0SHBa+YdrxT8tgFayGRT7rR
         SuNg==
X-Forwarded-Encrypted: i=1; AL+hErGEOplsaqa0dhI5XiSSesifbsWyIXf0Ak4ceRJUesf3e/1DiJ68oY0rAAxzCKYUKQivl7Lp5tEz3vlK2Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ni1JbH2BNJkhnsLO4vE8Vh/N0CL4xMqhMDS08MIJve+H948XM
	Sievn5nWR9H3cxk97StW2lZnLYOrjwaxWNiUFzXzCgg0J76w8UYNbcEvMS5Xpw==
X-Gm-Gg: AZFdTZfDAOIhs9/dws7Dq0look36tL70RqtERp7TfR592nV7Fjf4SQkpRmnQbbbi3G0
	7hOSX/LGiuMs67AxbfRngFDWXIXD6l6stQONjyQgzstbhkDJGvfYuM/BSGrgUxKH5bfaMiax5vM
	6grHfczp2A1kg4K5ExeC7KhLagvprgSlmOcn4mhIa3Ic9oW/5xSx5ThUFB5U5eiafTllcAofH6H
	w2h3C0eVoL8zjVqf9MCMN8mCdQMK1yco0gtUcojNFNzDZIgWtaoz96rlA1Es8TP1MS1Jqe7hYQ6
	06xAsc/G91wl4fE8XDlC/kNZVWyb/f2+Ht+w8hgiD1soSK7iqozicjcicASzcqir9cf79xiHUBG
	URlrKUc7pu00VnzZLOjPxEoJpxSCJll8/uxjo3l7VFWwkRZT7dFIJRe1BmE6wg115PF96NJLGse
	T9bIvUA5iK9ZWXHWnEREZr8Wz9e+/PVvgFysRZNoR2KcSFRIklEwQ/j5dI0TKidD2C6tgFqUk9O
	SIQN8ZSRmICFBY5iVuYAQ4NELyeNi0LCO9T77zfKxw+ezA/luVOhXxhIwHaAzOoW5SQDDDDOCFg
	GOnYxLNudxLK1elWWKlwW+KuNNoBXuiCyx1jAYLwJTcRHrP5aQ==
X-Received: by 2002:a05:693c:69dc:b0:386:aff0:6109 with SMTP id 5a478bee46e88-386aff061f8mr24543343eec.2.1796044450419;
        Mon, 30 Nov 2026 05:14:10 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm60566268eec.17.2026.11.30.05.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:14:10 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	johannes@sipsolutions.net,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v2] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Mon, 30 Nov 2026 13:13:10 +0000
Message-ID: <20261130131310.3114-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
References: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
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

The feature GPIO implementation checks gpio_private when
cleaning up the line-in and line-out notification IRQs.

However, ftr_set_notify() registers these IRQs using request_irq()
and tracks the registered callbacks through the notify field.

Check notify consistently for all notification IRQs so that
registered line-in and line-out IRQs are released during teardown.

Fixes: f3d9478b2ce4 ("[ALSA] snd-aoa: add snd-aoa")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

 sound/aoa/core/gpio-feature.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/aoa/core/gpio-feature.c b/sound/aoa/core/gpio-feature.c
index 19ed0e6907da..2549b660caa4 100644
--- a/sound/aoa/core/gpio-feature.c
+++ b/sound/aoa/core/gpio-feature.c
@@ -285,9 +285,9 @@ static void ftr_gpio_exit(struct gpio_runtime *rt)
 	rt->implementation_private = 0;
 	if (rt->headphone_notify.notify)
 		free_irq(headphone_detect_irq, &rt->headphone_notify);
-	if (rt->line_in_notify.gpio_private)
+	if (rt->line_in_notify.notify)
 		free_irq(linein_detect_irq, &rt->line_in_notify);
-	if (rt->line_out_notify.gpio_private)
+	if (rt->line_out_notify.notify)
 		free_irq(lineout_detect_irq, &rt->line_out_notify);
 	cancel_delayed_work_sync(&rt->headphone_notify.work);
 	cancel_delayed_work_sync(&rt->line_in_notify.work);
-- 
2.55.0

