Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287996;
	b=JQ8eZuyYil1+oQkiE1FqT6JL1JVvgqM7mLVhUKeLr8XMfLkYrVwrGoRnj1JREPkVtyeD
	 9v7r2aMJXb1JgH+jm615ZhehUfXgooQlwhhYz9W2QTDT5Oh0RivvtCL0HIHHtK1I0Tf+v
	 dOiBdrc2t4FG5vOApp5hFXgg1XYjBJscWL69URG72iBtJ8t00icCLA8c4gmoA6Mb4sbsH
	 OO0kiD7kimIaLHwXXoIXjRGOlkA6AD6VwEcuNkmUYMjt0hVSXpT4qiZnV/endNkZ7iKfb
	 bsaywuNJYSoCp4177xeeGgdozave5D+8Mm+erEX7OqgNH57hiGWdvBoxuCUd0K6q9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pUN2aa2/tmpE3vHbjPUEXZ98M8ld9GslNTMdbT6R5h4=;
	b=QAfyisgvP1uvtM2VOJGkusYfsiv1X5PbITI6frV0x9TbmJsFb4CkD2raT9YGCvGkas3Y
	 RIm/LyuT3i0OJmQru+LqD2OvxbUO7c7XlBYDwm1FnNA2wtLqK/wVpiQB2ofUroaY4mZKi
	 1T15PSQtruZ6C4lmhQNB2OP6KzXi+RnKbYqhH5yWLcajxwFbaNLhBy7DqRzu219GcYHpW
	 HiOuWkTVT57iA2ZY8hELZh+lW1TYk7ZqlfUeed+ioqiLfIhjc0sv8E3xoTgPn9VvrPO1Y
	 KJnmLrAeNmXipF4uMrkZ1N7lTydQgg5vu7WXEU1etrtsxfFyCPDu3jSFUQ/ghCI9gJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDj8Mmqy;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC646606A32D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC646606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDj8Mmqy
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso5202589a12.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 00:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287995; x=1796892795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pUN2aa2/tmpE3vHbjPUEXZ98M8ld9GslNTMdbT6R5h4=;
        b=oDj8MmqyEvo1BknNoASLjg70zNtlVXRSMrkOmGn1fwjWSE9dB8uU0nWi6SPrwMsDc6
         PACjDoe27y5Y6YuMLU2TTC855rK1Lvp98aAsB6mMnHUxNNbdlWHxkW2GSQKLpD1wufqc
         lYbD3nPV3pLzekmPegYWWWH6i98ww2OkKURiZqTPYDNZenHzKnWTGtXM6jRg00z/Hfm8
         icjlh4Uvu5eImLG5NHd29G/A7/vjbszI5o2cPzw1oRQazQQrpEtRjLh7rr7bSgzxLvN5
         DdjvNzBNs7+RgyTogoTl1ClwhiQxFUuZC9FTYWfmjlIhs6EST5b2fZvnSXP3bDR34AG9
         dA/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287995; x=1796892795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUN2aa2/tmpE3vHbjPUEXZ98M8ld9GslNTMdbT6R5h4=;
        b=RVwTH4uBUlbM38k4wdxTTvtgx4uI9GTd8QV08Hgky10GPEB3x/q2OVnbMAFslyFPOz
         /j+hlMUc1cr8eTz5U5V/oOz3JyDxsCFzKDXnIxda0tIAkYPeN0jLjBWAI/HFCQxAlwyD
         TE9cD+97F1ajJfsuCU8Z9kIj2NUo46nOYhoS3dHoBfMMyVxAjOrf47TfO8ZWhIAGch5I
         IhMTUn05CptE2aSRKSj6+UWmiHjAvwEyQ40Y9EGn0M0+inQ/K5esI7ZGOfSw5C2SDQtM
         M52vzuh89MfkpmZMvitaZeP03Fs9SwaCqVtvpsz/vLstvpnaaPq8lbc6Jw8UeMt+2QD8
         ezmA==
X-Forwarded-Encrypted: i=1; AL+hErGP2pVm0rBdwCO0Do9b/abyOxkUTLGYeQivbdn3GlajGHI3GfF/FO9nzhHmKBrkKSdfRYLAxso8MpsAEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9H60pWgcv8vuRmv2xLR8NACd8iJSb4a+v0gbGMsWrM6XVKe9RB
	sfUL1iX+zMqHH0bLqHfIWwDeLzv0VyOKUAPruaOZlO5qfIWYfW4rCikJ4tD9jg+ZbRwFyQ==
