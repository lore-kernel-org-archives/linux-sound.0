Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358093;
	b=RF4QuwB5rvN4KsaFpnFYXaE+pqjgu/qEbXyO6USPJTB1SoprSEJJRcIlAhSkF1fJukOR
	 1ey4MWPmEkHDe7v8Sp9S8/d1gKAi9C00pkzDi7M3RZxqT5Jim1WF45hKft6HNfVhiNBEp
	 fKoeHzxGNjA4vXn97pqluEzJ9qvbwEAN0fiFaprZiV259hf7d5bmy3gwNEcTwuDBlkqab
	 tpshinvM6NpEQA1a/C4tBmeH5MHcAyUQH4QWy/eBiYHwBnTnyh88o3B/SJwhfevTkwAq5
	 C8EeBRAcPajfp683yYnDd56kPCwEmQM6/tUJvZm8CcQjpHbhymbpn9DHUgZyLvnDybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o51YIROc85p9gVA5QNI5o1Etw98GGhngiIMZgYJbQSM=;
	b=DUfZq581n495pTkzR95zTAXc1EM5dfBVYA37KNNUZ/obsAyJLfRxa39NyeVJyHQaz/M0
	 zr4jlORYGTh9BxSYEgVXGnE3QT+vg3+Oocr7OZADbhRt+0hIY4ULZdYxT2k+V44evoO4/
	 Ffarnzqc7ACg5LSeZiPpjqGZByZ0a1z2waphbfPvAU2XMJlxpQUFX1yWIGEH/QU1hvpjI
	 glB0cbdqxDOoci0tA5/yAqGjE077QpLn3adngxabW/BLKKOTL4iohgzSdHlmhB7jZ8F96
	 KOp3JJOy13uQUHx34Gu5sv3tZf/a87MGDFt8yfPo05DKSl/D9K1KeDj2VVZ+MnM8otg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WR7z9l9c;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ADA606A336
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 04:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ADA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WR7z9l9c
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so262048b3a.3
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 20:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796358092; x=1796962892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o51YIROc85p9gVA5QNI5o1Etw98GGhngiIMZgYJbQSM=;
        b=WR7z9l9cS0HhNFVGHfZ3EmF+Ma7RwLDWlpgrQOaKUKVFBDwdfTlXasPIfDK8L56cLP
         mBqtdAXtG9SSbQ4Zqfrzt4Wa+3sdO86u4hB2jfTqEeoXittwUdWrrRpu3eJikNfZarYt
         Qc941/+syVTKiml1Gp9bAXHw6kSeoTDIRdZgbcG5fev5lyiFyYbPeeDqwGMSU2eRqBaY
         vaMfGlFVkuOKH4oRGK5/iP09hMN97yNt2k0Yset3VZCzDNEOpW0HEPMVHx53j4iOo2VA
         qeNWBRX+waa2gwtIeTuHHhIe8mST5aQRdDM09DUnUKWf6S72lbJ+pNl2fY9UYg00Dv3D
         qvNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358092; x=1796962892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o51YIROc85p9gVA5QNI5o1Etw98GGhngiIMZgYJbQSM=;
        b=rwuVIojiQAuWGZwn+7WzR+bGhBwYdV+yMQWR0jOz0jdFZkB6MdrTVI88nL14KUJPbD
         aH+Y4E1AEYAREMR7CkoIeVaozodG01atPt9AOGUaIvByntzmAR7g25gsDkCPh1i8YWvE
         L2NqJkfJY0qFghI2p0aUfNzX0fnPQmdUY+CZ88Ufrwa4aaIAxJlN2ImahsGuuNnzArl1
         kT0wnFDUdhaZ6oTfp1jm9ZqjB4uI0utRxUVHjxM2NbgCTOrbNHO9EjLhXveF41WDvCed
         Vb1e9om7VjIKqEIP952rxKNWYRg/lTq35N5aStcO6dwL9QULJRXuN+7krO3eGqx5LLxT
         asjA==
