Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775783;
	b=0gRAeao3VMNEWyjcthlYQ8DQh2tkc56gEA6lbvSb8i4wUUAmBtKePQAiK2IlPNynlqTh
	 0BlRvVH2wLxwNuxBaxJnUrgAKMIqeRgbn8Ze8e1hPYGFA8yiEYsdhZE28MmumFreTI4Xe
	 goKFdkqu4/HsI3IjlGC4+Fm+MAhWf8ejgjkzNiwBGXoV580zZzM2mP7vRBpQ2wLZL6oCI
	 eOPDdhg33WDhuYCzIibKXIUN+785ljoxmjlN8eBRYiRf1iSZ1NW1XjqRMN0nyLF+Z8ZGT
	 Zcn+nlr/SeXGR0BKbt1P+XfiC1rQqM+wuMFzBiw3DjOyAovlHfAiC/kX/FP03X3emIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EXaAVDF34+j/WQDKzcwPhEHbClFr1vusC3heS/1fqUg=;
	b=wlChrqe75Ts1BGhCEql+7pcaW9djNKhgwNeQtB+Mpe5NMUYGTfzbBYLo6ajbHzWig6CT
	 gizxvo+eSNIHlLHjF1rB+HqgSa6YW7UUGGZkBHxb35u02dUQ0LsKNrY0XEQIIOIpjCx6Z
	 /DTTjvkDirADNWQrFJF9mvc2JeIkUHda35tl2iQE6lRAKWH7VIxvRQx2AUNBWVBIjfljM
	 n/M3RZ5ctuSeSYX1aFd9thgrCBSCcivSaXtxGMde0NPZqRJRtijVrVka+3+JGFQLry8YZ
	 FX8FZicEg8Op7yDmhJ/IMiM/f8bvQboJ76H7tOmLtwPbO1ViFISIH+ji0IRbBEXPbFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xso+Yr2O;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4007606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 03:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4007606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xso+Yr2O
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso3575531a12.2
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 19:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798775782; x=1799380582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EXaAVDF34+j/WQDKzcwPhEHbClFr1vusC3heS/1fqUg=;
        b=Xso+Yr2OoHP051NMGDdqhRNloK0NpPsGxlTXuwGEnEKEISlp8gHseqKSHZ6G/XjhqP
         AayW7blKlVz/fCC+1WsriEGp/2EThWQJJEqnGGM20mnZSmsRuw9dPUEuO29so0E7JnQP
         1itCHJdrCO4CS1K+bO3/mpVM+6unV0q4yZiNi4nwLzw/ifLBs31WouTSPpddEscI5IHA
         0UEOIHW0v72cJq1tR+XlD6Sx/z6F6DrE5RTdJM6c66mkPxyd30BXmJq/kVLO6qUBhqt4
         FytUSJWg3TqotAaD8l5DWrTKbsrCvTrGPAD9J+jyoJ69QOlul/akscchL1+Ath+zJtLM
         gVHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775782; x=1799380582;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EXaAVDF34+j/WQDKzcwPhEHbClFr1vusC3heS/1fqUg=;
        b=UskgWX1HGS4NY7j+PziCcSgnniQGFD1HeNboMG9DQNdJVLc37kjLQQS8YR95mj9Esy
         mLb7L1MbX7ogQhRWgxvPQWiFGzG2fxWo0/lheTvYUg8tmEtN1QAH+dZVMq+CQqmAJVQ0
         4NtdB7hyTdkQyuK0iELziDmBagkcwuZYAStc1W62sPSMyELxA1PT0R8XQQzH1Z+KKIzQ
         6nvljX3fUv1t2w2usATO9B74+KQZqDXDYj6RGUrS5K4ijjsEYIbuUSJrjjihOqUW71Gt
         bBlOjq77i51qNbsUQdTBiaX5BEl3DYV8PzA6nyUGB5x1yi/mOmFfmF6r/gIp4C79S4O4
         sj6A==
X-Forwarded-Encrypted: i=1; AL+hErE8VfQ3jtE/8aUd2CdRS/oexfh0eUxVuYnzqFE4FmMo2xris6KUpaGHtL2reVMaBUhHrA4N4EuklpXgWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEycSxKC+E/8pfeSLhfYpuhBuTu6TYu5UUJOsY1VQHK962xpiGe
	BiU6mQoY2PATb4UOwBasks4Nw8Sd9Dhm5zlNIGMAjC3Xx0J22GDjyJ6s
X-Gm-Gg: AZFdTZdS6+mAssBMKqnsyHkznu3m8/mmqmMkpuLtRYrKub8X6UBFq0+UVXvBF8859/9
	p+fLlzZ3TJ3xtAKu61UnmSPg/MvqI4xek9BnyNy9ekk/+StOTkX/cWhS5v/49QWN5Rcw63iP4Zt
	ISwV7xfu7m2dci1DAe3S5WcsuGOnW7YdbufX1PP9MBN33TQ0CYSTP+SwicqTYLP6pk8JmHHKYvl
	nnv+xHsYCxF8Iqz0ioIdfoDgZAgc46Om31OlCwklQuJzRRNTx11fwzeleIkfUlceJ7BPJCQh3kV
	80iBastJJg3kTpkBctV7qEMmAM6wZ/TMiavuGFiQkSaxav+FfRMF3RjY1I6TtvBAO58FQHJndRP
	hqqdS2sIn6+XvJ4oSSWDE9ML3S+1NlQHj6S9m7Rae/6aAuGNb+i4OI6e+uGZdOFQQMfVfMjSbp2
	1XTuHMR4gBDRRe3gzsOFPurjc2A0sDeRok8uq4mPj8MvsFg3+oJMAMkR1AL37QyMZpmbghpv/rU
	Vzh+3+YP2K28WsULejOMdcKznoHwHaNuYs8dVa+VAurwmmjxW/XmZwLPxEXBnF+y4vpKEfhNBD3
	7TeYh1hBKjSP+Ln2ZSUjPuI+o48wkT6cC5EMwc+3DWqck8hH06GmMbgjdM1VSbsiIY+ksiPA3wq
	0gJVXPt0nkwcrBpQhYJKHHcXDHWF1iPb6QI/ZKO1TR0cXDbRD47dR39FB9n9CC88=
