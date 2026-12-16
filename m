Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399038;
	b=ktyOVJB35CQKFuYW0Xz2jqhS7ocYrJ4spXx/42gQCciRtBayJA+e/wWxXWAjV6nbmKZq
	 gW3ZzQNhdqMYoIWSdfFddrFPLH7E2FOxPW6EhNP93Drd9NgjSqxKuRwdQoLRxMobjdEt4
	 HVWT2Hp+WpMgkPaDEzAPTaYKWYvCZXt9mAHWRl/O1BPyte96053yQuCJX0IiPMn+nQVZm
	 YkD/zaL8W0z2UjBGj53jY8FwZ4p+VLCMQeI5TCXjU9Ohgy5EUGRGA/S/jvXLIVWGon08r
	 k4N8GjBO41qoKYn62Ya1SSSWwKIP8dSGOK1UnCdyoGRzHM1IWK0U+SiS22xdOO3mSFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R6MCMkLcC3lbzEhrg9R7iOREnQcSxY0o6OsHZd/Xkq4=;
	b=17g+hasaYWeEKE65TGwz/NrGn6Jf8rW78MUtH/fvxOzioZI4WkOqCUH2oIEsUsPnu/Bk
	 Zi50jHCey2xZxAozLl0vgviPUaFwJ2ZkRZXaQl4I0VRI9w3rn7iNfXdjvO4VK7/70Jf4T
	 X+ETk9RAEVsFdpHQbHmKy7SW4n/+D3ONlJnEypQVd2I7ENA7pf88qJNgL2zDHHwPjTrCi
	 9ezzYeYbGI8e6ktcJduiB9i3IMHw/SXuSarZ+dW75dhSsQMiF1BbUsSwVc2l0awetlzPd
	 vIfAKjnE8EjoD3oC/I0q0TStdH9nqyx0KvSBytK0w+CM0wvdXGAUJfXq8SKNOkShFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXgsGJRN;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDF0606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 05:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXgsGJRN
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so893383b3a.3
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 21:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797399037; x=1798003837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6MCMkLcC3lbzEhrg9R7iOREnQcSxY0o6OsHZd/Xkq4=;
        b=tXgsGJRNDY38I77oDNW3XI1Fi4Ig6e0wr7aDrQrg2io34o6672VKlEsU2/trUuCU0S
         tTF63f8YYp7Hb7w8F1ukN+VAoyCaz3BeG0zkYNa/FIqVn7xroJk/Kgao4YD8KPOzQnNT
         VcZ0C4s2uy/lT04czrr8Q/4OewAMa9syE4+YrId1D58Yie4UcKgBq/KKEdrzAjN7w7LU
         0pbyEqlmOwnFLPUyLi4DGuFtu7REBlpSJ3GBvpXpYdEShY+4Cvf5O5pu4HBxs8ErV9pX
         4TstsQCuOGC4uWMnREg3sojdpJU2nafQl5nNZT6+I6OX9U4fsCJLYoim2mWihypZesH+
         aT4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399037; x=1798003837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6MCMkLcC3lbzEhrg9R7iOREnQcSxY0o6OsHZd/Xkq4=;
        b=f22vKHFqMtCHdXlHYzildYNiDUGvX+VCGz2MrjiODeKl4y8IuecmOguEyWTjswfHN8
         XCKWK6N/h35kYw6HZfPjdyrcPyPCXsDHbDC+vyL3do21+/UV0AhCd985asa6lcayQQJX
         BuFYgfno9ZTwktI2XyrOh10WOnaG/9iLlMLOz4b5uIQXC6tWwy0QlbFXNN/psdtR0kG0
         NGxOrytUCK0Z7pPnCAeyUzlRjOBH3OS6OpWJYrQv7Dp1NZZWvjRRcC3vK0+uExV5/P6G
         V9sYF6whKSC/EFatlLNTJL+UB+uLfOJxgdcSLt740AsrSkYMhRT0VQULEzd2MuEAPUgF
         Ti5A==
X-Forwarded-Encrypted: i=1; AL+hErFuYNWw9LGsKpkURTBBy2Rl+kiF4uTeSoO4f7Kg2xwbTKKc+TrB8iusBKus4vHjwfFhd2kQ4WepLisCKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYiIw2tLMnCxXHiQoP6NFadedBikoHjbJRMClp5dit3kdfGVWL
	BqfGvgHRHYCmRWIq7RCwunDcZmmZMT22GQIqhaygBrpAiLDqQGD5Pjg7
