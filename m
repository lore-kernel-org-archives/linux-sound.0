Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500820;
	b=dP4o2+rl14N75sW1Q7zNike5AfnSqvIEo8L6yptyofPbY8baxbTJk1TMZOjXiS/k47L0
	 zXJlN7wUNw2+VXIMi2eXQmiwpJJ+Un9CZBYO2u6hRR67KY5cN9wjaPWQGnlqbRXr0iTSl
	 sFGdtVv7eXVqmHyNFtuenJaK2Gl3hE5lWHElXEUCkB0TM/zYvZCWU47tBf9oZl00+KZh8
	 Rxs2rHXdVa1j1Q+niRIEPUkX5tNjtKxuu/mYYne4kXPqEf8DMOAoPZZOUPhmFWD6Fy5TP
	 L4DTSj3mBxKgwqWqRghGtIoEoFRiHRLdl6k2kmrpL/waOvEQHP2QyUhhWjA8HqaqlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=;
	b=Rrq5ZrvFcYMasSwQJWpOc818opvLOpjwSGWvY/1jPL9cm1v0SMJbQXYqR0awafCETNUJ
	 pElAnbZkW/+gCFFvWIftna5u1XYBQ6F/ShiW2CcRvKhnhHj9ntq6yUFf0Kog7/hLlSU/D
	 0XpeAw1QwRwViFIny1t43B893S1ZbyvmCf9UDOYW/UCZZXBYrk3/DuIgoUw1CYPiMcxqC
	 wSw2/kwrCsxyvtZVBI6FLAMd47nwDuuUHlu6qN0t6EJfPXnd4cU4nM9si7BgrgQm+az6i
	 owz7m/zzipv6yaapoNC9ujR0O+FF0QlWqUD47POLO57etoi6BNz5n+lW17fjL4ww2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="pR2c5/PB";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315FC606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pR2c5/PB
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4886265e9.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797500817; x=1798105617; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=;
        b=pR2c5/PBGXSsLjmdLdtfsspF91n8Pp2pIp+JFOHA8l6DSiw+lJSsSmaO42sGtA36AL
         weRaRlvsFfUugzlupq+cgIMnwr+dOJuCr9F9vDMHvfBiEbElPaCKQKEpWiWlGCIEEFVo
         kP6ABW3mTJE5PlG1VG5LUX7Sp+jFnGqfNC+Wq9xeVp7HNOcOdYhs+Td11v+XVS+Qoq/m
         F0ie32ZJ4tFw2ZyLH36RmP2kKFFjFjIJxj65cZpD9x4ru2WrIq27rYs2pS/N7qHRdeJ2
         QYAHuNgD4zahUTFTVRDER+CVYc5OHox9U/MHqFgXy3Mh/A2e1/9pIemRbmF99Y+DPE8u
         88sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500817; x=1798105617;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9CLopqc41s52gluqAbhQk2Gqm6YUBbWz6Jl2MPj9Ca4=;
        b=VMjmvqoZxYmAGNEupzKB7DoWTj9VzatMhVvg4aZfVu4HxKwLQ+Y1EIq+Xhpyfv27vr
         3RdJ9wYqFOdH5+i0yWed5RkMS9q/yGdJTRBjA2ZyfsTLGAGSQbQKngRNRrZiIOpKrlYd
         OTRmXMf0YnOyjAq/FTUEFzd9kAN2wI2eGz2/8Nrg9UxUd8n8WQNWA/uXg3qU01DmRq3C
         DhI8YQw/5yeNib0FknHs4NtNQgHGmWYvQEsmCDx2U7287YDvKOCGTYFZjRAR/hR6i8qM
         U68S8w9Ya2aW+i59sOyriXOcmQTTRSWM5ZQUGSlzlNYuH9+oNhUd0ZXlIXAvb8j7JLNj
         RRww==
X-Gm-Message-State: AB4q+uG/gJRk+Ui1zlMKfl8ovnYtahsJzZNcHWB9tz+EADQlSOoshqkk
	yna7OUJ+8wQLLn1AptafWXS0b585O7TgfAyK00ekXTOZZY/KTctOGYu2kB8qdpNj1hc=
X-Gm-Gg: AZFdTZdELZhcnzLNH9y3KHVet1aSYaggbGlshPixvybUluv3pJkxna/hYQBth7NQerD
	JHOkJwpM4N0XUeB/hkDv1awSvqiTj/id/gH3luoELuD1jXiGM2qiVE+docaufXEd6QcQb1wZokT
	Ex5eeiCRWR8bZnrwb/Bql625q375+iJGW3DcmWC1NuutVIF4ZUPGZ3Fx/S+OVT/p/YO9i9PPNWV
	BmL6rRvfOzKTy9T12x6yk5gcFuTV8N4NJuKkc/nBg/XxS+JJqG2MKGoFpE3e8kSBqxbJw3gvH9w
	VDmRKJd+P8BSDS3kOTbR1wLIflGODSTvb0EnqwNbV0uLVZ/dZRh/jjI7RQRkFTwDP20XCkmm1IU
	EdkdvnHRHsNiKto26AV7zkhMySlUiZVDce8CmaH3A+tVZHjwseZQK914np6Fufmm9Md4VDVgjp6
	dyMuP9bbTq9pT1BaIiUiPHJupowjD7tS4LX0DvU5A/oUmgd34qs4txqf3F5ssP7Yeo67mxCH8vE
	6pJrAi0fMGiXG7ayaH7qUZeQZYyN6MkghmB3TFWQV1L6TEDDVhHwgz22K6FLsts0HH2HqYsH6HY
	jVLrZRp85Y2I+6hacv90Lmu6eJ2FMGYRb4+lGjoS2NTS1eo=