X-Received: by 2002:a05:6a21:8201:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-430dd41af8amr28874837637.43.1798775781756;
        Thu, 31 Dec 2026 19:56:21 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8-d504-77eb-9968-ab9.ip6.aussiebb.net. [2403:580b:35b2:8:d504:77eb:9968:ab9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm951355a12.29.2026.12.31.19.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:56:21 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Shan Rizvi <shan@rizvi.nu>,
	Michael Coppola <m18coppola@gmail.com>
Cc: Niranjan H Y <niranjan.hy@ti.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	jml <jml@carbonforge.ai>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ASoC: tas2783-sdw: read the speaker ID of HP laptops
Date: Fri,  1 Jan 2027 13:55:32 +1000
Message-ID: <20270101035532.82702-3-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101035532.82702-1-kelvmod@gmail.com>
References: <20270101035532.82702-1-kelvmod@gmail.com>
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

linux-firmware names the TAS2783 files of eleven HP boards
SSID-SPKID-LINK-0xUID.bin. The driver builds such a name when the BIOS
has a SPEAKER_ID EFI variable, but HP calls it HPSpeakerID, under
another GUID, and stores one ASCII digit. cs-amp-lib already reads it
for Cirrus amps.

Without the ID the driver asks for SSID-LINK-0xUID.bin, which
linux-firmware does not have for these boards. Michael Coppola reported
this for the 8EA4 and asked whether to read HPSpeakerID. Shan Rizvi saw
the same on the 8EA2 and proposed to read it next to SPEAKER_ID.

Do that when there is no SPEAKER_ID. An HP OmniBook X Flip 14-kc0xxx
(board 8EA1) has '1' there, which selects 8EA1-1-0-0x9.bin and
8EA1-1-0-0xC.bin. The calibrated R0 of its two speakers is 7.64 and 7.68
ohm. Those files preset 7.25 ohm, the 8EA1-0-* ones 6.62 ohm.

Found and written with Claude Code.

Fixes: 9d28c97118d8 ("ASoC: tas2783-sdw: use the BIOS speaker ID in the firmware name")
Reported-by: Michael Coppola <m18coppola@gmail.com>
Closes: https://lore.kernel.org/r/CANWVVqiK1i8aduXKxEihCUNhNgw=OsPEP1MNAzpRpKhvgqa7og@mail.gmail.com
Link: https://bugzilla.kernel.org/show_bug.cgi?id=222079
Suggested-by: Shan Rizvi <shan@rizvi.nu>
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 sound/soc/codecs/tas2783-sdw.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index 1769e06..5bd04fa 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -15,6 +15,7 @@
 #include <linux/cleanup.h>
 #include <linux/unaligned.h>
 #include <linux/crc32.h>
+#include <linux/ctype.h>
 #include <linux/efi.h>
 #include <linux/err.h>
 #include <linux/firmware.h>
@@ -50,6 +51,8 @@
 				      0x30, 0xe8, 0x2a, 0xcf, 0xb8, 0xd8, 0x93)
 #define TAS2783_SPKID_GUID EFI_GUID(0xaa61eaaf, 0x6e83, 0x7523, 0xb0, \
 				    0xd0, 0x7d, 0xf7, 0x4b, 0xb2, 0x4a, 0x81)
+#define TAS2783_HP_SPKID_GUID EFI_GUID(0xc49593a4, 0xd099, 0x419b, 0xa2, \
+				       0xc3, 0x67, 0xe9, 0x80, 0xe6, 0x1d, 0x1e)
 
 static const u32 tas2783_cali_reg[] = {
 	TAS2783_CAL_R0,
@@ -1195,16 +1198,26 @@ static const struct dev_pm_ops tas2783_sdca_pm = {
 static int tas2783_get_spk_id(u32 *spk_id)
 {
 	efi_guid_t guid = TAS2783_SPKID_GUID;
+	efi_guid_t hp_guid = TAS2783_HP_SPKID_GUID;
 	unsigned long size = sizeof(*spk_id);
 	efi_status_t status;
+	u8 hp_id;
 
 	if (!efi_rt_services_supported(EFI_RT_SUPPORTED_GET_VARIABLE))
 		return -ENOENT;
 
 	status = efi.get_variable(L"SPEAKER_ID", &guid, NULL, &size, spk_id);
-	if (status != EFI_SUCCESS || size != sizeof(*spk_id))
+	if (status == EFI_SUCCESS && size == sizeof(*spk_id))
+		return 0;
+
+	/* HP stores a single ASCII digit */
+	size = sizeof(hp_id);
+	status = efi.get_variable(L"HPSpeakerID", &hp_guid, NULL, &size, &hp_id);
+	if (status != EFI_SUCCESS || size != sizeof(hp_id) || !isdigit(hp_id))
 		return -ENOENT;
 
+	*spk_id = hp_id - '0';
+
 	return 0;
 }
 #endif
-- 
2.55.0

