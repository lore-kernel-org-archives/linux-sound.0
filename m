Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819945;
	b=zQ+O2Ia/hWcjzVvwbjFkE+/a6ZGQRnQ1IBLpAzHIrnC90O+FJ+T3AIIklyR1kLvOxfmW
	 veal5Df01R9RLvaOagdjbuxTEOoOPDBAGnSdN6MLHdMCnTeeZYldZYPkA/ZFskxYGrOHz
	 5+xOxoyYk2BHv8EgLoFgOYckN2MMUVhhglfYbuI6v+wltwpvjtkDrzInBb7BmSozwe2xG
	 1tA8RKSEhu9IgaOkK/ByBXV3lglT6tKzoWqdR2Q15heE0o7MoBC0U+pdKXtYWFaBYqsKQ
	 0JbFhNtiij4fQ4NsxrWRb6ZmzX5kAGRQoASbi2xNb4ZTSMeBq24940R8+vuD61Np5tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819945;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=C1rMG1DEDGuz6++BF+09vUW+EO8IHMsz+unkEbqxD4Y=;
	b=0KfqAb2xbfN7+CE9Ke995c16GvVkvjcEJKsIUhULxvCtTuVsMS342YVm4mpVXpOowfat
	 jVPuWSpup+UHBhDGWfCvC7MCmAj8XvSmWQtQ7j1ypJQj6If+DAjotSJG+U9JSLCteLPls
	 NGbuUCl1x2XdsOUj1arrfJ9nz0pHbwNDfyrBgDcXQUR1sIxddWDGMLHQeUL6z0yq1E4xX
	 cxUQ+MX80NBiszXzBgPneMbt5L28rUj4ImKKcK5U331uUHaeB2J2V6NiYMzL7lQl15hrU
	 58c+IFSSf3ZfLch47wbufw9jfVvBaZAXGWsV7cWLybn6VT5pijqa9LE6Q6aUu5afF5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOK6zXGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F67606A686;
	Wed,  9 Dec 2026 12:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOK6zXGv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796819944;
	b=d4Ys96hPdYnAH5A0s6mcuQy/01zZSFncgkx/e5gqFv4Ng/6ukG8Yxrn3S4ofJTaat05f
	 gynFanPssqehlUrnGBTPuLdDsaQTIrtKvuyee2Vdcv/wOoWMK36BsLRkr+bCiozv1bMOB
	 NkrSzDOeHQYScPnoRM522883Vxn+lH1vI0wg789nbkWeqDXu09FCPcShQL77rYrqombpA
	 x7LJEqD9PE2DyL9a40OksT/M3lnpau4blhmYBSHzBWM8jfnJvqwoYuGP5S0FjcCI1X8nG
	 U6PxxRO0wdZILK/vjudIb0zwMZjKi/+yZevhlAaDZzbb3a+ZlB15BdNQppKUn/cqR7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796819944;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=C1rMG1DEDGuz6++BF+09vUW+EO8IHMsz+unkEbqxD4Y=;
	b=NTVJs1kgKeNAER1ZxuVpL1ZENXKUTREzq5KiLlD0bogjzGajsKRaIRLy1kV+nILMKo6i
	 dbSji5C4fGihK5iNdTRsJbYY3lQMNnQzXVlsIdSvu9AkheuE3cH4AAv313F0qfeEV9IRp
	 8qHhS3Hc5ig5sDYdsscU5+nWvB2LnJrKJs63mR84tLaHqGN/wSZpSw8mIVBE7jQFDVSmg
	 LsC6tNc4ni6gOND+iFty+QvQFLAJClTJeOxqM/TIKtsYzirM/zHuRF3DHuk4d+aMtewAQ
	 1xvauvDT3pMJm0+JvUJX5lTGiaCxB0tLqvZjyYhIboxmlNiICqAaTTCUV6VqhevVV0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18C511F0092B;
	Wed,  9 Dec 2026 12:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819944;
	bh=C1rMG1DEDGuz6++BF+09vUW+EO8IHMsz+unkEbqxD4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QOK6zXGv50MJoeoeBXhrnzMHI7Y/1pU+TC2jj/8qa+KQGlV8UxuDf9FlZM9z/v6wV
	 1dkosT2uoHiPvOtIBkv3N55UqGz6We6Q+r7urbxDN0deI+H0Vbx0S23asH9SdIr7Ac
	 mdoOvPdq0PgcN2oSOqfC/8UFWWf1laNPS0/fw47qvl1lK2BdR1xfnFlCxPWE6xdIFU
	 LrkfhXyt7Nw8RwM3/Ntz5Lhy+UzXG1sbodsKTLFR+pCv7lC4EMINcUWQ/SU7xoj9CX
	 g4KCUBH1mKWrrQjPSSbHyG6Yq+JZ4yhx0Not5iAujx292BYMRf7aj1sQLCZfzDjPAV
	 9S33oz2/s2/fw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CB0051917;
	Wed,  9 Dec 2026 12:39:02 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 12:39:01 +0000