X-Forwarded-Encrypted: i=1; AL+hErG5v7jqb7fcP7fGIHP7rOrtgtjdxWL1oPC4sqyfTWGFYqoFBTjg+obDqZEJH3pGZ3/TzwVDURLOklt3NQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/Ypo9nTIKNX96l+xqVT9hec8PmkFiWYM9UhaLMwWOL9QKlehK
	NRUxPGSjxiBNHdveAloYw76rVWbAGJ/cqEB0xgFnyNRDGry61h6KsNyW0uib0wqonnsZzQ==
X-Gm-Gg: AZFdTZdLVeVycn7X+fu4BUZt6E0FkJwjEO1Ia7HU5VCy+DR74hH8T2bViVyPWogO/+E
	SHeMd8TSZ9O216hfCuNowi4Y16AJVQ7OCzPFLZtGwbIwYSvg+438+2lGH1hvGHhCgA23GZJdh0Y
	jdv7O9P21he7Tpt/dELVq8/Y8kXKmDv6G7WElSOIE1j2QFWOXE/DprmXWQBmXJ+2pzeIIl5m8qn
	fO02Y+/ppMYuBlfqenOcD9eu4wKI99JSJalxYZUsWhLf719KE2oADLf2pi9jbprT+0oPGEUc7Vw
	4JK/H+Gv+GiOf84sTzI1lG/g2WTvIVcKOjt92a6M0lJdsHF87ogL8bPmSP1Z9Q/NMsn1wgF0TR7
	CS5f9INQMS6/ow8bl3VGY+bB8owb/Vf/xRf+si49Vou8fdquJ3T6UaQpy/wL3ch0WRbYTKOQ8Sm
	erb9jOq9+q68bWpiOHaZpV/Pe7+JtBKPhIICvqsmLPtIlSSBGfGWf8t/ZKZBHcJ71X2j101dHqg
	BCR1Tf2bjVzsN3soxgMgmvZsmUl1Tagw5M0up7Nrmh/Wo04j4ADvVhBY8N9WNO0bWI2WixjuNTI
	AlMaG7rIAJinyFnd8c50CGKdhR89bu4eXRDYk8n8Eyi/wi+HO7zLM5GfTfFWTv1jPnZEVr09ztK
	VxSmZEURDoR/Rx8RDC0emLsbj6+TSREDQ0Il+RUZC3qavav3y
X-Received: by 2002:a17:90b:2710:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3b5e0600de4mr562833a91.18.1796358092001;
        Thu, 03 Dec 2026 20:21:32 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm628326b3a.15.2026.12.03.20.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:21:31 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ASoC: rt5645: stop jack detection on component remove
Date: Fri,  4 Dec 2026 12:21:25 +0800
Message-Id: <20261204042125.412564-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203085309.2392653-1-shunsheng1218@gmail.com>
References: <20261203085309.2392653-1-shunsheng1218@gmail.com>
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

rt5645_i2c_probe() requests the codec IRQ and initializes
btn_check_timer and jack_detect_work, but rt5645->component and the
card-owned snd_soc_jack pointers are only valid while the ASoC
component is bound.  If the sound card is unbound while the I2C device
stays bound, rt5645_remove() leaves rt5645->component, the jack
pointers, btn_check_timer, and jack_detect_work active.  A pending or
IRQ-triggered rt5645_jack_detect_work() can then dereference freed card
or jack state.

A few paths also touch this state without consistent locking:
- rt5645_probe() publishes rt5645->component before eq_param is
  allocated.
- rt5645_set_jack_detect() updates the jack pointers without holding
  jd_mutex or checking rt5645->component.
- rt5645_jack_detect_work() checks rt5645->component and reads the jack
  pointers outside jd_mutex, while holding jd_mutex across
  snd_soc_jack_report() in the jd_mode == 0 path.
- rt5645_sys_resume() calls rt5645_jack_detect_work() directly instead
  of queuing it, so cancel_delayed_work_sync() cannot wait for it.

