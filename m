Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286709;
	b=WqyRCzyhqT2AVKXaRUvBeG3ZqCeQsffyGbdU/jVbrqGxGsmWPgo5OCBE3vUgHwvbLyBV
	 T5flFns5JK1Owf4NL5+4wi0SFoddzwjpwnMN2d+u8FRFgWGYRVftMkolGz3tKVIJSB2nW
	 DXtvLA3kpzLs/5MqKvlnH1qfsoZtkIEYFm1s8O/Ig0O0XnF8TaF6uDS9gazUZkcr2uYd5
	 MYO1yvlrXCI6QyHDOLi0e1OTJQ7GdkajR3VnuXp5PAEdS5+oiA4kleHNcBJbF5TcnEnzH
	 UNrMYKFLC8dI5x2D7Xu045PyvB3DZYxzAz1sRtKjCZ1bl9atVp4NdjOxY/h1syxBMOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
	b=T4dUVQViyE7fahhn3sns5/K5U/DvZRom/bODySjNVudgE5uUMSNNE6AI4NIbbAhW964h
	 OdsDF5DikT+KZPXPyyo/5GBJwFZcoLr2ZI78VBt+6P9QXqEAfJqpaekmmPE7qbLLzDE2V
	 3PDDPhnjq8cjO1zlTmSe/Ntl81z1ze8q5FYpllqvuvTOhawwuVGoLPWb7cFGeoEAFfvvv
	 ja/Eptsk/R+RZWCUqV3IiRKPTT7Zb46Rrn6aOn7p+RU3RJxZWM3kpt2q71sNYZKNMPCzc
	 T/7HxViqlDRE3rXf49ygV8J6sdBrYgAhd3MBelh6Cawmu0xJpQHKWhsvFwwaRFOQj9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAuKExiv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A12606A324
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A12606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAuKExiv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so37638475e9.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 04:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286707; x=1798891507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=RAuKExivfXm0I15/LgwWqKHnI+jvSx2StgXz98S8/fPjjbHyRTXst5LJ5b7FqzQPyg
         BLDlEJECsTgMNuVxYNolk2B7sWenkdnb7UntppKVyyiSGGbW7JDXUCHcBBRA2Dq++fbZ
         U7fpsQVoBH7JCCLGkGETVdNNUsyK3nGTCUqkm5KGqvBU0hwhCHoM8sbknTowVS3VUBwI
         K4BySyDqgNK//WJMPNxMob6TTzz6qci7oKeUVnl/i4SeNb1JN9g4uzwApCPeJbvkgBaJ
         Q50GwyVb/I+JFdG071ksxgq2mCCSOpyXwfcyN5OsxQBIPpyBux+GoW934H245B+cdiOb
         mLdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286707; x=1798891507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=esRYozO2jgCu9TqGlwq0MhgNcITEoddzS1GSvexFbnBr0v0PT01XjQNSMgpZMin6kX
         eDRBbku6rXXpAguVCTBQ16W+vDlisozie0nfHvLb5QQG9DyadVqXtbT6J+MdvdGksxDA
         fpJBaa/G3LuZZjwOW7WtgcfGvgYKgdKmngVtoE3SDg0azS9lg85VBoHP3/N3MbFcoFkz
         J9g/zjtTaAh6rpfhSgAQ+qLbMhJPeTSlrrZyutG/Z3S3tMa8S04Aq5/l0SxOXGpzefTF
         hcaff5wU1u3FmEF4c+Ym37W9xdhfXgXn66M2gI1/G94iyq3+69Aua7UEROlH13FThIiD
         N/lw==
X-Forwarded-Encrypted: i=1; AL+hErGfWevRP540emrU41RH6DdhDyM83alhOj46HGbvfGZ87F3Enqnyszcnc8+UM9Ivd65Yn69BM6Pf6jPSKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEoINnU1gVGFZpFfAbfm1mf35NPiZ3EibnEusMMvglltvcEpt7u
	SZTb8tXHBYkKRGzfLhLDlxqO3Gz+YG3qvXjbVwmb4ZViDgh9I0rcHP7i
X-Gm-Gg: AZFdTZevX0XEXhPR+G2G5iTK4jiCLgzLAr9z7lP/kmfv7xCe6iDIjkahfybo7BxdZh4
	M1XZA8ob9sTBlz/qGplYxkCNfVATRJ6pWE56J6wQqGJEqdJuuMXLDHJixTXUtIeueCjDWXdqC4y
	W4/mA5f4miAH+zW4iZERcXiYj1gVSfrFNxAEZCRod1cEsxJSsm5RInqpo5JeH+sjlJwgs8NreiL
	O6NbFgsEyWJ9EG+7J2+C1XhKRenmDORRUKWiwtmlhXanIvABOObQo9/VfJodGIfTb1BTDNdF6h0
	aGJo4Hz6hq3ZkRYL/nKsmkO20tjjtdVTPLcQkiuWyQ8YUNYLukTTpJEoekq2Y8NCax+31rb/Zq1
	XmqfBIs3R4TNYxPiqZMyToVg4jAJ5qk+uwfcWqIJ8hPVY2aA5BMMrWgKE5VMbOudaw2cEkLXI3H
	AGwVT+Put/4XArGCILGQmJ6Lf0Lxina9UF5PtF/gNDgKDrjd4Y8uS7IpKRJsJCTuP1nBNGuMssU
	dAl5l7IKio2/TAVE8W6KUJO8vpmI7r9rjMvAgXON07KVD0DfxcW4tToS7aOY23QNVF5jDAQoZio
	tniY8g5MKU3Ub+b47i+v2j6qR6UzUFHnjtAGk89Ofhq3NZMwQdKv1ypvuczBpf/oCapRMh8ieta
	4QDgIxfb8KG2h6FYAPSDEjGhH0qxh2+PiWA==
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr209560395e9.22.1798286706919;
        Sat, 26 Dec 2026 04:05:06 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:05:06 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v14 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 13:04:03 +0100
Message-ID: <20261226120410.773986-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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

Removal clears KP_ENABLE. If a replacement is detected before
the interrupt is serviced, both accessories can have microphones.
Checking microphone presence alone then leaves detection disabled.

Check the volatile enable bit on repeated microphone detection.
Keep held buttons on an unchanged headset. When restoring detection,
clear the old button state and discard pending key bits that may
belong to the previous headset. Use the same recovery path for
failed enable reads and writes as for accessory read errors.

On a Yoga Book YB1-X91L with additional bias handling, a swap in
s2idle left accessory status at 0x0a and KP_ENABLE clear. The
stale key and I/O error cases were exercised in software.

Sashiko flagged the pending key latch after a swap. OpenAI Codex
assisted with the code, regression tests and commit message.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 7567182846a1ae30f08fe684988eac29c44de3dc..ec1ee8699723cce7666d8ab4e33bff049f8a7e49 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -347,10 +347,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
 {
 	bool plugged = acc & JACK_INSERTED;
 	bool mic = plugged && (acc & EITHER_MIC_MASK);
+	unsigned int setting;
 	int ret;
 
-	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED)
-		return 1;
+	if (mic && ts->mic_present && ts->phase == TS3A227E_ARMED) {
+		/* Removal clears KP_ENABLE even for a four-pole to four-pole swap. */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 1;
+	}
 
 	ret = ts3a227e_disable_keys(ts);
 
