Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855154;
	b=LX2okFDdn/C2+hDIRagSsydbeBsHYAQ2kTcC+8qobTUY1GIA9yQy+X+kNpD22JGKJABp
	 HahaLS8O8Q7aZzhlay7n5N2ysTy4fbPrALwvWEuh8ppuuYcCuWb/QsphTRL9ojL2cb6vv
	 Me//Tw7Oa6hn7DVUssghsMMlWscs9A8sD/Ra5UMd2wg4AmzHMVFAXInDnrPthp89/YE6n
	 S1yS0tWfArdlh8IGtDH5kq5W6Z9BiLDVKrA9lOtkaMqAqPrtrHxdX5lU2m26wJF2bWFUD
	 oMxawet3mAy+wWoB6d6AgjB2s4CaFYcIo2Z6h/ny3Zt0FCqQE9AQiTlo2ehe8dPbVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855154;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gRrps71jtIDEutdC3R3Y/CMVEQ+mo8o3iphGres2wZ0=;
	b=H5X/zrqmjOen1aXEnoMGJqDUnxmXSfEOBdREQz3Km4MZQMlXeksAuavOvzmcDQy9HK+t
	 y1m3b0yg/DLWNKitog9qDElZvOluBbAJ6abj3A5Eo3hOYO077I327kRlzbtPS1UT1IFPd
	 uJkle58LC3TkLqqQcRtrau8yYsgyaoRJwYokwNK1wELjiSIWZUmvTwfp4UN4WdMhTK1Bh
	 Z2BJCFK9GbzHzfDzUrzydeTiLAbOGqhzCjfwJsaZb34eQnFN0sE+IIHMWsISenworgLMu
	 43QWCoNorMFs6tmK6MF26i8DKA5l2RHUElVWjAQooQiCd2phJd/6EGp65rVkzxWnUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=awinic.com;
	spf=pass smtp.mailfrom=awinic.com;
	dkim=pass header.d=awinic.com header.i=@awinic.com header.a=rsa-sha256 header.s=default header.b=ANA+6wgB;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70216606A33C
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 12:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70216606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=awinic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=awinic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=awinic.com header.i=@awinic.com header.a=rsa-sha256 header.s=default header.b=ANA+6wgB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=awinic.com; s=default;
	t=1797855149; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=gRrps71jtIDEutdC3R3Y/CMVEQ+mo8o3iphGres2wZ0=;
	b=ANA+6wgBQfF5dKUpL++mktypMf+7NhZuUtmfMi8jSJntj7XFXBLvIo3XGdZR7SbN0sFMJwpN9C9Tma4irD8zmJFCVLzv9KljjFfNm+Eo2gVS4Mx9aVDr2UeJcBkbxhJDOsByKDzknupnzDhk/7ofYXC9DperPNVB1aVMyiT1apH/nkT2xAklrET7HV6Byt08Coc2+4HVEBoBfVYzNdpfJfzUHn8pL358O0fZjzz7Tc2rTFuF75XQmXTjM3pTkFEZttJAv0gGi9VzYHDUhrCk/0R//JcVsbTriRjkf4v3j5EWpW3OVW1CfecVbBKZt1kAUKh8po/ejXfSa9/WGldDZQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07666024|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.044392-0.000335978-0.955272;FP=1003564780903471064|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=guanlan@awinic.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kSxG27q_1797855124;
Received: from ChromeBook..(mailfrom:guanlan@awinic.com fp:SMTPD_---.kSxG27q_1797855124 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 20:12:28 +0800
From: guanlan@awinic.com
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Marco Giunta <marco_giunta@outlook.it>,
	linux-sound@vger.kernel.org (open list:SOUND)
Cc: Tao Xiao <guanlan@awinic.com>
Subject: [PATCH v3] ALSA: hda/realtek: enable AW88399 on Lenovo Hudson
Date: Mon, 21 Dec 2026 20:12:00 +0800
Message-Id: <20261221121201.732704-1-guanlan@awinic.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218104736.725011-1-guanlan@awinic.com>
References: <20261218104736.725011-1-guanlan@awinic.com>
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

From: Tao Xiao <guanlan@awinic.com>

Lenovo Hudson uses two AW88399 smart amplifiers in HDA side-codec
mode. Add a quirk for codec subsystem ID 0x17aa:0x380a so that the
ALC287_FIXUP_LENOVO_LEGION_AW88399 fixup is applied and the speaker
amplifiers are instantiated, and add the matching "17AA380A" entry
to aw88399_prop_model_table so the channels are swapped to match
the board wiring.

Signed-off-by: Tao Xiao <guanlan@awinic.com>
---
Changes in v3:
- Drop the 'Match on the codec subsystem ID only' paragraph from the
  commit message (Marco Giunta).
- Place the '17AA380A' entry at its sorted position in
  aw88399_prop_model_table (Marco Giunta).
- Move the test note below the --- line (Marco Giunta).

Tested on the machine: both amplifiers are instantiated and
speaker playback works.

 sound/hda/codecs/realtek/alc269.c          | 1 +
 sound/hda/codecs/side-codecs/aw88399_hda.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251dea..b734bc7dfb98 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8585,6 +8585,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x17aa, 0x3801, "Lenovo Yoga9 14IAP7", ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),
 	HDA_CODEC_QUIRK(0x17aa, 0x3802, "DuetITL 2021", ALC287_FIXUP_YOGA7_14ITL_SPEAKERS),
 	SND_PCI_QUIRK(0x17aa, 0x3802, "Lenovo Yoga Pro 9 14IRP8", ALC287_FIXUP_TAS2781_I2C),
+	HDA_CODEC_QUIRK(0x17aa, 0x380a, "Lenovo Hudson", ALC287_FIXUP_LENOVO_LEGION_AW88399),
 	SND_PCI_QUIRK(0x17aa, 0x380b, "Lenovo Yoga Slim 9 14ILL10", ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),
 	/* Yoga Pro 9 16IMH9 and Legion 7 16ITHG6 share PCI SSID 17aa:3811
 	 * with Legion S7 15IMH05; use codec SSID to distinguish them
diff --git a/sound/hda/codecs/side-codecs/aw88399_hda.c b/sound/hda/codecs/side-codecs/aw88399_hda.c
index 81ee8a3987fd..283dd43b043e 100644
--- a/sound/hda/codecs/side-codecs/aw88399_hda.c
+++ b/sound/hda/codecs/side-codecs/aw88399_hda.c
@@ -168,6 +168,7 @@ struct aw88399_prop_model {
 };
 
 static const struct aw88399_prop_model aw88399_prop_model_table[] = {
+	{ "17AA380A", aw88399_swap_channels },
 	{ "17AA3906", aw88399_swap_channels },
 	{ "17AA3907", aw88399_swap_channels },
 	{ "17AA3927", aw88399_swap_channels },

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.34.1

