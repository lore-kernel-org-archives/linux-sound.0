Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.108.3.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800249;
	b=NbsGL/2gCuR4t/X8gKgHZiRTvnHBVJCcIB/UzjQcAKrObikc0ypgOMZOgrvloD2fJ9WO
	 e/LPSVg33ONrLnJxUDRjdgzNSaLqR4huyodU0EMYy4EhaXA/I/HoZV3bwYiJIVOhnGuts
	 EULFOxIoj1EzspGm8zEzz1by3wFKpIV+rmrh2xiGIeD8br15Dt+3j9ckjvACRPtf2iWJy
	 SQ6AKucXFhD9914nDeSIo1QexAuD+WnyGoVQz2VTiB4CDtJ9E6nkUdXei58hTWv7gK5g8
	 zenE/mjcXbD2zO6muVWd9Zno3LgZsYNGGM7fJGe9dJBYqrLPNPvW50RoLWbPQk85cGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800249;
	h=DMARC-Filter:Received:X-Sender:X-Auth-ID:X-SMAIL-MID:X-SMAIL-UIID:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=DtxVhMTYv9BhckqmKd/j0d4tAcsYEj/rsg7XGkAXKBE=;
	b=Sn2QKWsMcFIG1fYp6C3xYho2WIeY9Yc+tsfdhrtNjUekn2FNF/uO6fjiSORJnoK8RQoZ
	 KmzEhmkYsOb9YkzrYxkG0kXSHuyUN0K8rWbD5xl6gySk+en2Y8rhXZ7E+7V4jQXC+tNLf
	 sDuy+UviEFDyCNtczIZ7d9/EIupWd3W5AWPuyut58v7gD/7bpZHjDcsEH/duDzHVQurvm
	 dP23akq85iuYXAj+bZcWOuiuCYO3YsqC+dO6E6v9zd/3zIYUJWdezcqHApzB3jTGwXRzT
	 uv/aW8eUsFx2CgVWz8b6lqt0JxXJC/ZCVB2ej98f7KTm5BTqAMCkG1POyFuQYB7hCmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=everest-semi.com;
	spf=pass smtp.mailfrom=everest-semi.com;
	arc=none smtp.remote-ip=202.108.3.212
Received: from r3-212.sinamail.sina.com.cn (r3-212.sinamail.sina.com.cn [202.108.3.212])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464DC606A336
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 07:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464DC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=everest-semi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everest-semi.com
Received: from unknown (HELO zy-virtual-machine.localdomain)([58.38.107.94])
	by sina.net (10.54.253.38) with ESMTP
	id 6B18FEEF000056F3; Wed, 9 Dec 2026 15:10:40 +0800 (CST)
X-Sender: zhangyi@everest-semi.com
X-Auth-ID: zhangyi@everest-semi.com
Authentication-Results: sina.net;
	 spf=none smtp.mailfrom=zhangyi@everest-semi.com;
	 dkim=none header.i=none;
	 dmarc=none action=none header.from=zhangyi@everest-semi.com
X-SMAIL-MID: 3C6A9EC2981A4ADA808F0CA149F7934E
X-SMAIL-UIID: 3C6A9EC2981A4ADA808F0CA149F7934E-20261209-151040
From: Zhang Yi <zhangyi@everest-semi.com>
To: linux-sound@vger.kernel.org,
	broonie@kernel.org
Cc: tiwai@suse.com,
	Zhang Yi <zhangyi@everest-semi.com>
Subject: [PATCH v2] ASoC: codecs: ES8389: Fix CSM_JUMP write condition
Date: Wed,  9 Dec 2026 15:10:36 +0800
Message-Id: <20261209071036.11897-1-zhangyi@everest-semi.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

ES8389_CSM_JUMP should only be written when the state field of
ES8389_CSM_STATE1 is not ES8389_STATE_ON. Commit e41691f44469
("ASoC: codecs: ES8389: Modify the startup configuration") moved this
write outside the condition, so it is executed unconditionally.

ES8389_CSM_STATE1 contains more than one field and the driver also
writes it when setting the clock dividers, so mask the state field
before comparing it with ES8389_STATE_ON.

Move the ES8389_CSM_JUMP write back into the condition and mask the
register value before the check.

Fixes: e41691f44469 ("ASoC: codecs: ES8389: Modify the startup configuration")
Signed-off-by: Zhang Yi <zhangyi@everest-semi.com>
---
v2:
- Mask the state field of ES8389_CSM_STATE1 before comparing, as the
  register contains multiple fields and is also written when setting
  the clock dividers.

 sound/soc/codecs/es8389.c | 4 ++--
 sound/soc/codecs/es8389.h | 3 +++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 040ee141318a..40de047d1872 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -871,10 +871,10 @@ static int es8389_mute(struct snd_soc_dai *dai, int mute, int direction)
 		}
 	} else {
 		regmap_read(es8389->regmap, ES8389_CSM_STATE1, &regv);
-		if (regv != ES8389_STATE_ON) {
+		if ((regv & ES8389_CSM_STATE1_STATE_MASK) != ES8389_STATE_ON) {
 			regmap_write(es8389->regmap, ES8389_DAC_RESET, 0X02);
+			regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xE4);
 		}
-		regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xE4);
 		regmap_write(es8389->regmap, ES8389_RESET, 0x01);
 		regmap_write(es8389->regmap, ES8389_CLK_OFF1, 0xC3);
 		regmap_write(es8389->regmap, ES8389_ADC_EN, 0x8F);
diff --git a/sound/soc/codecs/es8389.h b/sound/soc/codecs/es8389.h
index de39e9bf96e9..3f00b0ee3688 100644
--- a/sound/soc/codecs/es8389.h
+++ b/sound/soc/codecs/es8389.h
@@ -142,6 +142,9 @@
 #define ES8389_STATE_ON               (13 << 0)
 #define ES8389_STATE_STANDBY          (7 << 0)
 
+/* CSM_STATE1 register state mask */
+#define ES8389_CSM_STATE1_STATE_MASK	GENMASK(3, 0)
+
 enum ES8389_supplies {
 	ES8389_SUPPLY_VD = 0,
 	ES8389_SUPPLY_VA,
-- 
2.17.1

