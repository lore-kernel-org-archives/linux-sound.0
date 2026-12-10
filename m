Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905221;
	b=LZFAs56O3E+IF+14hKtSv2icIJVs2BCBnITp2Lqzh1N3sKCAZgscmt0x2OxhgPAZuTq5
	 dg8c8d/Spl+mJqLDaaiwFqdwQHQgIJtkj1Xw3Uhv1Otq/jLlN8DaCo/RQqFF9FH62pEou
	 YFvojS0asI2ZJFUZUfawxh4lUcddUXZfLMa7kGDW6sLnqtU2F/xawjsVaGWu5So0O44ks
	 Fb/1aZGAx+C+YrKfhcLhX1WMBLLAYz2EHxK7cXq+gzA0IJcU3n6mxFc1mMgJrehZTr+gD
	 OPD3wGDFw4VEM5HxyNO/Mxj7ZBuyn587/G1lWyEiEpllUYxXhRjI9TknLdt+z3Ju5oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905221;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lcne4wnVtiDBHp3IjX7YDBRbNeNLN+CiN75o9fQI+EA=;
	b=bR9IAGwx6cr2BqEsDTQ+6ol8lfc19VBxcFYstCt5UDLjJfBY7kSLTB9mbb5N43LkEjzV
	 RL/Danf9QzdaHRLKZmzL404h57XDF8DyJSQa6m9POdewUNVK9mNuQJ3QbHH+ACoIVeEPb
	 5NDOueh69e62oUosPwhmokwYjjB2uwAIXF3kuBq9Ua5mnOH66sR9VXVlDzkGCQlLw2q/v
	 OgigwEoZGodkhOTBODlgfz5U0rQX6Fw9gUih2jJtam85dClT6Zqx4Y4g1o0ECvYhx+cPy
	 98csm6MR9PtyMRD/sgjZAhu/ROPqrjhT+B8cA7Yaf1AVpyyZwwGa0JYPvjHgTM/vMfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/3v4qow";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2A5606A325;
	Thu, 10 Dec 2026 12:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/3v4qow
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796905221;
	b=r3pjj+RIWcVvYC7lf1BixIJq+F06QeS2ReHDP3zE0izcl8CPS7nF2e9tK18dhKX/0eFj
	 oP+/vOz3L5Bw0fcvM415F330hWNDWTDsSzJk8ot+ZCWYlRl1GM5wB2YSFN6NQmiRqdANn
	 U6/rsqN8Erqrw9MDIUZypQdPDkjCFEFP1jP2nXHWwnI6rMajBmyt74698YwDaDrZDrcvg
	 JMGiFGk3c5W5hzdSqV6zFCZzrPKZPCKV9rd/owhFkE+SrryU/8477OUky/8xBeQVdh9kr
	 JDTE1CtIMUXtuW50W4Fm/x7SasivhwvA6U+SueXTRPlGz7Ayes42NtEUF9tGGTlMMWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796905221;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lcne4wnVtiDBHp3IjX7YDBRbNeNLN+CiN75o9fQI+EA=;
	b=iqplWHrFLBlhhNkulk231TAgqF0349KkFmlZVNfDMJ/24vPKk5v4AywZ6FM7TXUJ0Vqz
	 haEqYB9QNM7FoJS/QsBaqy4uzaUA5HsjMauyfyjbtPWDhbdWDnAlsv+4YVN6aYfxQtshG
	 0mVCUMN25pCK7pHEo1/LNq6Fo6v9baGdX3AJ1Pkdkt2eWRgV2vDrn+4P6SuoB/5g4o6od
	 FCJ4gbxsSeaDZW3a3ds1VWxcxkZODr9ZTa8SGubFmQNz+edLDgP+vuzHiDqN+A1Z6qbya
	 cckZqZtpo7ApJ32hqnIcOFmV3VZDFETk9IPHddCt5pZMqUH1Orl9odauAvz+g/u5BMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACE0D1F00A11;
	Thu, 10 Dec 2026 12:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905221;
	bh=lcne4wnVtiDBHp3IjX7YDBRbNeNLN+CiN75o9fQI+EA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O/3v4qowYeVcuR9c25YKmWDg1L2NlMzs3dgnJc3uvUuc8FlNJr/XBshwvXD0h23Ul
	 9NqGR+hiM/JrtnS7vc5g4SjeOlZHOM6PpuTmYh8d2ebwROYDCXRssYtQiWfXlohypk
	 bn3PkbPqGMUqMbQ8arpaMEftyk6XLvVDPnDj5DJ2LyGsFfYo0L1Y7OXTDK3popAA2K
	 Q/GJAJaewMvOUutwW5r0UyaHT70cxb4KnHUMngsXK+g2PJqWz1jzzIenRQ5F5+3LxT
	 WzpD+hxONsxNNx7cBQMAfUb3c/Yh8BmV2jUPllY7M36pSwvgzfmhgyCr1qoZW0Wphl
	 MnSY0jEBNK9yA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 353B852009;
	Thu, 10 Dec 2026 12:20:20 +0000 (UTC)
From: "Alex A. Mihaylov via B4 Relay" <devnull+minimumlaw.rambler.ru@kernel.org>
Date: Thu, 10 Dec 2026 15:20:00 +0300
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
Message-Id: <20261210-tlv320aic32x4-fixes-v1-1-da719255f913@rambler.ru>
References: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
In-Reply-To: <20261210-tlv320aic32x4-fixes-v1-0-da719255f913@rambler.ru>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Alex A. Mihaylov" <minimumlaw@rambler.ru>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796905217; l=1346;
 i=minimumlaw@rambler.ru; s=20261210; h=from:subject:message-id;
 bh=sZRNPI5MH4Tmw9mVv2UOfQWhpAXF0Fu1WUtG+NC6WkU=;
 b=TGP5rOyEGEjueL+SSsf2ySDjW3l2+U/oxNpEisFfXCegGr3M8qubcMdGczkuxBQJ8UpAyaPjF
 z33eEwQSzffD4a6fZgQA7bQEUeTrRugJA7YSiRsAuxTTGypP2aVsWIz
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


