Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760376;
	b=qFZnh1V92+pcdfN5904UdLNfHH1issya68yq/wFP8itskMAotYGexusvmit5vYGSxfAY
	 Ok9vr3tWWadN1maC5jK6tfMVTCYCSooMEIanh3EcUGN42ZQOe8g3ly7M9X1Wxx6747lnh
	 TapTtjvUTTYL/dD0FoSXUqJOywaxl3Tp/rdwAzxzrrEKDy6HWscTTWfxlJb0PRb0439pn
	 g1BfOMSJpiXvSDwn7ORNowPrx53De6WQOlei2a28AprJIoqfTCSaGeCcWSaTLyZulRJoo
	 cgzeeIZA2rlzstX9MReksM1wvaiYsYcaXsXvh/IKKJJcEqAHUlC+uV759Tddh/Ho/kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760376;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9JSIxE5bd4cdnfPMWMoS1nGvaceHABaoXRll3I1X328=;
	b=tWQJ9HiXHA9wSXLzy8qmoWphP1GNh+p9NbnJ4j9BOnW6fINjsGKJBeRiIoo0fNgXUTUq
	 jAwRU1+gUJ8THoIbEp8Aan3a3EsuiEyLcZD78XngqlQFTKCacyf4+PhJRUrvCacXgch+u
	 aXnjI8VHl1aA2pYTZv3ksy/V231nctovqNZltWlabkJWSJkmq7MLSIK2wNu7oU30ShDbn
	 7e0q9wm3Jubkkw0kKUJv5UjZkr5XYGagJ9lg3vtGoVEWt6P0oEib4VPALw+b9qxhPFr2C
	 NvzpvNfuk1SRaxE/ZdCnv98vTokNybBg+7ze1PjHGSfCbfW6P1UVzbbsPw1TYi/Jspw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebht1P0B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B6C606A6A2;
	Thu, 31 Dec 2026 23:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebht1P0B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798760376;
	b=VJedFntc0yCazp9Zz+Xns1Qbznv5ox+WKirVX/93EJAuy1H2S3/iCNkzDdkBhIInc/lB
	 UHSXnZ85t2+g/6+YeE1rFrjWe/LfxbnDTJh/P+O/vYdgXIrLfmB/MCARmUSyguSLoMBrg
	 zKDRwQ+oVo4vkherx+SiNc9kpYW/umNGx/ypCA1CSK/etomOcxMbBPVyKGDeDi5k00cQt
	 7tzJLXNjH9EUKPzIpBkn9uymRwKZI55+LqQdt2Mfy64iXCkKIzI8oyjkesGMydpbzj+fL
	 1LI7WUa85WADz2V4YEVT5QXJghB9tJHYr+8oPfat70ZLvJ8ZpjOzYdpeHHqLayyCW8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798760376;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9JSIxE5bd4cdnfPMWMoS1nGvaceHABaoXRll3I1X328=;
	b=g0P+biwOg3rO0iJSwMcMi+emzJHhQ45Aifz2XtoE0cEbZe3hiJo//V2TxwfgzgTIjV4m
	 metA+IElm2rhbkewS9MEfUNNUhRw4c5oxMVbVQvuwqOPFNrLF/2rXzAfwl/prUCR8WOZq
	 YcLvn+1g/I8TbdeGFuo1BpDNcgJUXc8Guv2DW/UOj3oauR9VLkP+nXl3dz1kcAwPG62a8
	 QKeG5RorqGJFcyMTusKa4pxGAbpaGKfbP7CVqmWoaGtgEc2i06kZ8HT4H2BUVtKE3ae/S
	 HcN0BRjcn3gFZ524dlWuGS0+PCk8J72VBaG9JrUQusyNH7qxgjZf5yx2aC3i7pUIuDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33FA61F000D3;
	Thu, 31 Dec 2026 23:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798760376;
	bh=9JSIxE5bd4cdnfPMWMoS1nGvaceHABaoXRll3I1X328=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ebht1P0B0HzdoCtqWZgWx390/NLjj0RHbCjezpXCvsD8szuaQfyfCxBjvHPv8HKOL
	 Yen5ami9/eSV8MnR3xZrAc9BDZx58YnWckAJGqcNNMWxsUWXQsFGIJBCkmdNk2wPTq
	 6A79zob4friYhVTqLPsEo7Y25AkoG/ZPPwtXB8Yzv7cog8wOjIAS6X1B0WazcEJv77
	 gB5inSZ+qHrEME0iLaG/xEwKsG+p8PdlFhTw7Z5OHdI7aX7TlDnJk/ysSRVn7bU9wi
	 loiYKbyYpwAYk91h4ZSs+D9es6O19U2nI2kwq6Tc/zfvAoBPYCvygZFv3fC/U5jlXD
	 BmhiD3BdGUKbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6AB454F33;
	Thu, 31 Dec 2026 23:39:34 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 17:39:31 -0600
Subject: [PATCH v2 5/6] ASoC: codecs: aw88166: remove async start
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
Message-Id: <20261231-aw88166-cleanup-v2-5-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
In-Reply-To: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Weidong Wang <wangweidong.a@awinic.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Val Packett <val@packett.cool>, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798760372; l=4109;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=RmwSAAQ5zohyV2bv3GYbmgtkqvy+vkaXLkhBDxqK1ec=;
 b=xRo9XmOqzYmkeJ8QDry1tTdxQViirOzOzHLggzitZ1JFZRythz23odjxO5hj246p/qQzoD4U0
 A6cUX+EXEzFDbDXo0QpNnk3EMaHuCrvDfS/Ubs3wIlABYDxctBKD7EP
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