Subject: [PATCH v2 2/5] ASoC: Intel: bytcht_es8316: Disable jack detection
 on exit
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
Message-Id: <20261209-intel-jack-exit-v2-2-cb56a8ceec71@gmail.com>
References: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
In-Reply-To: <20261209-intel-jack-exit-v2-0-cb56a8ceec71@gmail.com>
To: lgirdwood@gmail.com, broonie@kernel.org
Cc: liam.r.girdwood@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 hansg@kernel.org, linux-kernel@vger.kernel.org, cezary.rojewski@intel.com, 
 tiwai@suse.com, pierre-louis.bossart@linux.dev, 
 kai.vehmanen@linux.intel.com, linux-sound@vger.kernel.org, 
 oder_chiou@realtek.com, perex@perex.cz, peter.ujfalusi@linux.intel.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796819940; l=2011;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=H1Es9W3TmWjqjDIjpxkfRyHv8HxBkRkUD1PzF9zyAcA=;
 b=+MxrnWr5eMeRtWmHM61H5h94iQe09yX+CuuwJUPHvNYA5eruVoL+XiH+C0zI1pvAPBOFjpXjy
 XulngkAJMSiCfPzghIgL+5GYMpRFZkwccidXyhFaWkFTLy4ag7ut+vi
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_cht_es8316_init() enables jack detection on the codec with
snd_soc_component_set_jack(). The driver clears the jack again on
suspend, but not in its exit callback. The ASoC core used to call
set_jack(NULL) when removing a component, until commit 7db53c21b1c3
("ASoC: core: Remove invalid snd_soc_component_set_jack call"). Since
then the machine driver has to do it.

Without it, the es8316 keeps its jack interrupt enabled and reports to
priv->jack after the card is unbound, when the snd_jack behind it has
been freed, and after the machine driver is unbound, when priv->jack
itself has been freed.

Clear the jack in the exit callback, before MCLK is disabled.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Acked-by: Cezary Rojewski <cezary.rojewski@intel.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
with these codecs.
---
 sound/soc/intel/boards/bytcht_es8316.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/intel/boards/bytcht_es8316.c b/sound/soc/intel/boards/bytcht_es8316.c
index dff8c25e5c14..9759af0b03e1 100644
--- a/sound/soc/intel/boards/bytcht_es8316.c
+++ b/sound/soc/intel/boards/bytcht_es8316.c
@@ -268,9 +268,11 @@ static int byt_cht_es8316_init(struct snd_soc_pcm_runtime *runtime)
 
 static void byt_cht_es8316_exit(struct snd_soc_pcm_runtime *runtime)
 {
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
 	struct snd_soc_card *card = runtime->card;
 	struct byt_cht_es8316_private *priv = snd_soc_card_get_drvdata(card);
 
+	snd_soc_component_set_jack(codec, NULL, NULL);
 	byt_cht_es8316_disable_mclk(priv);
 }
 

-- 
2.34.1


