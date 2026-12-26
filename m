Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244044;
	b=eOaIo5L94W6HZONDtKTMj0gEGbOxZ8bMNsi1/W2qnzkfLFHuVDLFoSf7jCaQBsyVDpJt
	 qH9VnY0EGmcF7rhYzUzmNjKSuxjZVFIJWIuu4wXISyNLKjNEmKptNEUkrKtBTlozK7Wtu
	 HgDj275uyk7oDIEtM0EeOTmIBWujLveULZy3BXnc8Fx6c+CowHEUTNexyx++7fRYT54Y4
	 TncOotXutUgASs3DuHGJgjU9notau96SdqKYFHhxlja6uGbWSpWmpyy+32JoNZmtEO+JG
	 4QoYBvMt9D9BDBIvFtajI6YKKRRDJw8EyjHPqCSd08cU8/nhfRhHPb7ww5AfiR0Ximg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uMhIjyi0hJiOlIXlNM9ANhN9YFkSueymui7w22p6TLQ=;
	b=PhIYE1L5gspsV2XRNsWYM+lStVEvaZWPZIv+c3rdS0l7vt440Gk9RAOIbZQy0XA/f0BK
	 YpNBv7dlXGTOW4xvfQSN3zUAcqndVQynv5rNSotlOl1gNGVJu3T5OAnn8jk7qcyfLIWl9
	 pQPWYlic0dkjuhrLzy9R3OY334TvUpCrVVn6NkxmtuWJauAx05LrMM54D9OXL/1IQMPG9
	 vkio3nCsTLnAIN87qG0v3al+aj/1FLxS4QPn15peITgKl8tdrbKdmRI7PDV4/1wV8iA/V
	 Kw7huTt6g+4rtRUfODns86uGjBmuQRQKDlQutUN9gWs1Y8AZ+BBwfmaffJ8YyS7Mr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMZoCNSS;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F285606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 00:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F285606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMZoCNSS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1440242f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 16:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244043; x=1798848843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uMhIjyi0hJiOlIXlNM9ANhN9YFkSueymui7w22p6TLQ=;
        b=eMZoCNSSZXarIm+Xp2d2Eobt2J5UaRbQObRNX+7MB+/lGjgNon5ru+bf3MHozovrRu
         zV7Yf/Sy/3kO0T9U/3q8SvPWF6mbDEe4I3MMRcisZiBqrkeGqhLiVHtaJiQdSbvfj9Eg
         cF5p0vRWRpIuLl05ruworIwtuPHHXk33tJGASuBLaXSiFpY7a5ANoG2QMqYU5LnLH8Lw
         xDhbboNZOzWyq/p+/gRaFZD9CEy5EycjgBLj3+QYonxBrZploj4yVOfRYs2gv3EVnuds
         I0TO61893VuEqE/Z0nfGCo4F+zy+0T6GfOcuxmN+P1ZkYYdYiqDBUI0FbYeyaETkvUlJ
         epZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244043; x=1798848843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uMhIjyi0hJiOlIXlNM9ANhN9YFkSueymui7w22p6TLQ=;
        b=vZTbZ9ItMzy+hv9/0Juzw9bUozYgI/p94axI3MCU38U4Edr9C1XX+FFY0Zkgl1HPPV
         hMmR+YfP5NC5+OQcA6jaNLrGGd+vb+WFv8UBggwHb3wtPdrFVZCLjbi3ArfbxbHwS7pP
         B1auvNC7FLC+dstYpBulo7CYx419Y3utsr/5ecKyTadFmHX9ckakXrro8e0UBc7gGQj6
         A+Crhqm2U6BZPxk2YtbnFIx8u/UYzkcrYs0bvqk53ZvzJJ66xA5gRj2CRD91FIuFmZ5h
         itUMLixr6TjCsN8MnBL5op2n4Gk+Vl8TwufaHvuG8nQEKua60ty5jicFVNFGA6NHMP7h
         J6Mw==
X-Forwarded-Encrypted: i=1; AL+hErEkHg4KJLxR1Ro5g06AkgjLQeg1ovL7DkLv5Vxa6NdD2cRRcigslBcyi0v7Y+VYUeAa1H7/7F3i+kd2Yg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFTxqawARgPQ+ToHMuiLwPFOOzreeOoQBPgkbmcFAYeSfVYERG
	Wn9b1/1zW9jyF8c5BbZ5Hxf/c/CnOy9rcS8JanH3cZ/gY4RuTQsbXFJ/
X-Gm-Gg: AZFdTZdnNR1mWYcqzBS/7RpFpFe7DqaJtudMr2EJXWg0BmsebNWfJyiI42+P91mkidW
	E1ktD/Ejd3S2ZkBAiuRXXKjedaoaAtK90KVnXYg2XdAG1Tc2dK21QuUDBVRa+mSzf70QTaszgAd
	U7QlhE1JjHHgdew+c70OOsn5eirHpRW22c6iua8PIuQQ3UWz6KFUIPbg1JsF3U9NQEIvAcb9Cv9
	7HlmUhtV0aYlWz4ps+DNb3w8Ro6h13zlN8GubKl8x4yAk4AcJH+ODmLeHwh01GH1Bixb+h0sinw
	66o6GUup70vYXFSmMB/oivDxG0tUiPIG1hu/c3zXWzg0JVQrUd56qj45OhGxCnrXL34R7+oQ8th
	7zqLK8ruZ+pDaaqEowVkpQEuuOUIwhFoqY9Vrk0wXlZ6D9PSIkFZC/mx+0FUnRwUbfgTZtJisW+
	ZaAjoQw4Q+YVnn9OFXImhRcUq7mK5GA6Q0TQBAwTK8hTVU5SLp4MCuofoDYDQNjyvtEz3WxCHXU
	7ZUpLFyIB1A8+Eyn+L0DAKA/rY5HAisJIKPverI70h8KW/I63iy1Z2bx54ZeBiELcUrNTP5d73U
	mku6JGjmYLfTuS5NMm5JO0hKhwbfgbnNFHbUxs+AIyyI/5uz3ZcuVVEAXtE/bg6HNFFLLuJ4Pid
	CDw5D4BMS8w1527ylgJLtIsupthcM2akAhUM=
X-Received: by 2002:a05:6000:610:b0:4f1:57ff:5aef with SMTP id ffacd0b85a97d-4f157ff5babmr5247681f8f.8.1798244042935;
        Fri, 25 Dec 2026 16:14:02 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:d183:fc11:6285:4ac7:4685])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm41887584f8f.58.2026.12.25.16.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:14:01 -0800 (PST)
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
Subject: [PATCH v13 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 01:13:35 +0100
Message-ID: <20261226001341.211005-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
References: <20261226001341.211005-1-mauriziocasciano7@gmail.com>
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
index 98e2c32faf9de..77844438c838d 100644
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
 
