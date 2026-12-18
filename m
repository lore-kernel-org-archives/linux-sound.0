Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590902;
	b=oX2LMjUpgwz9+lnujlKmODy5Ff+eI1xG61fN53/t78DJNEiYJwHlTEKfzLkAFqxdwdY/
	 ZO/KGaMhpjK4Q6ePjjZNLg2zmkkuAetsdyYF4rhtH5Ahv+OsxnnqQmeOriQ7aMPnprp7L
	 ZsQKzdNVNLr5W0WjWgAw6bfbKcwz934radWk5F3E7oCK/xMPW1dkVgKgVADMxjHMSCmL+
	 Jrn/d2xcDvRxKxv/nNaXIVk06DiYGC8vViSThHfr/2BDk2tUBdbif8ZTqJl0cZZHi0aBz
	 FllkaMHTPhJv61jpP2YGA2Yxhv1R6rSMNIq9WU5u1fccyqT3AeUgsKDWNlGhGNnctJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590902;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0F9nflG0sAxwfQi3I3YllBiSAVGleTduQrbXI5VfEVw=;
	b=3BdC3I04J6aLKNsE0qsXEH3UvAJBhpadn+IrFR65d0KBfK0n8PeK06X4SQeAXL9zOBi+
	 g/GFKnz+VYIGABgeanXdbgT468YYocmklRLhYJSCRRzu5pNy7+LjPgjYclO9PdNg8t0wN
	 CRHorNtENi/t+EdunO/Hu3iqrX/eFT+SEQmyXKQlex9xWf+IOnFPa7CwAIv189OoHFI6y
	 STj0lPlyezBBytp2dpz0eAMjMqQq4Fm5MqddmFgAiU/LLbgOfsGkWRZUXqdd9MdvaKA8X
	 4ud7/u/Swi5LpTTR/BV8tr9v/ekAdJJvyBiW0o26/JHDfBGiggFCVw1aMhpyExTGBfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=awinic.com;
	spf=pass smtp.mailfrom=awinic.com;
	dkim=pass header.d=awinic.com header.i=@awinic.com header.a=rsa-sha256 header.s=default header.b=nAhN5d6r;
	arc=none smtp.remote-ip=115.124.28.171
Received: from out28-171.mail.aliyun.com (out28-171.mail.aliyun.com [115.124.28.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BEE606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 10:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BEE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=awinic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=awinic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=awinic.com header.i=@awinic.com header.a=rsa-sha256 header.s=default header.b=nAhN5d6r
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=awinic.com; s=default;
	t=1797590893; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=0F9nflG0sAxwfQi3I3YllBiSAVGleTduQrbXI5VfEVw=;
	b=nAhN5d6ruNfD2KUPaaNcmWRNC/3wl8NIu6F15bL7k5ScLJrpXnlf8zwvueKF6Kz62vKwmwQh6BGExBaQPRzCCto7oHVwTbEp+hWjORdEYWEXkxsPnJXUfAUDSooafJTCiNmT6fX4fH+C/biFDOe1GY9zm60b91XB8HMlMraVOV119B15hiX0GVh1bwjDjQpxLJGEvF9FYQeigxL4Bk2ojnwt90noy65mW4QUZpT4ijGXfjDPZMr0QmHXquUCVWgs5IqFFdx6g1GWtVqd8cSpuOo8aqZ1n4EIoXJLSpX8v7qgY98jvwukMunNdu0Up9zZq3CG6GNPLdz07NgToJ89uA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08127247|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.048614-0.000298137-0.951088;FP=1003705655897906552|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=guanlan@awinic.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kR2t3Er_1797590858;
Received: from ChromeBook..(mailfrom:guanlan@awinic.com fp:SMTPD_---.kR2t3Er_1797590858 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 18:48:12 +0800
From: guanlan@awinic.com
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Marco Giunta <marco_giunta@outlook.it>,
	linux-sound@vger.kernel.org (open list:SOUND)
Cc: Tao Xiao <guanlan@awinic.com>
Subject: [PATCH v2] ALSA: hda/realtek: enable AW88399 on Lenovo Hudson
Date: Fri, 18 Dec 2026 18:47:36 +0800
Message-Id: <20261218104736.725011-1-guanlan@awinic.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261111043601.306427-1-guanlan@awinic.com>
References: <20261111043601.306427-1-guanlan@awinic.com>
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

Match on the codec subsystem ID only. It uniquely identifies this
machine, so a separate SND_PCI_QUIRK() entry for the PCI SSID is
not needed.

Tested on the machine: both amplifiers are instantiated and
speaker playback works.

Signed-off-by: Tao Xiao <guanlan@awinic.com>
---
Changes in v2:
- Match on the codec subsystem ID 0x380a instead of the PCI SSID
  0x3814 and drop the redundant SND_PCI_QUIRK() entry (Marco Giunta).
- Place the quirk at its sorted position in alc269_fixup_tbl.
- Retitle to 'ALSA: hda/realtek: enable AW88399 on Lenovo Hudson'.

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
index 81ee8a3987fd..d5d4f727b5bf 100644
--- a/sound/hda/codecs/side-codecs/aw88399_hda.c
+++ b/sound/hda/codecs/side-codecs/aw88399_hda.c
@@ -178,6 +178,7 @@ static const struct aw88399_prop_model aw88399_prop_model_table[] = {
 	{ "17AA3937", aw88399_swap_channels },
 	{ "17AA3938", aw88399_swap_channels },
 	{ "17AA3939", aw88399_swap_channels },
+	{ "17AA380A", aw88399_swap_channels },
 	{ }
 };
 

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.34.1

