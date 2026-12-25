Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161437;
	b=KO3S+RFkt91qyXpLVDF1Wht3P5WtHPnQMBoluVvm6/vAVYtr0RF3MTJsva8j9RUHe07M
	 fAA9lTyaHzKyFxl0/q1D0qw28np5rdJq629pQV1oo7Y3cWnvUnm2gCISvQBqaA3gS6qcE
	 bod/hli+5qAugv3G+BlXRpMebhEN+TZJvnqMdwItQvxtkmtW2MTWS/FNUl3lW6922fFlG
	 9UFtQVlbudGpzAwFE72YU/1lo2KfvHUGEOKi6rmrP7ii+z5jUVGIvOOlIrD1i7TonpQ4m
	 L2Nuf0YaVnpu6pkzqo6qKZUiNeedJBGvpygI9Y3N1u4dgtu5ls1VyevKcytHVaBVDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WVhuewXx5NqzlTPL1GGB5U8ixBdbx5hjx6rM8HoVqZo=;
	b=1fGCAGH2MA1neF1bP0LG5p1DENy+1JW0yEQ2us7vQMs2QZrSpW6ynr/ZojdwFKxoRdIp
	 hlVZP8woH4JXync+KrJv5kPyRCQE/Gp38eKWCdP9T78tMhzGPRJu/6GJWE7cc7EyTJERQ
	 7mbx1ILHqrv+abZSPaao3E4l3An30prk8WlzKrU+Lo0W6E1CbQiZjnNJDHZbUGtDgdY8C
	 ql1vF4649xPNlp0uxbDdJQBk9OjZOta9mExFB2ab0YtEhaw2/32P9E9fn2uNVjQxr5g7K
	 +9/JRiuobqqCErigcFCWfZFKj22qnOwO7M5NsAKZJKLgZvN7nc+aMDKkjLpKzPwdwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iILBk28b;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAE4606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FAE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iILBk28b
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22786805e9.0
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 17:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798161436; x=1798766236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVhuewXx5NqzlTPL1GGB5U8ixBdbx5hjx6rM8HoVqZo=;
        b=iILBk28b3dadwdUmCbi3B5ybKWdbLBt9JkGGfXJSSj7sABf+UWQjOpFDEVCcegue2z
         De8bFn3OshqDcHJBzs1UjRnoTKNDFIr1a7BDSoffOPlPHq70oAw1JyKQ6wW6+UV5HyW6
         1gLdpjCoK4K9Iqqqoe4hQrRb4XlCeSar40bovv6jeoDTj1z8ehF58OUlGYRFnTrnG5wT
         yZ1xWjkAGTxm9pLJD7hH74TBW63ImpUqACIQ1EVw8nXA5n98C7Rt41m3/OBElA7OyXsb
         PmGCs5jCLoHtNtqPU4yyhUoQH39p3vtAzsYlc9OKDaF+FWydb2MizUCMbqi355VS/fsX
         oB9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798161436; x=1798766236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVhuewXx5NqzlTPL1GGB5U8ixBdbx5hjx6rM8HoVqZo=;
        b=1sY+qUtwL56c06RLbWaxJChDA3aMx8I/+BHtS9QKY+2QrImf+/IFby8LAbyzhZyKZn
         T6MktsCpuAKivQH0q5jjMEoNnjN0NfLOAAK2gMZc24DiV8jR/mudwRYFXRHV9fcfLJOF
         UNDt9ZsrVMFTpsQWCWUO0dbb8aaX1RLdJyJ3HWnRRRyCW2PNzNFwDJqe6mxyvUgRcjgt
         oOQ6GXO1tFxiQqDOSNHHm/VHd5XLKRFS2aE8vm820qQVw2ZgaSICNlxlfy6x3wYTDbuv
         dwBwC8msJgfXR1NYW5CMeaH3ErutD4vxxBkQpFvHAE995b8cQe57a71z8gjhcw6AQ6xs
         vAAQ==
X-Forwarded-Encrypted: i=1; AL+hErFld0qybUsjDIiN7bT211EuLToKAE66oxnzcz4kzTRuqjoCeuhq76xQuhvxlSQnxWkXSi7yehj63E4QSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEogDJl70c1HUoepiHvpAwRCKxQpvqZDFb4MyuHdPfOKYkqiYz
	AU3PTuygNNQ9ldqLCqCTibIdneBwAanpV42QOLkRUJfBpIR91a1p+Bie
X-Gm-Gg: AZFdTZe/xNVd6KllTsNOsePpkM0stWnbeSzWfsY3WvTkxeG13X8AEYzCixvQu/i9wXG
	csGxkuSaa3vSyEJSFercKtfS94IRvilzSNT5w9ONKvQhrpD1VLIO1V7p6VUdE/XMzLa5QqVEhD2
	9fFxRFOYR+1A9Hx0uhwcwRgLatpnmdEuLpfKzElyf6GTU/pIh1fgX4WsQw/k2fBODY9RPsv/nt/
	RdY7Ag2fgMuQTgvRPh2tda9ilUfxFVOLAZC2A2CndYkCQKuGZZHe5HOLs6nVMwaKhm36bEASKk2
	LzmtBciGSpbEnqGjbzMWA4vUgogY+Qtwl6C2ZNscONtN9bVyHFmFSg3Ev//nPvHF+J4MgYShltP
	XEAjm1vbg2jrlbXGQLjen0/Vq0ZRDXCDscBulTaLbJ7hqWwWeLD77Q7llSGlQcsiBy0S2E8bZJa
	fHOBcblLwQRxj4VkS6dxXaUCG9rP8AoGDnfyBkk8CO5vgnqQ3UD6l7nWpk2PlcnAexPnRoVDZmu
	lp8yzR6qwNqX7EgQwZhKtm1eFEOz6RwFkaX99MLhUY8KWGtPJZFOWCzcAh5Mj/gOVHi3/oSTJqx
	CtAESM/hTZOfmVSsLDeAAgZIssfKM8RWTENLhb7Fx7xfqvA9B9aSpBCUdaxg2MWUzndBJjqTeBh
	I35OrBu6HBeuuskEFPg09PqaEAw79GQ0BFVI=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr179987555e9.12.1798161435598;
        Thu, 24 Dec 2026 17:17:15 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm9005009f8f.2.2026.12.24.17.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:17:15 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: lgirdwood@gmail.com,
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
Subject: [PATCH v7 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 02:16:53 +0100
Message-ID: <20261225011659.702203-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
References: <20261225011659.702203-1-mauriziocasciano7@gmail.com>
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
index c8966b523c195..e2f50a137a31b 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -302,10 +302,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 	if (ret)
