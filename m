Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179687;
	b=J7hZx4VdkcwnAaEaJVI/GvFUA+p2UXX5srEDXhQyIK2LE8MopdmmRR1jP/XGdLolWYZF
	 j8t8TfjIGDkHVh8kFvB6pgnr3LffLF5/bnhenT/YLukBzY0Bka1LTFz2fYwxuO8rwg5kc
	 zpkWOVhTMiLcoCa6N10ssrHTS4sDKhtXEnyH8Coj9pZG7+TRLaKMXEbHNrywvvTdiAC4t
	 N29gcGvTnP7BzX+NmaQMriULVZWoumE6pkme96UWYjXl+kmXjwA8j2HVQS+045r4b1kqW
	 xA2xyOHyfrZ4Nj/Bb0L/mauMSPh4+juFcCy0FH6WOj/Ujbzul8mayxxkBNm+V3rxPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179687;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=kJPDHxyNT5GthAAyvQlf4/1yzgy4FKp3dWEOBqIvCes=;
	b=pt96lsZMFdIP0t5CtayKlHYnoSAgVdcBMxOGNsPfAzdqltRC6Gkzwyt3M96R4cOLHpYJ
	 Kgx5d+aeSjJAniHAS7SR7vt/yRrsLWZ9a4CPWHmG7C5t30+tsXqvv7p/v7RCGpJwQbgGX
	 gTtW1T6ZL8BCMZTf1wpmlO4XBjqzTqQr4uFMvMRJX8gpwcOorUdW7YE5Qj+qeYX3U2Q+J
	 7PL3y9iKh2P856WsgJ0P7sDFeVGOSD021S+c2i8ywY69ilp+VPvEWO6DgB1PtRJo659ob
	 bw4HXW45/IdqgJS2//lXrIpp2qNeEaaJB3+MDW38zlSdcos6KT7DMeyc8ETXm0HiWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=MGG4DQq7;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D272606A339;
	Wed,  2 Dec 2026 02:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D272606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=MGG4DQq7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796179612;
	bh=kJPDHxyNT5GthAAyvQlf4/1yzgy4FKp3dWEOBqIvCes=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=MGG4DQq7n9ckhGuKDJjpNPJ7xvti7L4M7hboBykr1Q/R3VksSB+CBntMioVq4g0UU
	 2TANEpmWAFfEtXIjKlyBOCkNyT6I3nUgDs/0Ntc3T5AhgA9jJr9Joc6+RmhQ/wk6BO
	 PK757s0Ii0OpDOEfk+WpGP9fDy7EpC5ck/9xVMMs=
X-QQ-mid: zesmtpgz6t1796179595t958d8fd2
X-QQ-Originating-IP: c0GXp+HVaj9/x2OONFKyeukqIAeJaXNW9aNS9KRh+xU=
Received: from PEC004119 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 10:46:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 3746742859750206221
EX-QQ-RecipientCnt: 11
From: Haowen Tu <tuhaowen@uniontech.com>
To: broonie@kernel.org
Cc: shenghao-ding@ti.com,
	kevin-lu@ti.com,
	baojun.xu@ti.com,
	sen@ti.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haowen Tu <tuhaowen@uniontech.com>