Protect rt5645->component and the jack pointers with jd_mutex across
probe, remove, rt5645_set_jack_detect(), and rt5645_jack_detect_work().
In rt5645_jack_detect_work(), snapshot the jack pointers under jd_mutex
and call snd_soc_jack_report() after dropping the lock in all jd_mode
paths so a jack notifier re-entering rt5645_set_jack_detect() cannot
deadlock.  Pair WRITE_ONCE()/READ_ONCE() on rt5645->en_button_func
between the jd_mutex writers and rt5645_set_bias_level(), which runs
under card->dapm_mutex and cannot take jd_mutex without inverting the
lock order.  In rt5645_sys_resume(), queue jack_detect_work under
jd_mutex and flush it outside the lock to keep the synchronous
post-resume CBJ detection from commit aa98697c7dbd ("ASoC: rt5645:
improve the depop sequences of CBJ detection") while letting
rt5645_remove() drain it along with btn_check_timer.

Fixes: f3fa1bbd836a ("ASoC: rt5645: Add headset detect function")
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v2:
- Use WRITE_ONCE()/READ_ONCE() on rt5645->en_button_func between the
  jd_mutex writers (rt5645_set_jack_detect(), rt5645_remove()) and
  rt5645_set_bias_level() under card->dapm_mutex to avoid a data race
  without inverting the jd_mutex -> dapm_mutex lock order.
- Keep calling rt5645_irq(0, rt5645) unconditionally in
  rt5645_set_jack_detect() so clearing all jack pointers preserves the
  existing behavior.
- v1: https://lore.kernel.org/r/20261203085309.2392653-1-shunsheng1218@gmail.com/

Based on v7.4-rc5 (fe6ff8d5d675); applies cleanly on broonie/sound.git
for-linus and for-next, and does not conflict with my separate I2C
probe-error patch ("ASoC: rt5645: stop timer and delayed works on probe
error").

I don't have physical rt5645/rt5650 hardware, so I tested this in QEMU
(x86_64, KASAN + PROVE_LOCKING) using the in-tree snd-soc-rt5645.ko
with a virtual I2C bus, virtual IRQ, and virtual ASoC card:
- card unbind with I2C still bound (jd_mode 0 and 1), mid-work I2C
  stall during RT5650 button polling, and rt5645_sys_resume() racing
  with rt5645_remove() all hit KASAN slab-UAF on the unmodified driver
  and pass cleanly with this patch;
- also checked post-resume synchronous CBJ completion, concurrent
  rt5645_set_jack_detect() (both set and clear-all-NULL) vs
  rt5645_remove(), jack notifier re-entry into rt5645_set_jack_detect(),
  card rebind, both card/I2C teardown orders, and concurrent
  rt5645_set_bias_level() vs rt5645_set_jack_detect() (0 KASAN or
  lockdep warnings).
Calling snd_soc_jack_report() on the snapshotted pointers after
dropping jd_mutex relies on the ASoC card keeping snd_soc_jack alive
until component remove finishes, which matches the in-tree rt5645
machine drivers and soc_cleanup_card_resources().  Build-tested on
x86_64 and arm64 with W=1 (0 warnings).

AI assistance: Claude and Gemini helped trace the component, resume,
and bias-level races, extend the QEMU test module, and draft the v2
changelog.  I reviewed the locking, test logs, and final diff myself.
 sound/soc/codecs/rt5645.c | 103 ++++++++++++++++++++++++++------------
 1 file changed, 70 insertions(+), 33 deletions(-)

diff --git a/sound/soc/codecs/rt5645.c b/sound/soc/codecs/rt5645.c
index e14b66d3118da..f0ee6fc0d78cb 100644
--- a/sound/soc/codecs/rt5645.c
+++ b/sound/soc/codecs/rt5645.c
@@ -3103,7 +3103,7 @@ static int rt5645_set_bias_level(struct snd_soc_component *component,
 		if (snd_soc_dapm_get_bias_level(dapm) == SND_SOC_BIAS_OFF) {
 			snd_soc_component_write(component, RT5645_DEPOP_M2, 0x1140);
 			msleep(40);
-			if (rt5645->en_button_func)
+			if (READ_ONCE(rt5645->en_button_func))
 				queue_delayed_work(system_power_efficient_wq,
 					&rt5645->jack_detect_work,
 					msecs_to_jiffies(0));
@@ -3112,7 +3112,7 @@ static int rt5645_set_bias_level(struct snd_soc_component *component,
 
 	case SND_SOC_BIAS_OFF:
 		snd_soc_component_write(component, RT5645_DEPOP_M2, 0x1100);
-		if (!rt5645->en_button_func)
+		if (!READ_ONCE(rt5645->en_button_func))
 			snd_soc_component_update_bits(component, RT5645_GEN_CTRL1,
 					RT5645_DIG_GATE_CTRL, 0);
 		snd_soc_component_update_bits(component, RT5645_PWR_ANLG1,
@@ -3278,19 +3278,27 @@ int rt5645_set_jack_detect(struct snd_soc_component *component,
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
+			WRITE_ONCE(rt5645->en_button_func, true);
+			regmap_update_bits(rt5645->regmap, RT5645_GPIO_CTRL1,
+					   RT5645_GP1_PIN_IRQ, RT5645_GP1_PIN_IRQ);
+			regmap_update_bits(rt5645->regmap, RT5645_GEN_CTRL1,
+					   RT5645_DIG_GATE_CTRL, RT5645_DIG_GATE_CTRL);
+			regmap_update_bits(rt5645->regmap, RT5645_DEPOP_M1,
+					   RT5645_HP_CB_MASK, RT5645_HP_CB_PU);
+		} else {
+			WRITE_ONCE(rt5645->en_button_func, false);
+		}
+
+		rt5645_irq(0, rt5645);
 	}
-	rt5645_irq(0, rt5645);
 
 	return 0;
 }
@@ -3320,12 +3328,13 @@ static void rt5645_jack_detect_work(struct work_struct *work)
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
@@ -3336,11 +3345,7 @@ static void rt5645_jack_detect_work(struct work_struct *work)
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
@@ -3407,14 +3412,20 @@ static void rt5645_jack_detect_work(struct work_struct *work)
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
@@ -3450,8 +3461,6 @@ static int rt5645_probe(struct snd_soc_component *component)
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	struct rt5645_priv *rt5645 = snd_soc_component_get_drvdata(component);
 
-	rt5645->component = component;
-
 	switch (rt5645->codec_type) {
 	case CODEC_TYPE_RT5645:
 		snd_soc_dapm_new_controls(dapm,
@@ -3493,6 +3502,9 @@ static int rt5645_probe(struct snd_soc_component *component)
 	if (!rt5645->eq_param)
 		return -ENOMEM;
 
+	scoped_guard(mutex, &rt5645->jd_mutex)
+		rt5645->component = component;
+
 	/* no machine driver to call rt5645_set_jack_detect(), so detect here */
 	if (!rt5645->pdata.jd_mode && rt5645->gpiod_hp_det)
 		rt5645_irq(0, rt5645);
@@ -3504,6 +3516,23 @@ static void rt5645_remove(struct snd_soc_component *component)
 {
 	struct rt5645_priv *rt5645 = snd_soc_component_get_drvdata(component);
 
+	scoped_guard(mutex, &rt5645->jd_mutex) {
+		rt5645->component = NULL;
+		rt5645->hp_jack = NULL;
+		rt5645->mic_jack = NULL;
+		rt5645->btn_jack = NULL;
+		WRITE_ONCE(rt5645->en_button_func, false);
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
@@ -4342,6 +4371,7 @@ static int rt5645_sys_suspend(struct device *dev)
 static int rt5645_sys_resume(struct device *dev)
 {
 	struct rt5645_priv *rt5645 = dev_get_drvdata(dev);
+	bool detect = false;
 	int ret;
 
 	regcache_cache_only(rt5645->regmap, false);
@@ -4352,10 +4382,17 @@ static int rt5645_sys_resume(struct device *dev)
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

