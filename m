Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.108.3.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372475;
	b=T6cz+2A/4KEa6d4AfpSACE9m0jxVq9OWDXhYhhFnfITkDCE9DUgV/3XHAVlAzoWcZZzp
	 RZlm85TEyBCvyCdIRDToLGa420vEdQoriFm5xdWi27IkqZBpZqWJTYo+axySGikRABrmq
	 JSMY1VIjLF05BBBuyCQRDnm5NYBdhlwIWqDUghy4MbIjAmjPUL6AOFXTTpnoDEC1O3jEU
	 4LLI/yskJjjlw0jrex5sBt7nrtN74zlsv72LLBBbcPpGZTgCFHfD9AwrgEAKZU5n0S6Sq
	 5gltMImcNMDkNW29fVWFg7KVZGDjRjzHwkd++qnoGIKY4P1Ex41eaLQaXBCUJZ7otWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372475;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=4GOKghxPix3fvkF58gtAdEOg77x1sT+yQ/BqUODWhqY=;
	b=TENSlCbvgb18+TzHCzXxvTrqiE/5zx5hqs79p3iIZ0igB1Ty+Dl0EmtsUaQMY97wyjbv
	 LoO+O0U+zSmFVH9GnqHrJMC0HWUUrQdo9AvPO2dCPTPYrKHD5w6zBYLDL1pTRQIbInTaE
	 x5Dk/6uzCUEsvuTjfuEz9FwZxqUgSG9tA31rgVNnHgjFSwk6y+x3mNdsimsPL232XGHa2
	 o4hATOrVJOi/Dfk0j+3+4L8YZ6pP7haJ23ALQGh609vjSFc80BpcjbXDzFQYjUOAt+4Xd
	 3pQYgFYWbZxr+IysHB13X0SyKKQAy58ah2IixIaUA7mjUatz2nT4jGEAwJ8YhWCJwMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=202.108.3.144
Received: from r3-144.sinamail.sina.com.cn (r3-144.sinamail.sina.com.cn [202.108.3.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710F0606A330
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 08:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710F0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO zy-virtual-machine.localdomain)([58.38.107.94])
	by sina.net (10.54.253.36) with ESMTP
	id 6B1277EA000041BB; Fri, 4 Dec 2026 16:20:59 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: 2A4DD61BF0AB472FB8EC7C4143A244E8
X-SMAIL-UIID: 2A4DD61BF0AB472FB8EC7C4143A244E8-20261204-162059
From: Zhang Yi <zhangyi@everest-semi.com>
To: linux-sound@vger.kernel.org,
	broonie@kernel.org
Cc: tiwai@suse.com,
	Zhang Yi <zhangyi@everest-semi.com>
Subject: [PATCH] ASoC: codecs: ES8389: Modify the startup configuration
Date: Fri,  4 Dec 2026 16:20:56 +0800
Message-Id: <20261204082056.4430-1-zhangyi@everest-semi.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

There is an occasional issue where the audio is silent during playback;
modify the startup configuration to resolve this issue.

Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
---
 sound/soc/codecs/es8389.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 1a8e56506fe3..040ee141318a 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -840,10 +840,6 @@ static int es8389_set_bias_level(struct snd_soc_component *component,
 
 		regmap_update_bits(es8389->regmap, ES8389_HPSW, 0x20, 0x20);
 		regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0xD9);
-		regmap_write(es8389->regmap, ES8389_ADC_EN, 0x8F);
-		regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xE4);
-		regmap_write(es8389->regmap, ES8389_RESET, 0x01);
-		regmap_write(es8389->regmap, ES8389_CLK_OFF1, 0xC3);
 		break;
 	case SND_SOC_BIAS_PREPARE:
 		break;
@@ -876,13 +872,12 @@ static int es8389_mute(struct snd_soc_dai *dai, int mute, int direction)
 	} else {
 		regmap_read(es8389->regmap, ES8389_CSM_STATE1, &regv);
 		if (regv != ES8389_STATE_ON) {
-			regmap_update_bits(es8389->regmap, ES8389_HPSW, 0x20, 0x20);
-			regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0xD9);
-			regmap_write(es8389->regmap, ES8389_ADC_EN, 0x8F);
-			regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xE4);
-			regmap_write(es8389->regmap, ES8389_RESET, 0x01);
-			regmap_write(es8389->regmap, ES8389_CLK_OFF1, 0xC3);
+			regmap_write(es8389->regmap, ES8389_DAC_RESET, 0X02);
 		}
+		regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xE4);
+		regmap_write(es8389->regmap, ES8389_RESET, 0x01);
+		regmap_write(es8389->regmap, ES8389_CLK_OFF1, 0xC3);
+		regmap_write(es8389->regmap, ES8389_ADC_EN, 0x8F);
 
 		if (direction == SNDRV_PCM_STREAM_PLAYBACK) {
 			if (!es8389->version) {
-- 
2.17.1