Subject: [PATCH] ASoC: pcm3168a: Require an exact SCKI ratio in provider mode
Date: Wed,  2 Dec 2026 10:46:31 +0800
Message-ID: <487FD383F47F371D+20261202024631.2659493-1-tuhaowen@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MpvVxjO9l39xGKnfxRTMOwtYvfnxweykotVXgCnCAF1owte6C+MpjUe9
	+K69ARDTSDnMwMkqZFVfMD3uUCAzNNxcJyg3ZYcMTpO9Zh6MqKckQYcBseQJOhaxgvyFPI5
	k2Z7Pg2EmGK8NsKEYM0QSSQ0nUdwx9xMvWcl0aWhIQAsTI/uUQDG+Xml9WYHlbwrfokrcdC
	cGpASzwtRqSKAGyeCV77SqnfebYj5P86gD0qvFXHkRNMu9TEeuBAeDJwldz6gszyHULnV5c
	Sg3/AvxqIjfhZwaXF55RBYWweWXn+V/3EhgbglZzda9mQsZyAp70fImBaM0AfarH9Xm/TzW
	DAE8dGjilgVP3xq0AyNq/1ZVo/ugI3aWGcks5Y44kQ3MQmIhjTQ45UW4lkE6xvPoJ0K85DU
	c3har3uHe7yg3BaDgRSmgFnnvg8Nq9oOPslQAbnLjnlSPDOdGIDZ+NpPhsuq0VvgCWU46Ei
	BOslzTEO4nhvEK0rafBBkylubz68++Sd4U2M5eksbmiqgZpPO+uitnf4MYX8zVEaI8PrIWg
	wWIMjOcFIzI07cNxdBrNbztfZXJeb/Di/SRSJtvCxDm9IaM1AKci/fgqOTcdjRbmTkNkExV
	SRaV16AUKbJGCUnooIZwkd9tU9r614057dY0TKCqK2HyjTOKVP887uOukHAlgUxqhDmfT22
	kIQ8Dx9hD2vjzsFsclsynneJHQE5gtdzVUDnIOZpw7utHbDNfpgUCMwXQ0r02Apb4dVl/Hd
	u0QZB6zkZ19znziYB+oNsLjsWb0ywY5CfC/sU1LZiVRAehRds5WG8EgWSMD3K7aHnGFaqyo
	0vxUfZYnuOiUVwQr+UjEBVUCBk3IaDqUFPisafH7oKsQrCzeqkx+CnaklcqdEvfDussDzWM
	1MU28jHeySRihS0la0DTH5ZRnqY2l355IAqqKJcuEzHD3MqdiuYGLU3XQdEo9WAOsZDWRs2
	Er6onQ+i9x/YFGTjGtyeSt87Uaa+jpu7+3xNxylw8H3qUIwCc1/aDQF7HxY2bfcNTfWJVTo
	vPAqrPK7a87QC9S7/7Yku/hllntuKxHB4yvwKJ7ROcswDn+2Pk
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

pcm3168a_hw_params() divides the configured system clock by the sample
rate and uses the truncated quotient to select the hardware divider.
For example, 12.3 MHz and 48 kHz give a quotient of 256, so the driver
accepts the parameters and selects a divider that produces 48046.875 Hz.

Match the system clock against the sample rate multiplied by each
supported divider so that fractional ratios are rejected before the
interface register is programmed.

Fixes: a9b17a638af5 ("ASoC: pcm3168a: Add driver for pcm3168a codec")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
---
 sound/soc/codecs/pcm3168a.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/codecs/pcm3168a.c b/sound/soc/codecs/pcm3168a.c
index 11fd948ecd27..8049daa3a876 100644
--- a/sound/soc/codecs/pcm3168a.c
+++ b/sound/soc/codecs/pcm3168a.c
@@ -441,7 +441,7 @@ static int pcm3168a_hw_params(struct snd_pcm_substream *substream,
 	struct pcm3168a_io_params *io_params = &pcm3168a->io_params[dai->id];
 	bool provider_mode, tdm_mode;
 	unsigned int format;
-	unsigned int reg, mask, ms, ms_shift, fmt, fmt_shift, ratio, tdm_slots;
+	unsigned int reg, mask, ms, ms_shift, fmt, fmt_shift, tdm_slots;
 	int i, num_scki_ratios, slot_width;
 
 	if (dai->id == PCM3168A_DAI_DAC) {
@@ -461,10 +461,10 @@ static int pcm3168a_hw_params(struct snd_pcm_substream *substream,
 	provider_mode = io_params->provider_mode;
 
 	if (provider_mode) {
-		ratio = pcm3168a->sysclk / params_rate(params);
+		unsigned int rate = params_rate(params);
 
 		for (i = 0; i < num_scki_ratios; i++) {
-			if (pcm3168a_scki_ratios[i] == ratio)
+			if (pcm3168a->sysclk == pcm3168a_scki_ratios[i] * rate)
 				break;
 		}
 
-- 
2.50.1

