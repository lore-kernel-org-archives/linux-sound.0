Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156312;
	b=bn2TsoeRi01xfsoXWlR1410rDj/SJzpkMijpM9jBQMdvddYAgrbZlTGNbSWvvUB/A/Ef
	 7FQ9j+tm09dneFedPlEET4Vq2Yd/v7UqrSnkcXBGhIuD084OpVBQxuGOrEeCFwvXIokZg
	 MUumzu5ShT6ePbuI2GW4JmBzrBNaJD1TQC+qYT6cG8JolTBVRTUj0LpDjoRoNd1lJpASV
	 bC7vF0Av8n7qd34VxhTz5r5TIln0otUKVe3Rx5yP4vxLAq/xB3inxVTNHsRKE4mBLhnvs
	 8t2JwUFYkfnxhYB0yoSWDuEYgPfEAgrNmwwQLp8Z8gE5IRO7luNrTtQMIFKNv97UPCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RkaFqTHQhxETdOyuEOuNoidkt9MzvlaJDH5oRcHDpKc=;
	b=TFnMU+c+NyDeFkyX4RLksQpJcDkt66M3fSP+syPG1lrb0RfdLj+qEJf42/ARQERWUrpT
	 BecRJkNKB06XqquINBqZFXNKrX+7qBSMHwIzpwWenfRJ7fEBy6DR/OIRMV7fsfumtHaW4
	 mwpYMunllWs0hA6YpMiOyEGlN9FYggHeUH7aAtHBZ4ibME77TMrDW1z/AFrADTcEwWD47
	 ZxS7XfABfC1ogVU4cHwty4MXmQFMX3KCAyNVWp2NmmwBWNeFLusGeR576sfONQFyGQhe6
	 /wy8HkzmVSoSewI8hxsOcU/rMBWePbroreHHf0nV1idp1kczHBGbjAGv+HKIHuGzmnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUcoOJZc;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67E7606A31F
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 23:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E67E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PUcoOJZc
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1579078b9so143477f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 15:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798156309; x=1798761109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkaFqTHQhxETdOyuEOuNoidkt9MzvlaJDH5oRcHDpKc=;
        b=PUcoOJZc7ozH6AUgmfGDvf6+CoiHfWKT5IZg6juiWh7odU1H/Gk6nnLXDzPJpZFaEe
         HiGBBdUL97VzG/SwocRHxlMBDlu9MqfT3/l8qza+H/5v1Tsv/Z5g0VH5vXgopZX6WH52
         ZkG8kJxXgqqRCASCFqb/TpRWQr4HeuXMIdKpABzbUeJYxF9920Pf2mSeZrIFzbkM52X4
         80xbQThDFS0bSWvqM8T0z8vW6Si0Bx+fbzD94H26gFb9La/K4wMBxjkJhrXYmL9mhGoG
         fPpVIhrlssmqG+A7C9ICUBtrLjTMTEEIMBmZo8oGBkLLXrT/9eFXSKBYfEFoJbCdcXwL
         dYIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156309; x=1798761109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RkaFqTHQhxETdOyuEOuNoidkt9MzvlaJDH5oRcHDpKc=;
        b=Hjw/U9DUCw9Ny/2PgQCSEjCxIkCkGoh2UtVLLamJCiZ5ZZI9IpGLQu7E2i0u8oJxzX
         c3YJNqtW2ZXbZqNOrsLAnVKofCmQaOWGa0h/dZ2H4rjky+BZyl9armyPtEteWAgvxDFV
         VWn/c6tFeucODJ7+iDslOEyaqkZOj/yRy+K+3/rW7U6DAPA3NbwjwZusOel0M93k3+0K
         ri3QBtouG3E6CDQXfdCL3jrGW+0bHtF+LogXPSL+2OhMnBMOdGwhjYENdfJicf351xHL
         TJoIBvbIZQ+Kn0ZPzs3m3yL0lPWXjJvo33gKNQyIxYP/lg1hLV7ZiXcGgbwVXyGlk/pZ
         IA9A==
X-Forwarded-Encrypted: i=1; AL+hErHCFtVAe2FBfAsdsvAFuLzIp/TGPc5GSYt05qfX6CF+NmxFq1fmLzcFjc3RojwBOhnEikPImLkAKaQykw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2gqL6kIPkIhWQPKhIVClJUSRjVHSNtKo/4I0C04oq5HU8+BLR
	yTNc43LkZRttV1UOnndYitMJt3/yz2Ehq3joY94VizVQueFlnbBeZCfH
X-Gm-Gg: AZFdTZf55FqTME4ecf9DeeIe1VHc3TwtP/uCN2oVSsmZEiEIeTJhGCoUXc1gsgTPk+8
	skJ/7e9sFSXgkzTSJZ03kIsuuTn1OdnsLAlfH33FZm4HOx0Oz160Pb0+wUI0FHZAqGf6Hi6x3Yx
	DsBd8+cyhM+7t7pJpcRpsw2Q75wA6ijNio2WlkaQC/jlwc6n5frLQiRuvMvQak8VjOnBI9ztb8A
	eveNE4GBLEe80dti12gME/wN0TX2Va4qmKhOxth97e2jWM8z2CojZc/JvD8mZMZloUKT4yi+VFI
	z7jWrSQEYMSEvytLUGCqH3qu0EiB9rFAw/U2QLKxQDA4WELtI9Q3WFWQtWv1qLMKG01FLPp2k1L
	4bWzJyx4ICpWlCIlb/ALUqh4LAQUXjCIKZVv+RP11+/+UVegGCF9TEhkMlw0qbn3ALRsGQ/eCwm
	oCrsiNS8Ja6DKhQwKkQsAUCIRw/nOZBq+4PdqiwWpxu14u3P/Q/zIyeJB374qng+hPfm8VJCLJK
	7cYvkCqtz3PvHoCpmeMeOcXVWnZbrhjAwWs5iOiGy+komGMPNLKkOsrHskrl7gGpmukCeY+qaUN
	VruBJ4RvFSvaZ8vGHHSTTP2mahLdhMt/GTy6ls0wrRBcdvgxVgKCkzQtBY1jN+BkUi2D9receau
	lDGGfAJW9T8YkfKBns+QJG5qs0xFSYmCRGqY=
X-Received: by 2002:a05:6000:2c05:b0:4ec:ba9e:bce4 with SMTP id ffacd0b85a97d-4f005e129b4mr18147166f8f.14.1798156309366;
        Thu, 24 Dec 2026 15:51:49 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm18208705f8f.10.2026.12.24.15.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:51:48 -0800 (PST)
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
Subject: [PATCH v6 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 00:51:24 +0100
Message-ID: <20261224235131.607267-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
References: <20261224235131.607267-1-mauriziocasciano7@gmail.com>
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
index 1cb26feec58c4..9b9fbbcd78a17 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -295,10 +295,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
