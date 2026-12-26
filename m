Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305453;
	b=re5KQr6rXNuQpcRqTeNwH7VjagXr+BSL7gs/aDgPwFLHBy/6rSdTheocYufvo6OM9St7
	 nbwtdkNSSN/j2du6mORc9wmGvj0gQEWNRr+QDyPv8CbhXBtqGqE1aU/fgZuXLvQCjTeLp
	 OgubybCfxle8XeFavwGS7je7fZLQgKIHlWdb8j6TcDlDjnUelf22Bi8KEulAjyXHK/oyN
	 bDxQW6vaRpvQ5yJMzhP5dx9OOOwu7YzFNHtcg8iKXXX1lDzGgnWqvMoj9dCR5Znl/DT6e
	 HM54JXWZx6OtbwnESLIdiEjjyW6FEB1AnAlHhkKHys62amIvVBgb92JIeQdGJdWlxZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Ohm3n5lYOQurFESPI30+JCZ6wI1mmoI5+7BKWoZNWE=;
	b=jhL6dPpZVuWXwGk9J41laiXYTLsHuTn/YI7emDslLNxULP/VRsy+1Ws/14xmPP2Wm8Lv
	 QMF9bFlO6olhbQT5Qb56LEhhbIkTTTpA55ItHdtNwriTL58R7fxIFWJL/0CezBOoRC/Cd
	 AX/0TEuO9YZhYXcLFEaX942zY4Qc5zWsNtSYTtrHDarYNhirvQVlTW5S/wZq8okyhkgUO
	 crAs3Kuhi9ZcgtSA1DbsnwsR8sMKu/P1WYSgiymGYCOEgFgBQ5GVRqM+B0RRYhUVioeA3
	 wGzz2xlZgdv/nIXcc9xai9vOwNcieuZNMHT3ugYMLxiNfEtpdEW3e5WqJh32mXlNyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVcmKAK1;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3132D606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3132D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVcmKAK1
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso40973165e9.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305452; x=1798910252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Ohm3n5lYOQurFESPI30+JCZ6wI1mmoI5+7BKWoZNWE=;
        b=gVcmKAK1+TBIiaOFON68Ud8sEZD2qZV3XIcdupqwqEPSXaXSHFm8x7YncRm9XSDmYC
         TOZU6Grym34OaRseBaK4w8PRXCY3xW6qZl5rUQzBo5qpV3Oq8QWu6/vGGCtb9oQoCRNV
         Cm/VN7F+nIgeCWj6OfQrB26dwrEHcnC7I1q99zik1JVeLUw6VIFjcSDzirz7JceVS0PZ
         hLtUeDk9rCSZ2Wiv0+q8B1+RWLRzSoOdqGRniF6gd+AMDh3sdQC5JxcygbN7RiRwDx6x
         5t1nloOCHEAjm5GmOfcyExs+OtV6aEVIOMmHKkZ9deWj3uGCbCUzfDJwATmuGj5Fqndm
         LyQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305452; x=1798910252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Ohm3n5lYOQurFESPI30+JCZ6wI1mmoI5+7BKWoZNWE=;
        b=IkxLlbLHuayPb+7G73GmH7J5wux/O/l+CqLTGy+Vw8hlLVWG4Sb40M8WSpDYDtcV+2
         NNT/HgfVZvJtuYDg1xiT5jadGEhEgaW3GRRl46vmFmnOM6FlsSGZ6KRCJyDSBWPpGqxL
         98R4bNNdNgWCwW/UesXXHoOo7kJmcbzYSOmYJY/t7CoJQ4DA2vdRgcDCdO9oFwrfSLEj
         iIl8pz3uV1HI3BH+uovMLrbaTOG7eWtWDC+RrIismdjSQRhzWe+yzSwZjM8VC5PRAH89
         tgJnxSqh57YrLjIL+tvGP3jOjS/rnU0sezb/sRsJ2jPlDxMHoYRfCcl1ZXh1WCEUuxBc
         e8PA==
X-Forwarded-Encrypted: i=1; AL+hErH3RsOB29A/91Nev+sC/bSHluQv5zHD8gbpbCQXFTcJJMxbVW5hH8Akrp09O4MWgiYik6p/phxQZu3+cQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnn0G9KRwNDqDyCoxwJqxRTnodnKpEABoUeGVj2tWAOIGv6GM8
	wy2SdALaySkHm2akMgGr5lIQGttFIJyK/OC2UXqD4SeQMmbuoFrU++4l
X-Gm-Gg: AZFdTZeVR3/ORNzpoUHSjFETS7XG2EB6Q1KeBQ5V+WDXctnDv+P5qiASlYJfMqa9Ghd
	Wls5Au4pWlg0HmQsRDT0OZZ1VM9PR4UZthkUiPVxY58UNhKyPBnoP9/QwmXc6Ev56YJ/Y/Q2k6V
	mAbAQNE6ZwPE7hy6wTxDMaNo+ug2HkDVrBvmrdzsmkNFgJBprxIFCkbRc898Z1gt8Ty441NI/mW
	rcFMOhR1ZMY/CbcB0+ZF0mcijzDDtOiQaxEgs0+veBs19tCfOA79aUn56oR+M8A4Vdzj7EFaNlA
	MoiTn4bXdGAZp/iThmwCo78slvqex3uiROlNXit326xOzCXf2dHGfIMrcmQRIF16mimExUYtAs0
	PK7V7Dl1kDBPmuoNGfUYsCDIlKFsXO+qA7sK8Kp8zCu5EHUy9caK66onj2snk7HLxkE77tnJKNf
	1eOXrfavcqDLOuoCD1zUSRrlQcXUX4SQo1SnuWWxHxFapY3k/GvCJk/iNBcT7ChTFvuBmTzGEnN
	vFt1MhbyLNFb5bKccEZ590ZdtGGS4F5WHFmsJX9sPOAOxcII3IUzbcmarwaVXjXjr+a7ByxWDsC
	SKHfarECG0TJCep24I/cJLNkh8shvvVXEQG7xDqymTHrh/KsAvoruXtzkqcKzkBO+jz4ZOFuq6z
	w8c/uRKE5kz9n8qZQ88Dbm/kQhYIumDlVdg==
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr233510035e9.25.1798305451591;
        Sat, 26 Dec 2026 09:17:31 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:31 -0800 (PST)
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
Subject: [PATCH v17 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 18:17:10 +0100
Message-ID: <20261226171717.1271512-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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
index 0d41e7b8e790b54eb93caa1490b811bdd94036a4..04a7d4fea87ac605bea0365fa38fa3107f640058 100644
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
 