X-Received: by 2002:a05:600c:4b89:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bd9901943amr37252755e9.14.1797500817498;
        Thu, 17 Dec 2026 01:46:57 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm10971251f8f.20.2026.12.17.01.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:46:57 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 10:46:48 +0100
Subject: [PATCH] ASoC: meson: audin-fifo: use regmap on trigger to prevent
 sleeping
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAIevI2sC/yXMwQqDMAyA4VeRnA3YwubwVcRD1kSXwao0VgbFd
 1+3Hb/D/xcwSSoGQ1MgyaGma6xwbQPhQXERVK4G3/mr865HyqwRswkmWV60ITu+EQfq50sHNdu
 SzPr+Lcfpb8v3p4T9+4Hz/AAZanfDdAAAAA==
X-Change-ID: 20261217-audin-use-regmap-d1d8adca7f50
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3213; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=weG3uvRfqSLBqP2vwfCN+gVsMJdKaS4pm2ZJ+VsJVDU=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK67v5Hgddu8PO+1i1d//BK7EPjnjVbmy77af88n6Cc
 EBV2slHHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZiI4RtGhtbZ7hvPPbhRxhSz
 iWtj+I9fF75p9p4LZ3Ex0XvIluSzw42RYZ7Iy998T17f9W9MldML7BB/XF7lkptvaGN0bN7MnJA
 EXgA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

dai_links in the gx-card are atomic which means that the DAI trigger
callback is called with the spinlock held. This means that usage of
potentially sleeping functions (e.g. mutexes) is not allowed here.

Unfortunately 'snd_soc_component_update_bits' takes the component's
io_mutex on entry. Replace it with 'regmap_update_bits'.

This is conceptually identical to the patch that has recently been
merged for AIU FIFOs [1].

[1]: https://lore.kernel.org/all/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
This is a quick fixup after [1] has been merged. It is basically identical
to another fix that has recently been merged for AIU FIFOs [2].

Based on broonie/for-7.5, where [1] has been applied.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/
[2] https://lore.kernel.org/all/20261113-aiu-fifo-fix-sleep-on-spinlock-v2-1-f72015c933bf@baylibre.com/
---
 sound/soc/meson/audin-fifo.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/sound/soc/meson/audin-fifo.c b/sound/soc/meson/audin-fifo.c
index 5b254c90c710..0b02fe068c46 100644
--- a/sound/soc/meson/audin-fifo.c
+++ b/sound/soc/meson/audin-fifo.c
@@ -96,14 +96,23 @@ static int audin_fifo_dai_trigger(struct snd_pcm_substream *substream, int cmd,
 {
 	struct audin_fifo_dai_data *data = snd_soc_dai_dma_data_get_capture(dai);
 	struct snd_soc_component *component = dai->component;
+	int ret;
 
 	switch (cmd) {
 	case SNDRV_PCM_TRIGGER_START:
 	case SNDRV_PCM_TRIGGER_RESUME:
 	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
-		snd_soc_component_update_bits(component, dai->driver->base + AUDIN_FIFO_CTRL,
-					      AUDIN_FIFO_CTRL_EN,
-					      AUDIN_FIFO_CTRL_EN);
+		/*
+		 * Trigger runs in atomic context: use regmap directly since
+		 * snd_soc_component_update_bits() takes the component io_mutex.
+		 */
+		ret = regmap_update_bits(component->regmap,
+					 dai->driver->base + AUDIN_FIFO_CTRL,
+					 AUDIN_FIFO_CTRL_EN, AUDIN_FIFO_CTRL_EN);
+		if (ret < 0)
+			return snd_soc_ret(component->dev, ret,
+					   "Failed to enable FIFO on trigger\n");
+
 		WRITE_ONCE(data->running, true);
 		hrtimer_start(&data->polling_timer,
 			      audin_fifo_bytes_to_ns(data, data->period_bytes),
@@ -119,8 +128,12 @@ static int audin_fifo_dai_trigger(struct snd_pcm_substream *substream, int cmd,
 		 * properly stopped in sync_stop() and shutdown() callbacks.
 		 */
 		hrtimer_try_to_cancel(&data->polling_timer);
-		snd_soc_component_update_bits(component, dai->driver->base + AUDIN_FIFO_CTRL,
-					      AUDIN_FIFO_CTRL_EN, 0);
+		ret = regmap_update_bits(component->regmap,
+					 dai->driver->base + AUDIN_FIFO_CTRL,
+					 AUDIN_FIFO_CTRL_EN, 0);
+		if (ret < 0)
+			return snd_soc_ret(component->dev, ret,
+					   "Failed to disable FIFO on trigger\n");
 		break;
 	default:
 		return -EINVAL;

---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-use-regmap-d1d8adca7f50

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>