X-Gm-Gg: AZFdTZfCBNHb3nSSQcaxkNJu0q+XaT7c7ZBlWsM+kIqDTInBEmZTVcBhm0c8yaGEIVA
	9C24vPHsLKC2ytDs78t2rkoN3mtzejUjXt90aj15x5I16enRsD2kv8NOR6KzgWg8iRkCnth+XuZ
	h6eQF6PgNuJC5Hi32krYHDNT7SlSgHK2isgTzupaWO1KZ0s6adg8MK3xOoZ20OOSGmK+YFHkcOC
	lY/nzcL1+yE/xkUzwDj4rpGVKQabnZY8Z9dZhbT7e6zaEFpOWj2I+Jwn1PZwDbG32HIGIUcYDB1
	udA+pGOIS0eldZ+VI4LwxLaARdgfDea337ujWFzW/98IA+3RaSBitMnIh0g4ZsaZ/HDVlebC0lQ
	1x/WYbGc86m9pinVwIpO6/Xe79PCQKdZYtRvnKjNj6kGoWRuwykwSG42B6I5+cKm4nEApTLVC/b
	kZTZMjaWPxzQFP/e+HpJxCVloIF0Y7nNdLLa9xvl6Rj0o7xSf91SrPJRu8nxpxcFQZ7BgIim/vx
	j4mFmrpwR2CbhWEEa7HskhZJ01BN0s0nQQGVD7JX3AZoKGMyvOeOVZ0HTdQ7KwkiOhj00euSyNz
	F3CFis3rGvJ4i8Qm7e5Bj3Tb9HbQBNUUjRJfwA4bWsXYuFVSnp0706jLXnjS115oIoaauGNbknu
	6GvJh8liGmzSLqzZdh+ZbjdwbgLaANK7i5o6HontHegO34pwqwVXxF9REI8BKACinpTvgZeEc0A
	Yla51T89UIFXBEkWOADrzuO6I=
X-Received: by 2002:a17:90b:1802:b0:3ac:a139:1b13 with SMTP id 98e67ed59e1d1-3b41c93ccf9mr41122249a91.29.1796287995100;
        Thu, 03 Dec 2026 00:53:15 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm3332959a91.7.2026.12.03.00.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:53:14 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: rt5645: stop jack detection on component remove
Date: Thu,  3 Dec 2026 16:53:09 +0800
Message-Id: <20261203085309.2392653-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

rt5645_i2c_probe() requests the codec interrupt and initializes
btn_check_timer and jack_detect_work, whereas rt5645->component and the
card-owned snd_soc_jack pointers only live while the ASoC component is
bound.  If the sound card is unbound while the I2C codec stays bound,
rt5645_remove() leaves rt5645->component, the jack pointers, the button
timer, and jack_detect_work active, so a pending or IRQ-triggered
rt5645_jack_detect_work() can dereference the freed card or jack state.

Several jack-detection paths also bypass or split jd_mutex:
rt5645_probe() sets rt5645->component before eq_param allocation
succeeds, rt5645_set_jack_detect() updates the jack pointers without
taking jd_mutex or checking rt5645->component, rt5645_jack_detect_work()
reads rt5645->component and the jack pointers outside jd_mutex (and holds
jd_mutex across snd_soc_jack_report() when jd_mode == 0), and
rt5645_sys_resume() calls rt5645_jack_detect_work() directly off-queue
where cancel_delayed_work_sync() cannot wait for it.