X-Gm-Gg: AZFdTZeWdHlL8O/FOKlvOT9Pe9wyHEXUJDQF7k/IaCeYX+1Acd+iVlZZHS2Ry+pLIvX
	Sq4GGy53WfWZg/JjrAsDe/WDjoQrkNgBJaBqCvJD78O14Qy0Kd5qOnvSr/l1byOi7YtyByH1iEc
	wJGqoDAiCqW4HI0fkI9QiGPdmUQ6THiknsjLGpyuEOxjS6bV6IPf0xT2P1PbqpObRTuGTLK3B3J
	B9VbWcfy3xY0Rh4deNKGEKIUS0OyeuXUvhifZmDoC8/XkMgbyGlSf2KPsum3Fc585pLoErjzNVw
	QhSSmUJ632y6jh6bcmBPuuHANCSksLI9njX/WbIBVurIFydBJxaHLySqxHmrNBGq+Fp3D0s3C5M
	SHvF3GlqQf+ne4s8FFof6HfBldn4TNBSSTOc1pATR6j82vWcA6bYJv0uWj6Xfp9alxNgsaBbRui
	wiDD1LuUVk9FqByFCqPELh/+eW1EXjHgbSZV0pZSjLMWlSrj9UylvEpjY+9hMZ89TTYwsABAYRO
	WNa8QEv+S94zTAZ+SjXzbitncjDwCva3EOauuBQb4+U9NBbHdg0yEgQ3/Sww1kt/F5p6ddMFfzd
	HDt+YWwo1ax/jzaRUScsOgEsO7RwP8PKEf43ZGoiQRqL3Aspy28Az0JyPh9glbTA0PlHNKlSMWb
	bXp8+TAOq3qxVvvjkcgfbLbIl8yzn+DsF1TNpZ9UBDILI+6gC6nr5OlKrwXftUaATWL/d4z28An
	s1HWREBHPbROwDcqsUAQ1eWSOENI4pt5ALSolIZ4bi418w+byJUH/SQNHlqJjJTwrJHiPXOtLa4
	yxtCP//QschRn76
X-Received: by 2002:a17:90b:17c7:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b94c9d5d20mr946832a91.53.1797399037472;
        Tue, 15 Dec 2026 21:30:37 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:e8f6:289f:84b0:3a11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f8b5esm1445064a91.0.2026.12.15.21.30.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 21:30:37 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH v1] ASoC: wm8962: don't turn off SYSCLK that configure_bclk() didn't turn on
Date: Tue, 15 Dec 2026 21:30:28 -0800
Message-ID: <20261216053028.14001-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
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

wm8962_configure_bclk() needs SYSCLK running to read back DSPCLK_DIV.
When the bias level is below SND_SOC_BIAS_ON, it sets SYSCLK_ENA, reads
the divider, and then clears SYSCLK_ENA again.

However, it clears SYSCLK_ENA unconditionally even when SYSCLK was
already enabled before wm8962_configure_bclk() ran. DAPM can hold the
SYSCLK supply widget on below SND_SOC_BIAS_ON (for example,
wm8962_mic_detect() forces it on for microphone detection). Clearing
SYSCLK_ENA behind DAPM's back leaves DAPM believing SYSCLK is still
enabled so it never re-enables it; the codec then runs without a clock,
the DC servo times out, and the DAC stays silent.

Track whether wm8962_configure_bclk() enabled SYSCLK itself and only
clear SYSCLK_ENA in that case.

Tested on a Microsoft Surface 2 (Tegra114 + WM8962) with mic detection
enabled: before, every stream logged "DC servo timed out" and played
silence; after, SYSCLK stays on and playback works.

Fixes: 75704ecfbb41 ("ASoC: wm8962: Enable SYSCLK provisonally before fetching generated DSPCLK_DIV")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
 sound/soc/codecs/wm8962.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index a4868685218b4..746f915ba722b 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -2472,6 +2472,7 @@ static void wm8962_configure_bclk(struct snd_soc_component *component)
 	int clocking2 = 0;
 	int clocking4 = 0;
 	int aif2 = 0;
+	bool sysclk_forced = false;
 
 	if (!wm8962->sysclk_rate) {
 		dev_dbg(component->dev, "No SYSCLK configured\n");
@@ -2503,11 +2504,17 @@ static void wm8962_configure_bclk(struct snd_soc_component *component)
 
 	/* DSPCLK_DIV can be only generated correctly after enabling SYSCLK.
 	 * So we here provisionally enable it and then disable it afterward
-	 * if current bias_level hasn't reached SND_SOC_BIAS_ON.
+	 * if current bias_level hasn't reached SND_SOC_BIAS_ON. If SYSCLK
+	 * is already running (DAPM may hold it on below BIAS_ON, e.g. for
+	 * microphone detection), leave it alone.
 	 */
-	if (snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON)
+	if (snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON &&
+	    !(snd_soc_component_read(component, WM8962_CLOCKING2) &
+	      WM8962_SYSCLK_ENA)) {
 		snd_soc_component_update_bits(component, WM8962_CLOCKING2,
 				WM8962_SYSCLK_ENA_MASK, WM8962_SYSCLK_ENA);
+		sysclk_forced = true;
+	}
 
 	/* DSPCLK_DIV field in WM8962_CLOCKING1 register is used to generate
 	 * correct frequency of LRCLK and BCLK. Sometimes the read-only value
@@ -2519,7 +2526,7 @@ static void wm8962_configure_bclk(struct snd_soc_component *component)
 	usleep_range(500, 1000);
 	dspclk = snd_soc_component_read(component, WM8962_CLOCKING1);
 
-	if (snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON)
+	if (sysclk_forced)
 		snd_soc_component_update_bits(component, WM8962_CLOCKING2,
 				WM8962_SYSCLK_ENA_MASK, 0);
 
-- 
2.50.1 (Apple Git-155)

