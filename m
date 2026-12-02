Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181043;
	b=t0MFGmlVSEzDhDwckwnk/UoCBQPja4bssaz+yYg5FU2MCNBWBxu6UL0B9mUZ5Px+fyo6
	 wV1RhezPWy6m3KZ1hmeIROGsjKdQJ0ZuZd6NNOz12xHK+o0302VR0r/5HfBPir3Bqz08f
	 Y9eUREPg01cWXETADtcil3kn1ElU+vq41i00q+l26kwqN9kd2hCnk/9hpf12jAqtM8atc
	 G3PGdPrn+7mfchxplIW7U2VlI9x22xOjhbyjqTmscte6dH8/abCSUSv3VLgxqWsgTrIRX
	 enIacOC/jLyl91yNoJ0lUa7aQ7nVoIe2BnxwWHAG1T9RSuPCxIBXIt29mDgOF3GwoOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181043;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=FBOqt6gG39FJE6ZLtNwCik2C9oA9n8NRgHaGETCqEsI=;
	b=ezJuOehXloEN/xXCgRey/tIzzMrd83I7S9eGc28FWvYbexqj0OCPw3k6wdmQXulK4M5w
	 qFM4oi7u+COPcc9agMq2lPM+ck8uL+9PmiWqIxT3nlyXe5D7lu/i+4aGX87oAEFPFY+pd
	 /IDgCExvDivZX664Chj9F+p9Lof+Y5ih6dNdflOZiHRhwlVJZ+Xmrl1B3S/9w2IumENQV
	 EsOyEVglul4g8z77+C92XDdHtoDgjVs9MccIUbo61ex9OT2mikfuf4nQ4kv5rtjqZK56L
	 NfhwcMDE5FTxQzQ5loI8+YKJCdcphj7tmw4tyNvG4CUPTINeSpcY2x7JEMUD9GUa9HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=on1QHgsw;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EEB606A331;
	Wed,  2 Dec 2026 03:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EEB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=on1QHgsw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796180989;
	bh=FBOqt6gG39FJE6ZLtNwCik2C9oA9n8NRgHaGETCqEsI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=on1QHgswysz8U9XOmdS1aqmx0vxxz/W02nPGeZXO/3MJ9v9SgPGDjKZrSe6CKpCFQ
	 6ilQzCaZ08ZkSaxZu12WHjKWCzFK/9xhG/Zbk01EKumCWB+zS0YXDgxuisNdaoz4FV
	 4nbXXTlCjYhH7/f9T/oBRxoOLisrkdVi6GWtNYAY=
X-QQ-mid: zesmtpgz3t1796180975tab0d4698
X-QQ-Originating-IP: s7QHBLmF9PcEafRfNbyxMHRPn8cGdMILASR+iMq6z/0=
Received: from PEC004119 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:09:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 1442985650817078227
EX-QQ-RecipientCnt: 7
From: Haowen Tu <tuhaowen@uniontech.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haowen Tu <tuhaowen@uniontech.com>
Subject: [PATCH] ASoC: ak4619: Turn off DAC de-emphasis when disabling it
Date: Wed,  2 Dec 2026 11:09:32 +0800
Message-ID: <BE10026BE8A8E412+20261202030932.2673173-1-tuhaowen@uniontech.com>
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
X-QQ-XMAILINFO: ND42uzdxTIzrv3pU20Da5oFlo3Qh2xp5LeHafeRKHZxzW5EaOPIa2Ba2
	CpvKlVEIirmKXdZ0VCSS60ClVH5vP9tWrsqcQDy7j6aLiZiC3NF7Lg8wLivaEIZU7pRBPyc
	NuyO/6YqH5lsIX1BmnCV83yBcxIin1t8XJ7XdpV2hUar8abwPYX2YXQyMGCc+X/uLBAn12o
	HI4P+dEm0dvpKg9mTIBUEKMYR3fFfCtQjaxuIHI1to92kp242AnFB40l6Hddw83Mrkjqyo1
	so2oUXZhlFhMRjrml01dv3KDkqWZ3kE/MKh+rvJ+wziOGI8bYr7uYQIVsHAtSQclSMD0gn7
	2bGNl+4bgYQl8EcIkwkAD7ETca6MhPGQ9KChds7RxxZzW1pnq8DGD2m1Q73Lo7X8JOYXgJL
	ri4/KBbzHMndgQdlsC5ssyTxJC3j03Cdq4s4dvogDvnroqXCNwNhz4oAjtBCZKNZEI4deOX
	zRTb4B1SfA/KFuhFFHO1zhmT15U7CgbOfVlXVNkXgY8dCsh9sApoXfTviunnidVnCQRuNhZ
	phXohhmwUx+EXlHXWIZKdYVz8QuWFcI8d5jP5x8pQgQcZDMplfFKzvErH8E/0bdYU88pqYv
	OocnSue34AVM3WmTIkDACW9L1Dddj7J1/HeTqK8VpR4c0WP8v0+IDrftNOh3fLLPV6sBqM7
	CVokEtwBAwNxBfsMqecYj8WMet59cBI4w0LFd1M0n9vS64OeuRAPARS/DJduy3vZ0HlvoIO
	iq85rc/GJ2RoxG7Lvz/OtbtUd7OQpnQD7bSfahQYlKEJtI6RjCGxK2I5VmKYk2eQNVvXmRz
	XeT5DFVSdXDs5GKQ/g4b37PrCycnFDBj9cxQQeYZsTHG2SjVHxO6yoPViDvdhpRep4QwdXI
	DQPS6FRimtKTAojnDjHWXRDGVRd0LCvkIvPM+C0BWMj2uKsJOBLqrD0L+2OLuvbzkXdQPaZ
	a0gbvCHsROIZ3pqvkzCGl9y0YPj2izDRYxzf7gNWBonSN8ROd4U2Fk0XRImhzkuFVmXYX8a
	An+/8SMqeAJmvTxR7DFlQ0EEHvAXnIdHQBW7BXwaQoXL3U6zJNFXDcCOGD3JE=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Turning off Playback De-Emphasis Switch clears deemph_en before