Guard rt5645->component and the jack pointers under jd_mutex in probe,
rt5645_set_jack_detect(), and rt5645_jack_detect_work(), while
snapshotting the jack pointers and calling snd_soc_jack_report() outside
jd_mutex across all jd_mode paths so jack notifiers cannot deadlock if
they re-enter the setter.  In rt5645_sys_resume(), queue jack_detect_work
under jd_mutex and flush_delayed_work() outside jd_mutex to preserve
synchronous post-resume CBJ detection from commit aa98697c7dbd ("ASoC:
rt5645: improve the depop sequences of CBJ detection") while allowing
rt5645_remove() to drain it alongside btn_check_timer.

Fixes: f3fa1bbd836a ("ASoC: rt5645: Add headset detect function")
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on v7.4-rc5 (fe6ff8d5d675); applies cleanly on broonie/sound.git
for-linus and for-next, and does not conflict with my separate I2C
probe-error patch ("ASoC: rt5645: stop timer and delayed works on probe
error").

I don't have physical rt5645/rt5650 hardware, so I tested this in QEMU
(x86_64, KASAN + PROVE_LOCKING) with the in-tree snd-soc-rt5645.ko on a
virtual I2C bus, virtual IRQ, and virtual ASoC card covering:
- card unbind while I2C stays bound in both jd-mode = 0 and jd-mode = 1,
  mid-work I2C stall under RT5650 button polling, and concurrent
  rt5645_sys_resume() vs rt5645_remove() (all hit KASAN slab-UAF on the
  unmodified driver and pass cleanly with this patch);
- synchronous post-resume CBJ completion, setter vs remove races, jack
  notifier synchronous re-entry into rt5645_set_jack_detect() (0 lockdep
  warnings), Card 2 rebind on the same I2C codec, and both teardown orders.
The lock-free snd_soc_jack_report() after snapshotting under jd_mutex relies
on the standard ASoC contract that card-owned snd_soc_jack objects remain
valid until component remove runs.  Also build-tested on x86_64 and arm64
with W=1 (0 warnings).

AI assistance: Claude and Gemini helped analyze the component/resume races,
build the QEMU test module, and draft the patch and changelog.  I reviewed
the locking, test logs, and final diff myself.

 sound/soc/codecs/rt5645.c | 100 ++++++++++++++++++++++++++------------
 1 file changed, 69 insertions(+), 31 deletions(-)

diff --git a/sound/soc/codecs/rt5645.c b/sound/soc/codecs/rt5645.c
index e14b66d3118da..92a54e66f14c3 100644
--- a/sound/soc/codecs/rt5645.c
+++ b/sound/soc/codecs/rt5645.c
@@ -3278,19 +3278,28 @@ int rt5645_set_jack_detect(struct snd_soc_component *component,
 {
 	struct rt5645_priv *rt5645 = snd_soc_component_get_drvdata(component);
 
-	rt5645->hp_jack = hp_jack;
-	rt5645->mic_jack = mic_jack;
-	rt5645->btn_jack = btn_jack;
-	if (rt5645->btn_jack && rt5645->codec_type == CODEC_TYPE_RT5650) {
-		rt5645->en_button_func = true;
-		regmap_update_bits(rt5645->regmap, RT5645_GPIO_CTRL1,
-				RT5645_GP1_PIN_IRQ, RT5645_GP1_PIN_IRQ);
-		regmap_update_bits(rt5645->regmap, RT5645_GEN_CTRL1,
-				RT5645_DIG_GATE_CTRL, RT5645_DIG_GATE_CTRL);
-		regmap_update_bits(rt5645->regmap, RT5645_DEPOP_M1,
-				RT5645_HP_CB_MASK, RT5645_HP_CB_PU);
+	scoped_guard(mutex, &rt5645->jd_mutex) {
+		if (!rt5645->component)
+			return -ENODEV;
+
+		rt5645->hp_jack = hp_jack;
+		rt5645->mic_jack = mic_jack;
+		rt5645->btn_jack = btn_jack;
+		if (rt5645->btn_jack && rt5645->codec_type == CODEC_TYPE_RT5650) {
+			rt5645->en_button_func = true;
+			regmap_update_bits(rt5645->regmap, RT5645_GPIO_CTRL1,
+					   RT5645_GP1_PIN_IRQ, RT5645_GP1_PIN_IRQ);
+			regmap_update_bits(rt5645->regmap, RT5645_GEN_CTRL1,
+					   RT5645_DIG_GATE_CTRL, RT5645_DIG_GATE_CTRL);
+			regmap_update_bits(rt5645->regmap, RT5645_DEPOP_M1,
+					   RT5645_HP_CB_MASK, RT5645_HP_CB_PU);
+		} else {
+			rt5645->en_button_func = false;
+		}
+
+		if (hp_jack || mic_jack || btn_jack)
+			rt5645_irq(0, rt5645);
 	}
-	rt5645_irq(0, rt5645);
 
 	return 0;
 }
@@ -3320,12 +3329,13 @@ static void rt5645_jack_detect_work(struct work_struct *work)
 {
 	struct rt5645_priv *rt5645 =
 		container_of(work, struct rt5645_priv, jack_detect_work.work);
+	struct snd_soc_jack *hp_jack, *mic_jack, *btn_jack = NULL;
 	int val, btn_type, gpio_state = 0, report = 0;
 
-	if (!rt5645->component)
-		return;
-
 	scoped_guard(mutex, &rt5645->jd_mutex) {
+		if (!rt5645->component)
+			return;
+
 		switch (rt5645->pdata.jd_mode) {
 		case 0: /* Not using rt5645 JD */
 			if (rt5645->gpiod_hp_det) {
@@ -3336,11 +3346,7 @@ static void rt5645_jack_detect_work(struct work_struct *work)
 					gpio_state);
 				report = rt5645_jack_detect(rt5645->component, gpio_state);
 			}
-			snd_soc_jack_report(rt5645->hp_jack,
-					    report, SND_JACK_HEADPHONE);
-			snd_soc_jack_report(rt5645->mic_jack,
-					    report, SND_JACK_MICROPHONE);
-			return;
+			goto report_jack;
 		case 4:
 			val = snd_soc_component_read(rt5645->component, RT5645_A_JD_CTRL1) & 0x0020;
 			break;
@@ -3407,14 +3413,20 @@ static void rt5645_jack_detect_work(struct work_struct *work)
 						      RT5645_INT_IRQ_ST, 0x1, 0x0);
 			rt5645_jack_detect(rt5645->component, 0);
 		}
+
+		if (rt5645->en_button_func)
+			btn_jack = rt5645->btn_jack;
+report_jack:
+		hp_jack = rt5645->hp_jack;
+		mic_jack = rt5645->mic_jack;
 	}
 
-	snd_soc_jack_report(rt5645->hp_jack, report, SND_JACK_HEADPHONE);
-	snd_soc_jack_report(rt5645->mic_jack, report, SND_JACK_MICROPHONE);
-	if (rt5645->en_button_func)
-		snd_soc_jack_report(rt5645->btn_jack,
-			report, SND_JACK_BTN_0 | SND_JACK_BTN_1 |
-				SND_JACK_BTN_2 | SND_JACK_BTN_3);
+	snd_soc_jack_report(hp_jack, report, SND_JACK_HEADPHONE);
+	snd_soc_jack_report(mic_jack, report, SND_JACK_MICROPHONE);
+	if (btn_jack)
+		snd_soc_jack_report(btn_jack,
+				    report, SND_JACK_BTN_0 | SND_JACK_BTN_1 |
+				    SND_JACK_BTN_2 | SND_JACK_BTN_3);
 }
 
 static void rt5645_rcclock_work(struct work_struct *work)
@@ -3450,8 +3462,6 @@ static int rt5645_probe(struct snd_soc_component *component)
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	struct rt5645_priv *rt5645 = snd_soc_component_get_drvdata(component);
 
-	rt5645->component = component;
-
 	switch (rt5645->codec_type) {
 	case CODEC_TYPE_RT5645:
 		snd_soc_dapm_new_controls(dapm,
@@ -3493,6 +3503,9 @@ static int rt5645_probe(struct snd_soc_component *component)
 	if (!rt5645->eq_param)
 		return -ENOMEM;
 
+	scoped_guard(mutex, &rt5645->jd_mutex)
+		rt5645->component = component;
+
 	/* no machine driver to call rt5645_set_jack_detect(), so detect here */
 	if (!rt5645->pdata.jd_mode && rt5645->gpiod_hp_det)
 		rt5645_irq(0, rt5645);
@@ -3504,6 +3517,23 @@ static void rt5645_remove(struct snd_soc_component *component)
 {
 	struct rt5645_priv *rt5645 = snd_soc_component_get_drvdata(component);
 
+	scoped_guard(mutex, &rt5645->jd_mutex) {
+		rt5645->component = NULL;
+		rt5645->hp_jack = NULL;
+		rt5645->mic_jack = NULL;
+		rt5645->btn_jack = NULL;
+		rt5645->en_button_func = false;
+		rt5645->jack_type = 0;
+	}
+
+	/*
+	 * Clearing rt5645->component under jd_mutex prevents jack_detect_work
+	 * from rearming btn_check_timer. Use timer_delete_sync() rather than
+	 * timer_shutdown_sync() so a subsequent component rebind can reuse it.
+	 */
+	timer_delete_sync(&rt5645->btn_check_timer);
+	cancel_delayed_work_sync(&rt5645->jack_detect_work);
+
 	rt5645_reset(component);
 
 	kfree(rt5645->eq_param);
@@ -4342,6 +4372,7 @@ static int rt5645_sys_suspend(struct device *dev)
 static int rt5645_sys_resume(struct device *dev)
 {
 	struct rt5645_priv *rt5645 = dev_get_drvdata(dev);
+	bool detect = false;
 	int ret;
 
 	regcache_cache_only(rt5645->regmap, false);
@@ -4352,10 +4383,17 @@ static int rt5645_sys_resume(struct device *dev)
 		return ret;
 	}
 
-	if (rt5645->hp_jack) {
-		rt5645->jack_type = 0;
-		rt5645_jack_detect_work(&rt5645->jack_detect_work.work);
+	scoped_guard(mutex, &rt5645->jd_mutex) {
+		if (rt5645->component && rt5645->hp_jack) {
+			rt5645->jack_type = 0;
+			mod_delayed_work(system_power_efficient_wq,
+					 &rt5645->jack_detect_work, 0);
+			detect = true;
+		}
 	}
+	if (detect)
+		flush_delayed_work(&rt5645->jack_detect_work);
+
 	return 0;
 }
 
-- 
2.34.1

