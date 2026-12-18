Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573158;
	b=XoalzQ7noWdu52XNzMgruR+2jB2IdaUJ8yhXeyyLZrFXoa1Zy5cKX17DUcWf78bOTTPz
	 7nFM2ZfrXxQ4f2NV6R1dzccSCtS5FIKz1/O1r4mE93VveBhEQ3tCMgdUal0YZ/d9PpWpZ
	 1aURKSqxcuFmKCVl4b26c2PkL34f9jyiohtnaieh4Kwc5j4JVWTZAsf9duLo6Jw397wyg
	 /024XyGF6+AOthKU/MnDowgHfS1l5JBq9dwZoAHNKSdf7LEp74LsYp2/7jL/o97xr4Q6I
	 UaVcBQjq1Rp3HTNTCFtmeoQ0GddZCQ/rYC3O0Kwxd/fi8HmunSX0aAXQYoJuiQQGmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
	b=4FnUOFFzKlSzCve9hDY9s8IY/VddFiG7pSL1RGDGYL2pl0+5RfOS9BVS51ZVqCbnRXJe
	 VTHystu6TDhKRlYgK8SBiDrwJs686TEL+w/wrF521z8BcV39Q2qnd4W+WT92SWNAt+VA4
	 BiG/dUJI3GcifWWEe1eMx4nLKoE2QKiRX+B/8a4j2eANcf6yNm7IC4IEOM3lhyZZnI9xo
	 zyeZTuzU1ZjQYXUo8J18Fl4aRkywp1uK3pMcxt6d6xGV0ut+pHHdwKIx8dHuI8P86g7VQ
	 SbQncSvcN5ie2himRfjmSlz7X9V5hw3bJxigPthlqdsIMmChO1qiAT32Tls0LuN8VuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCC1606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 05:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCC1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso822508a12.2
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 21:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797573157; x=1798177957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=ghvSKsttU2PZRFp0dK8EyBXUtOvpRBgZIvUJ1BIEp4xffUE8a9wKMETZlIfRoDOlCT
         WTJMZSnicq6lvjFNgWaf9JnQwbMaqaQaV0/+5xR0NyCkp9jxvio6bczgxopYwxoZm+xg
         BeKxdfJq4YYY3EWx4MVF4FvDlrcRSGTjHubt7YnnbBd6Re+dB/iAFsJKXTvOkUlZOQyZ
         YQhObOsUhrOWdgP9ZIFY4dpbtfZFsEJSh6vpc7Rdf4dlQrzH40dwRMwFxEyglZL0x2AN
         dOF96fsty8X0mOYSbnKDvmMaRbGa9jgRquviZRhCCdc5Dt2EQK4jDpICTGr3EWouL3CV
         aL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573157; x=1798177957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=0Ni/Jd4AQtl5mUCHevEb8Kor19nso8VIr89veXN0Hpl4cNQydrAy32fqnxlWphALea
         2udJLdMaTat4nhQ0haN7YwU366gpX3Wbcnd+9PFBCHRsP3aa871ftA4SLqo5gOdQuNPS
         HMDCaimDRunEwckZ4DDrRIdPTMhbgzbT7am+62P6pGBH3GcdqfsamLFtcr2QGgpBZ8SL
         jfxXaOr96eOle7SSWVMEFK7G+sfeuxg4g661MbtNzLtoW+S3aKr6Pn0cnE0KWKbW5Zjb
         lZ71NqlfQzSdfnL+RYMjmx1q22Yzzh6ii2P5G5m9+HVXxtWHWPImt9mnYl/MVSxn6pbC
         i2nw==
X-Forwarded-Encrypted: i=1; AL+hErHcjAL7nVoGIFlHMm3SnS8p4snEwR58gWy/2YGAH5RCnF6a40G/d7FLywtWj+vtpXHWZiufStWhMCtHsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMxAslmrGQ+KABxV1ZaJ07z9VpxuXRYefkMvhHeJQJ/sjvf7U1
	Sn3c9dpAHN4dgts5kUDR1NM7j00v9vVRsekold5rWRqYjPDGlP8wbIzL
X-Gm-Gg: AZFdTZfABQn3Yh2HNJNpakJVClPP65VxM6/j69F0ihqpymGEO1VfQy6a5AQoQkx9h0r
	q2wOK7NRu/W0eRrkRucKyO22nNNvmtcO/7kI9EhwQxDmq0JEbwolBoSrd+CaCGejSDRiv8VSIjA
	UWhTo/0Eyal3liDGi2crHsoqVZLcBdK5AoxEw5xsFoETwBcwgIfETxb60wPNYb5IvApJuLlfPxu
	YVrQmyztJnbn92WYvtyxBIb2kPafn/jJr1r7V2uUeTxYxDHMNwvabkpfmD+rKLEUGmnmJc37jRb
	MCdERg17rUshMyWwS/b14Nn1/ZD+th8kHu+/70yVyJGor2y4TJMBpP/0lxMyr55Dsu/9umqZ/BF
	yROc/KGaS/OXhCA0xoch/8gCjDmlpajpeg7nOIvosvKRD5AHf2M+/XZTQspKMxDtBWrh65jpk3Q
	rewkQ0rQhckMyIjLvCxdqUm5p0Y4/fcdr1KjKYI7318jCtzB4fKCZYkVuhrXqU6mITwNGEi4L6T
	7UdXphYBBXoZL1qMPdyjO00LNzc1DAln+VpDyRDUDBHdn4m9RmHw5kMuXMmBrLQn+7V9emkI9h2
	tkybp7VJm0DDm6F0rI0aUvvflkP6F9fBqAxb4gU/BdRS2uYaCEKxzDQ/HUQ=
X-Received: by 2002:a17:90b:4490:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b9701cd593mr3187467a91.8.1797573156689;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm23032889a91.9.2026.12.17.21.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Fri, 18 Dec 2026 13:52:28 +0800
Message-Id: <20261218055228.47195-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wcd_mbhc_deinit() holds mbhc->lock across
cancel_work_sync(&mbhc->mbhc_plug_detect_work), while the work callback
mbhc_plug_detect_fn() unconditionally acquires mbhc->lock, causing a
deadlock whenever plug-detection work is running during teardown.

All MBHC interrupts have already been freed via free_irq() prior to this
point, so the interrupt handler can no longer schedule
mbhc_plug_detect_work. Cancel mbhc_plug_detect_work before acquiring
mbhc->lock (and before cancelling correct_plug_swch, which
mbhc_plug_detect_fn() can schedule).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 111111111111..222222222222 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_cancel_hs_detect_plug(mbhc,	&mbhc->correct_plug_swch);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1