Codec drivers are not supposed to do anything like this. The result was
that the first second or so of playback was essentially inaudible, and
very short alert sounds could be missed entirely. Let's not do this.

This was tested on an AYN Thor. With the async start, playing a video
would result in the audio not starting until a couple seconds into
playback. With this change, the audio and video start simultaneously.

Based-on: https://lore.kernel.org/linux-sound/20260529200550.529719-6-val@packett.cool/
Based-on-patch-by: Val Packett <val@packett.cool>
Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 sound/soc/codecs/aw88166.c | 35 ++++-------------------------------
 sound/soc/codecs/aw88166.h |  5 -----
 2 files changed, 4 insertions(+), 36 deletions(-)

diff --git a/sound/soc/codecs/aw88166.c b/sound/soc/codecs/aw88166.c
index 60916040fa3ca..520ad4194b43e 100644
--- a/sound/soc/codecs/aw88166.c
+++ b/sound/soc/codecs/aw88166.c
@@ -25,7 +25,6 @@ struct aw88166 {
 	struct aw_device *aw_pa;
 	struct mutex lock;
 	struct gpio_desc *reset_gpio;
-	struct delayed_work start_work;
 	struct regmap *regmap;
 	struct aw_container *aw_cfg;
 
@@ -1153,16 +1152,7 @@ static void aw88166_start_pa(struct aw88166 *aw88166)
 		dev_err(aw88166->aw_pa->dev, "start failure (%d)\n", ret);
 }
 
-static void aw88166_startup_work(struct work_struct *work)
-{
-	struct aw88166 *aw88166 =
-		container_of(work, struct aw88166, start_work.work);
-
-	guard(mutex)(&aw88166->lock);
-	aw88166_start_pa(aw88166);
-}
-
-static void aw88166_start(struct aw88166 *aw88166, bool sync_start)
+static void aw88166_start(struct aw88166 *aw88166)
 {
 	int ret;
 
@@ -1178,12 +1168,7 @@ static void aw88166_start(struct aw88166 *aw88166, bool sync_start)
 		return;
 	}
 
-	if (sync_start == AW88166_SYNC_START)
-		aw88166_start_pa(aw88166);
-	else
-		queue_delayed_work(system_dfl_wq,
-			&aw88166->start_work,
-			AW88166_START_WORK_DELAY_MS);
+	aw88166_start_pa(aw88166);
 }
 
 static int aw_dev_check_sysint(struct aw_device *aw_dev)
@@ -1555,7 +1540,7 @@ static int aw88166_profile_set(struct snd_kcontrol *kcontrol,
 
 	if (aw88166->aw_pa->status) {
 		aw88166_stop(aw88166->aw_pa);
-		aw88166_start(aw88166, AW88166_SYNC_START);
+		aw88166_start(aw88166);
 	}
 
 	return 1;
@@ -1729,7 +1714,7 @@ static int aw88166_playback_event(struct snd_soc_dapm_widget *w,
 	guard(mutex)(&aw88166->lock);
 	switch (event) {
 	case SND_SOC_DAPM_PRE_PMU:
-		aw88166_start(aw88166, AW88166_ASYNC_START);
+		aw88166_start(aw88166);
 		break;
 	case SND_SOC_DAPM_POST_PMD:
 		aw88166_stop(aw88166->aw_pa);
@@ -1763,8 +1748,6 @@ static int aw88166_codec_probe(struct snd_soc_component *component)
 	struct aw88166 *aw88166 = snd_soc_component_get_drvdata(component);
 	int ret;
 
-	INIT_DELAYED_WORK(&aw88166->start_work, aw88166_startup_work);
-
 	ret = aw88166_request_firmware_file(aw88166);
 	if (ret) {
 		dev_err(aw88166->aw_pa->dev, "%s failed\n", __func__);
@@ -1775,18 +1758,8 @@ static int aw88166_codec_probe(struct snd_soc_component *component)
 	return ret;
 }
 
-static void aw88166_codec_remove(struct snd_soc_component *aw_codec)
-{
-	struct aw88166 *aw88166 = snd_soc_component_get_drvdata(aw_codec);
-
-	cancel_delayed_work_sync(&aw88166->start_work);
-	kfree(aw88166->aw_cfg);
-	aw88166->aw_cfg = NULL;
-}
-
 static const struct snd_soc_component_driver soc_codec_dev_aw88166 = {
 	.probe = aw88166_codec_probe,
-	.remove = aw88166_codec_remove,
 	.dapm_widgets = aw88166_dapm_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(aw88166_dapm_widgets),
 	.dapm_routes = aw88166_audio_map,
diff --git a/sound/soc/codecs/aw88166.h b/sound/soc/codecs/aw88166.h
index 1a61e56f607c9..b8dbfe0f307c4 100644
--- a/sound/soc/codecs/aw88166.h
+++ b/sound/soc/codecs/aw88166.h
@@ -670,11 +670,6 @@ enum AW88166_DEV_DSP_CFG {
 	AW88166_DEV_DSP_BYPASS = 1,
 };
 
-enum {
-	AW88166_SYNC_START = 0,
-	AW88166_ASYNC_START,
-};
-
 enum {
 	AW88166_RECORD_SEC_DATA = 0,
 	AW88166_RECOVERY_SEC_DATA = 1,

-- 
2.56.1


