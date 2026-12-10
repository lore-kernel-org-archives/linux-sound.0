Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903190;
	b=LOf4Be192VWngUBsyCWxs4RIetv9iJbngaz8/zTA7LTde9yoSciWfOKCdttiFU+/jVzf
	 /TVIGAP4wBmAO3I6NM+lwUexEWsY9QydHg8lQkhiPgwoNYeLie1d1Rk1QOwUcwewppXut
	 JIoiV4ot3fMTTpiH+dsYwHCwvQBmxR3lHPNIbkq6b7khAhW9VWczjUfeMo5MkcNdHmuWI
	 8NFiZnvVSE48aUccA+eWSKMHyoC/ZmWtX2p9tPBoA/pTKowXe0AZ7uBpMfPVjA+szER/e
	 Ypar+tXhXiF/GOAqUd8pME3JlrbtItPhH5NWHIrzkF6UD1kmHBFJY1xygHRM3BR3Gww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903190;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lcne4wnVtiDBHp3IjX7YDBRbNeNLN+CiN75o9fQI+EA=;
	b=boGcgsnwAHlcwpgDysaeRZdk1r2MrXsYa9YXOg1jUFMh6/DM8pt7drODEycErKzDWReo
	 6G3fUJQx3XHn6g6CJ1nFaB5Mvkbu4GuTNFj1xbX9L9neyOUavWIXQV2Z4uofPcuHBGCph
	 yyWAzyHnmoudGkfXgIqpizTh7FdTkbEAptcvb7c1zlezEQiPsehBU1MSpsRccL+kYrVUT
	 PZfs4+/pvjm1Kd3GcP6IvS97ajZcH65kH1l96VFBqLCtLOgz6w/OkTEktjw/JJ2s0bCG/
	 dpDANkdfJGXwAUye/IOlX6IlEbN7exZEbuEl0y21ckU+ntEp4iqo2Emn7o+SNyaXbFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVxigq2f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C9A606A31A;
	Thu, 10 Dec 2026 11:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVxigq2f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903190;
	b=YM5F43JT06zEeGS8a8SMY6ZCs0lxNtjZD4I8X/xH1+EcSgN77CGssuNXO7tbtaYahjZH
	 giPNCyi9vHBL0a/3iao/AcR9eIdEoSi2opnOB0DLdHgY32PHbEfQFmXsT6K3Y1AAA5w69
	 LhfI9pAHsPCRot3FvT7vPWRaQardnAnNZI9j2+sA46FyMOqYL4+C2gAqyqLlUct8GFem2
	 aV2Xd3Tf10+agO0hy412HuF+5mzMynlAlWrIPrbRauXtEb+v+OzXFcafA43KKU3+IuaPi
	 LKq133oxU7A22cK8wJIlhMd7miVGjA/QHnXDK9w1fxtowtf+IFcuwlfjA7KekVYeBsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903190;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lcne4wnVtiDBHp3IjX7YDBRbNeNLN+CiN75o9fQI+EA=;
	b=qfAmcHAv7HLdy6yjQmnlzdQ6GotokcriNq6MAXFB2Pw9QDco5JUHPbVedpmpQiIKEt/N
	 ZxGWYFOcbX+bHWac+BokHBguiKDGMLFzgrWAybVEvHxt2pe5b+jacnXc9Qj7QjtDkF+6b
	 u3AaG+zqlFwg48Qmr9mtWyH8bcB5mU/qN12yFu2Hp717sr9Z81UQq6bWAi07wE8dAi8UY
	 DjuJNGyPGBOXGUXRpqIzm6z9hH+SmQWcRH1fbbDIOnwr027r92DiojsBWNc8sf13MvcI8
	 l1Ic73AstrMc8QD00GoZcwXIM4YXTpkUbtsFEulnfWVNEJe8IUdxdKrQDyngcvkiiPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFA651F00936;
	Thu, 10 Dec 2026 11:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903190;
	bh=lcne4wnVtiDBHp3IjX7YDBRbNeNLN+CiN75o9fQI+EA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HVxigq2fXKyvUCZ1UHSJiNmanL39s+Uo1NGzUPUfDqUDtlnW8+m3iE0LlemV29rmI
	 Xnj4atta7eeAZWZTV7NohZ+PeD6Yy+Ckbug/9Ium9gPcPSJKq6PsTnF+8Eun7fPxrx
	 JlAfe4n4egUPHlNggccykoSrSe/Ut44XuGoEbEvE1PLM4jmc/hm8j1AYLduPzgOxE9
	 +SsKEabCgtAlO+/OjRWZWEbj+nJ7InIlWmE3NzCjT0BZdCAcBz7wmVwi/OQNAICnX3
	 Zr42BZqqZrMZ/DpFsz+HAQDBfv0Vea+sejyGyzPSAle4nWDZNm2nhUStUxymRQ8Eo4
	 mXZYJAWI60vhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D14D51FB3;
	Thu, 10 Dec 2026 11:46:29 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Date: Thu, 10 Dec 2026 14:46:19 +0300
