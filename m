Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043804;
	b=sH5/FJGZMNX9ugzBgIxPeBE3FZTdr10fTFPug/ZAhVujTAM2L5DYmapw+iRUnGZBFPjK
	 rE0zOZhfi2Ah/Q0mnCTvMBWEYfSq0lOnY1DcderdhMWZt9slzzWih2FZHsjfDEH4dzQiV
	 x6BQi9NtMxeONHOXs9UckzliPsx9JHFy+ew0vjuySeJRFtSCakKl0xCjQXnNC1An+ZsqQ
	 a8ocOOUWDUhD3QyM61jdb+8jMqnYeFaUK+gV980RmcrrML2ObgcUOfi9hNifF47xZNdg/
	 mc5wQUjygwZVLqu6UlGygNGR04N4w1FXLpyvDm5fMTS6SYr1wcG0tWNKznbPO5SZgHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
	b=TqlxBIO5ztiKwsYcdH4Q5777TnOQjznSznuweNPgjMkFyIEiwVFpxArLcfahGQduXuMB
	 nosRBaU1ZDsu/2d4TmmiEz2sRC0DxWx3ddPPSDdbFWVU2n22ncza4FrA37UtgVemsxNvb
	 sZ1OB95zl6/8agpk2h7Eu3ZnXmqazqjPWGxNUP74zVWJyxtBIoxBpkF0WlMJU0sfIpUKp
	 oinqW5m7LKGa2wKPu/xukauFUx7wFk7KyiTp6dYq19M3wm3HxZD94bb+j5rJN75WWdl9F
	 mehDBQeyjDn1ZhIoOv+pxL4j7kk/iNMRhHxKmRatcXdUXiW2DVRERmgOr4BMlWTUd+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QzC1x7AQ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9F6606A335
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9F6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QzC1x7AQ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so14041426eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 05:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043803; x=1796648603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
        b=QzC1x7AQ2ultRHOhC0SbHxceIo2lUSp7T0NzR2Z3l+ngwUJpP+VJALS59RMwiB/o4z
         OkfVMPcnWzOUUAbqTJYmtw4eUGchtLEzK1+e+Fz7b+KIz+lm/e3wjUJMgxvUqhr9T/Dk
         n+j6BWH8N0PLTjMT9iAqXxM7+/z6xSnlnzrBKjOaC0J59ZcRoUwkQuJRrjs+q+jwvJ7U
         uR1snhUmDlWt+t0F6qPbCmD3DyjkyXs7j/tkCHjxjmBFscrWJ1bHRPnNCzhawHXeYEUs
         BzXWFZhLwxRbg6dprNInswJI0F+gPPH3K7bUQcM3KhokoNJ32dna07ACBMLiIRoEfzqL
         E0pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043803; x=1796648603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
        b=aCsoejRc0OM8dNMpjlHzhew3Le+3ohNRaLpwj75Bl+X5VntQhMYnbytBJ+Mp+tEgXw
         UFYSBYXq54OtElb6ArGSXrHwV519RBHLxL95C/L74qY02E5EqwZ8Ba0378O9Mu8tDwVv
         yqH4sDxruxeD6+9zkd3PnagYIS4HQbr4Uy7hPIuAVSKlOLrx0nMuAf45FX68cgUwXy7W
         GxFQbvYqSMKhcyRNInKt3g5aCQSwlrINwucWgTZ6SPW5/h8I9fVTXXCyat0mmJPYDWPL
         x5WHXebtCttdMABIImC935ARW1YkOgF4ByV9WxXiUVD9OClXiu/+3HsEeRYE21KT7ujf
         cUgA==
X-Forwarded-Encrypted: i=1; AL+hErEBojEIcj9XRvzmaOvQfYROu0Bd2L8LVVrBmwbycB6I9YZCgFdjep2VWiU8oM53bD6KyiIsE2tyKOs9mQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9bj6wYCnAH7D9ggXzS8crs7IuiHz3RlCvOMMGld+4Vv5Qi9hoq
	LddiS3OREOdwxkuR/8IMJvFOfOMT6l32IR2PPalMcJzuwYRueIRdGC+C
X-Gm-Gg: AZFdTZfdnPbrylailbHcSqe3LxJH39RYsxwy6DTUyXsOggVIWYjfa77u6mHmCBK9CYl
	sdWpAdY9eBgkwek1GGVGnm03NOJQZ1yHx+YN33H7sgMdX1tgNCij6XtOmmUHs2wU5qVzWKcNPF6
	WdilpMykXPMvKTfnZFJ49l+XDMcWM0av5L0MTUIY777+XWdTpI86+eKHCEj1X4rIZbAL66TcpGc
	Ik3MUVGh1y7kotbtlQyI19+iJCBz2iNzW3Xu1iJRIgDYlDUB9uROMppiYjVDbFXzVMnGAvo/8V2
	IjfD4nFp4yca/dHhZa5vqsJvDd/86G/2Oz2yR+kWC/xIhnu1ew8JFoyEsKoDG1AxwSMYp5I5FNk
	BaWOsIUAzbjqxbl0IcEAAkkWn36vToj09UKN9hZo5CItzRpzh3NsLpsBhxxsu/FxodNzPSYF8aW
	ZJvJghiqMEdgRUMuBDiEWBpEKNo0uQ27AJVZi4BnKUiGjYAq0Slk/Mw6OEH+7JuHhzOUHnGAsMF
	pKQ9uIRCOyJKak4mwSTR3r93vPMX4+mU4fbODlkWxZkDlzaV2W666RQnqTmEJso6zaPRmVLXzjX
	Sz4k4AhLeXdEo2xX/wfrY2G+Ko7Ymfd16QwAiOehuiH4ffM7CrBKNVOITncY+DZPdQYpgIk=
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr26727862eec.15.1796043802805;
        Mon, 30 Nov 2026 05:03:22 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm64236215eec.0.2026.11.30.05.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:03:21 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: johannes@sipsolutions.net,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Mon, 30 Nov 2026 13:02:32 +0000
Message-ID: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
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

