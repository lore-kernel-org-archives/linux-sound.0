Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.6.210.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729450;
	b=uMntRjUkFidfJJsZg00YeizD9wIBQZpm2lkkfJJ8jMEs7IpMMo5KWvxex/wuVoA1z4BA
	 rBPNLHHGHi0Q0v2ak1CUr9C5nX/e2YlpJI+bTL9svZUjEseWHQYB486O9oMv+yvBMrXRZ
	 /rHuYMDMNKDKg/qNVNvOhREKuEqXDG3HVreRqKH9O98j4hU63bCYc+3olCLyemt7fgbCV
	 v41HHVo1sBvDjAoUqaS4bOtplAjWpBchks7+JMFTCTTcNFFLlhlYeviOtxum8uQpSNxtZ
	 lNRw8Xs/x7EPheUkTJ86gm3Iu4pn2CClHlggtcXl4WozWTa0+N0K2R/3w7FHQAUYvpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729450;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=DnoL2Vx5Kk6bEUi4NsqeScHI/MIj9JxLBZEHOKklqso=;
	b=zoUfcv0QPLgyhJsT0YFibiAGAhsrfsg81ki9m4gq/QjPurb4I66Lw6xoI1ahXuWyOuIt
	 /tneXp5rZvegZgJm6Ng56CnQ1l4oQ0w0bbHKXk/xTYk4IO+5/RI9ZlD+E4DvoeIHI9FHO
	 1Q3PGZgS/OBf+KCm2JLiY2iSEVbf2UbkFF9Iz1OnAQUYcFNxbmLhjQ2/o26X/67LFuZ3h
	 tnpIgQoz620bsq52i5fn7dpx8o9TV09WUEUi0IXIj2Lw0maJwhtaJeFm0TzwxUeFp/8CE
	 DMKrJhtF19oARLv0wMUm6yG/BlY6qMqxivnNbr+hKzBeEVUvJkJfG8HACxBnzBI1FzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=183.6.210.30
Received: from smtp-hn-210.30.sina.net (smtp-hn-210.30.sina.net [183.6.210.30])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1109D606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1109D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO zy-virtual-machine.localdomain)([58.38.107.94])
	by sina.net (10.34.252.24) with ESMTP
	id 6B17EA55000007B4; Tue, 8 Dec 2026 19:30:32 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: 3DCA05DFDB794109B6A3E04B45121F9F
X-SMAIL-UIID: 3DCA05DFDB794109B6A3E04B45121F9F-20261208-193033
From: Zhang Yi <zhangyi@everest-semi.com>
To: linux-sound@vger.kernel.org,
	broonie@kernel.org
Cc: tiwai@suse.com,
	Zhang Yi <zhangyi@everest-semi.com>
Subject: [PATCH] ASoC: codecs: ES8389: Fix CSM_JUMP write condition
Date: Tue,  8 Dec 2026 19:30:05 +0800
Message-Id: <20261208113005.8038-1-zhangyi@everest-semi.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

ES8389_CSM_JUMP should only be written when ES8389_CSM_STATE1 is not
ES8389_STATE_ON. Commit e41691f44469 ("ASoC: codecs: ES8389: Modify the
startup configuration") moved this write outside the condition, so it is
executed unconditionally.

Move the ES8389_CSM_JUMP write back into the condition.

Fixes: e41691f44469 ("ASoC: codecs: ES8389: Modify the startup configuration")
Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
---
 sound/soc/codecs/es8389.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 040ee141318a..c5362f4a60c1 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -873,8 +873,8 @@ static int es8389_mute(struct snd_soc_dai *dai, int mute, int direction)
 		regmap_read(es8389->regmap, ES8389_CSM_STATE1, &regv);
 		if (regv != ES8389_STATE_ON) {
 			regmap_write(es8389->regmap, ES8389_DAC_RESET, 0X02);
+			regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xE4);
 		}
-		regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xE4);
 		regmap_write(es8389->regmap, ES8389_RESET, 0x01);
 		regmap_write(es8389->regmap, ES8389_CLK_OFF1, 0xC3);
 		regmap_write(es8389->regmap, ES8389_ADC_EN, 0x8F);
-- 
2.17.1