calling ak4619_set_deemph(). The helper then returns early, leaving
the previously selected de-emphasis filters active on both DACs
even though the control reports them as disabled.

Program the off setting on both DACs when the switch transitions
to off. Apply the rate-dependent settings during playback setup
only while the switch is enabled so that manual per-DAC filter
settings are preserved with the switch off.

Fixes: ca73d314363d ("ASoC: Add ak4619 codec support")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
---
 sound/soc/codecs/ak4619.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/ak4619.c b/sound/soc/codecs/ak4619.c
index 890830d79aea..ab2e68acdc68 100644
--- a/sound/soc/codecs/ak4619.c
+++ b/sound/soc/codecs/ak4619.c
@@ -233,12 +233,10 @@ static SOC_ENUM_SINGLE_DECL(ak4619_dac_2_digi_fil, DAC_MF, DA2SL_SHIFT, ak4619_d
 static void ak4619_set_deemph(struct snd_soc_component *component)
 {
 	struct ak4619_priv *ak4619 = snd_soc_component_get_drvdata(component);
+	unsigned int rate = ak4619->deemph_en ? ak4619->playback_rate : 0;
 	u8 dem = 0;
 
-	if (!ak4619->deemph_en)
-		return;
-
-	switch (ak4619->playback_rate) {
+	switch (rate) {
 	case 32000:
 		dem |= DEM1_32000 | DEM2_32000;
 		break;
@@ -261,7 +259,7 @@ static int ak4619_put_deemph(struct snd_kcontrol *kcontrol,
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
 	struct ak4619_priv *ak4619 = snd_soc_component_get_drvdata(component);
 	int deemph_en = ucontrol->value.integer.value[0];
-	int ret = 0;
+	bool changed;
 
 	switch (deemph_en) {
 	case 0:
@@ -271,13 +269,13 @@ static int ak4619_put_deemph(struct snd_kcontrol *kcontrol,
 		return -EINVAL;
 	}
 
-	if (ak4619->deemph_en != deemph_en)
-		ret = 1; /* The value changed */
+	changed = ak4619->deemph_en != deemph_en;
 
 	ak4619->deemph_en = deemph_en;
-	ak4619_set_deemph(component);
+	if (changed || deemph_en)
+		ak4619_set_deemph(component);
 
-	return ret;
+	return changed;
 }
 
 static int ak4619_get_deemph(struct snd_kcontrol *kcontrol,
@@ -619,7 +617,8 @@ static int ak4619_dai_hw_params(struct snd_pcm_substream *substream,
 
 	if (is_play) {
 		ak4619->playback_rate = rate;
-		ak4619_set_deemph(component);
+		if (ak4619->deemph_en)
+			ak4619_set_deemph(component);
 	}
 
 	return 0;
-- 
2.50.1