Subject: [PATCH 1/3] ASoC: tlv320aic32x4: Fix maximum HP driver gain limit
 to +14dB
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
Message-Id: <20261210-tlv320aic32x4-fixes-v1-1-243ae2f62b1a@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-0-243ae2f62b1a@rambler.ru>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903186; l=1346;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=sZRNPI5MH4Tmw9mVv2UOfQWhpAXF0Fu1WUtG+NC6WkU=;
 b=Uyhzqcc1WmDlR9lKbMRD2TxFyW1u4PHVvmrsr8dpTnvWyMfH7tYDJRGcyenSUxgeKI37Q5lqD
 XQPwP25qOYIDVdY9+DorKDk+Rn+JeLdiGMTt981lnzHGIOJeQyGMD98
X-Developer-Key: i=minimumlaw@rambler.ru; a=ed25519;
 pk=i0ApWt9Y9H+PQlEAgMFGcUuO62sOAccYMwNok0JTlhg=
X-Endpoint-Received: by B4 Relay for minimumlaw@rambler.ru/20261210 with
 auth_id=1824
X-Original-From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Reply-To: minimumlaw@rambler.ru
Content-Transfer-Encoding: 7bit

From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>

Per TI TLV320AIC3204 Application Reference Guide (SLAA463B, sections
5.3.14 and 5.3.15, Page 1 Registers 16 and 17), valid HPL/HPR driver
gain settings span from -6dB (0x3a) to +14dB (0x0e), while values
0x0f..0x1f are reserved and cause severe output distortion.

Fix the maximum control value from 0x1d (+29dB, which applies only to
LOL/LOR line outputs) to 0x0e (+14dB).

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 sound/soc/codecs/tlv320aic32x4.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/tlv320aic32x4.c b/sound/soc/codecs/tlv320aic32x4.c
index 1695441a1f20..098a6ef63e5e 100644
--- a/sound/soc/codecs/tlv320aic32x4.c
+++ b/sound/soc/codecs/tlv320aic32x4.c
@@ -273,7 +273,7 @@ static const struct snd_kcontrol_new aic32x4_snd_controls[] = {
 	SOC_ENUM("DAC Left Playback PowerTune Switch", l_ptm_enum),
 	SOC_ENUM("DAC Right Playback PowerTune Switch", r_ptm_enum),
 	SOC_DOUBLE_R_S_TLV("HP Driver Gain Volume", AIC32X4_HPLGAIN,
-			   AIC32X4_HPRGAIN, 0, -0x6, 0x1d, 5, 0, tlv_driver_gain),
+			   AIC32X4_HPRGAIN, 0, -0x6, 0x0e, 5, 0, tlv_driver_gain),
 	SOC_DOUBLE_R_S_TLV("LO Driver Gain Volume", AIC32X4_LOLGAIN,
 			   AIC32X4_LORGAIN, 0, -0x6, 0x1d, 5, 0, tlv_driver_gain),
 	SOC_DOUBLE_R("HP DAC Playback Switch", AIC32X4_HPLGAIN,

-- 
2.53.0


