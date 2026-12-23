Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993552;
	b=xd5kwXei5sHwOWvMeIrpU7AE0XBlafYbs2KOJv9bmiu52+wk843cuyCpvynIJW1A4Zzu
	 pkqwT67b9zxkyQeLejQ022MW9Kg2arqRNDW+AJoTGOKaAl6EjXKRy1Wb17JUaZKTXXZd6
	 ZkofWzxxUCuW7tvRT8CgmnmDyCXkcb4FqvCQC6AZNH5IOajyVPKuj/6F+asMU2ir2FcJN
	 58NUkYh78NSeRFIaFf2QkR8PK0LhSboaiVxG9eufK9BFFkKxCXSi9Pnzk2JircfhYGqMM
	 BXiqoa/vlSDtFfavBZiaud9pCg6I05XhMcckcBaZrTd7hhEIYM1HEao/Ebp47vMon3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r24LhAMGmvQCcMC4kWnufEnF4PG9T9KbAwRaHFiEMEw=;
	b=5UAiw+7YSK5TEZNQ4RtelR5kt7yarW5NNAmzFZJHd84FCrOX38CLGUMexFvoWDUj413J
	 isdQvz1C3BFcJ2NTlKiwYAfEhnQbT7JgvF9sgTYzUl5oGuOpsOB6J+ySaKptThnHI3+p6
	 xAirHu0oIk/Pr/DKHCgm0P5Cuv3/eP6w2xjzIOjPKyoc99O+e6jc0Pjort0QFBWgel0qb
	 FFqUjo6v2LKLBSko+vmQ6hTl3Z0CRaAqL54bcwF6FGu1c+21/5h9uKNEkqa7O5SDLoTpX
	 XetXOPMMB/uXFum793OFL8v94ntKdnxtW+oXQeUxPnBRe/8uro7/x/nKuP1SX+pgKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDIUyRKP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5044B606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5044B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qDIUyRKP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso12979655e9.0
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 18:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993551; x=1798598351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r24LhAMGmvQCcMC4kWnufEnF4PG9T9KbAwRaHFiEMEw=;
        b=qDIUyRKP4nWvovgQlYFL7uawIM459Tjh1sjVn9/kRyNYLxDrIvtbbIeuEwd1I4aUyu
         wbK+jFHf7WQ+tf1L5yMSZAx5TewF36InHE0r267kQmytYMF8PfMag3owzQY2cUDHg28n
         5JYzDPYW83kuIUlZ9UPGQJV+7QoHBoW+CS/FRf9zPSWcIIH9oG/jglxbUsm2ROZ3AGDe
         rffwKXTMIYijacuKg6+FUchPJpzv0TVSIt3cNJWuK+bHAKqSYCHPkTWKtPFtHjZmm2en
         kOJlOiyoTjY8tGyP1k9DUHfAZO5H3Kga2XIZeGWOsc0SOfXq7jK8c5xniMc37HBeLz0O
         LDTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993551; x=1798598351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r24LhAMGmvQCcMC4kWnufEnF4PG9T9KbAwRaHFiEMEw=;
        b=1+cwqylJT7UJMb1hdkl5CnphnL6aUn+QHTVQnpt55F8CiN/w3Wy1Pg09E52JTeLClx
         fwcp2Z+5kOCWlZLjY1o5uuwZIt8emlInuaf71YS4I3FBXOUQw1PofDb3sj+8RGvoQ1O2
         Ub8Fxj5ZEhaU+sDTSlzEySziTljygxF6mKUA6/ibjeyn755HNlHIBI9ZZIEWjfxj1tKH
         4Zc0ymF8v7Jyah7M1g+5v/xbGB9IHFQdZdE0DO2v6qzYZS/EJtXqHwhWIfCSXA0q3oPQ
         RFYg8tUBnZBYOsZx58LVGXlrdj9OI2bCBcBLN3cP89XqeHZHIQhixKpe8U4SLZ50MqE8
         WB2A==
X-Forwarded-Encrypted: i=1; AL+hErHqpGhu9ji6bXYVry6KLgyTaigENRQLkhjQAM/ESbJomPGOycAugs67jDK2bJrjBafT0GkeyVHh7jxKbA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9NxYRDbOiN3FgHWf34c5hv1LRmr7hD09yZCr1j3BN8SrfSJIO
	s5o+SRSvQQiYRVkSn8G+GpkDxXdG3uNz1CT6CVZO5sRm69HbDcRLAeuL
X-Gm-Gg: AZFdTZfa1teWgpcA2r/P2On1j9op9C0/52FM4b39tljmPsMHDMkAOV1T8kv/rvJfUxf
	pMC31vTyYwVnTRPFfwjERY6ctz4+Cfm6nWpNGHeB9v3wPgVyB4CYLQksmxojnAppjuRnMoozr2U
	hG3DQnVDC3OpafKG5ReFbXlP9LMwoi0i6oOKLTddeWNf62ddv7vlFR6mwn49DIAoWQL+qVtGAKU
	LQfIaAJ9KOF4mg+XbQSmTp7GqPpzw0fS1o6Is7FoB6b9jh4fUqfDA6UN7asxo6t75GAXUoWj07h
	LNjMCSU3MR7SmYJQGK37rrM6Ju6hINK7YnI3/bi6RXqgKGxJSqM4qv8S3t675hPKirk+Hjv8TpP
	tU2CFLbq8LUQbn+a1TWuUvP43imWzozL4Rhw4rIyh9TGBHI37VxBfOiS2UVpYjgLRhD1fdpkUM/
	Qp/WaHAumggk1YAQkjr3QE1IfKleDH4+JplSfuEEeRSKUu+d0Cc37rbur0CC4GZn63X8QuP9mL9
	7hXL3dCIgvPA3UNlrBcyI03e+24c1CpzwCl2xBmcVBSoZ0RyVdbFz1wskyLn8y7rk+OwPkG1lL7
	PXYmKaHeahOdjJlV794ZpkHjXLED7S6BtKzl79dXKC9he3takaM5HFPwZxuVxaAMkbI/Yobc+Eu
	z5nbjGRIG0Wp2HZ4R9ZN8g0CyjNYmdd/4DpM=
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr73956355e9.13.1797993550696;
        Tue, 22 Dec 2026 18:39:10 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:6d02:8ddc:e96a:9155:e51d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm107182315e9.0.2026.12.22.18.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:39:10 -0800 (PST)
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
	jekhor@gmail.com
Subject: [PATCH 2/4] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Wed, 23 Dec 2026 03:38:39 +0100
Message-ID: <20261223023842.1652671-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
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

The switch clears KP_ENABLE on removal. If an unplug and a new
insertion occur while the IRQ is disabled, both the old and new
jack states can have a microphone. Testing only for a change in
microphone presence then leaves detection disabled and can leave
an old button pressed.

On a repeated headset detection check the volatile enable bit.
Preserve held keys if detection is still enabled. Otherwise clear
the old keys and re-enable detection. Apply the same bounded read
retry as for accessory status. If the read keeps failing, discard
unverified keys until the next successful detection.

On a Yoga Book YB1-X91L running the bias-enabled prototype, a
headset swap during s2idle left accessory status at 0x0a and
KP_ENABLE clear. The replacement headset reported play/pause
after recovery. Held keys and bus errors were simulated.

OpenAI Codex helped analyze the traces, implement the change,
write the changelog and run the tests.

Fixes: 2880fc877971 ("ASoC: add TI ts3a227e headset chip driver")
Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/ts3a227e.c | 51 ++++++++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/ts3a227e.c b/sound/soc/codecs/ts3a227e.c
index 509fe43..3877650 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -182,25 +182,40 @@ static int ts3a227e_read_state(struct ts3a227e *ts, unsigned int reg,
 	return ret;
 }
 
-static void ts3a227e_new_jack_state(struct ts3a227e *ts3a227e, unsigned acc_reg)
+static int ts3a227e_new_jack_state(struct ts3a227e *ts, unsigned int acc)
 {
-	bool plugged, mic_present;
-
-	plugged = !!(acc_reg & JACK_INSERTED);
-	mic_present = plugged && !!(acc_reg & EITHER_MIC_MASK);
+	unsigned int setting;
+	bool mic;
+	int ret;
 
-	ts3a227e->plugged = plugged;
+	ts->plugged = acc & JACK_INSERTED;
+	mic = ts->plugged && (acc & EITHER_MIC_MASK);
+	if (mic == ts->mic_present) {
+		if (!mic)
+			return 0;
+
+		/*
+		 * Removal clears KP_ENABLE. If a replacement headset was
+		 * detected before the IRQ ran, both states have a mic but
+		 * the old button state is invalid.
+		 */
+		ret = ts3a227e_read_state(ts, TS3A227E_REG_SETTING_2, &setting);
+		if (ret)
+			return ret;
+		if (setting & KP_ENABLE)
+			return 0;
+	}
 
-	if (mic_present != ts3a227e->mic_present) {
-		ts3a227e->mic_present = mic_present;
-		ts3a227e->buttons_held = 0;
-		if (mic_present) {
-			/* Enable key press detection. */
-			regmap_update_bits(ts3a227e->regmap,
-					   TS3A227E_REG_SETTING_2,
-					   KP_ENABLE, KP_ENABLE);
-		}
+	ts->mic_present = mic;
+	ts->buttons_held = 0;
+	if (mic) {
+		ret = regmap_update_bits(ts->regmap, TS3A227E_REG_SETTING_2,
+					 KP_ENABLE, KP_ENABLE);
+		if (ret)
+			dev_err(ts->dev, "failed to enable keys: %d\n", ret);
 	}
+
+	return 0;
 }
 
 static irqreturn_t ts3a227e_interrupt(int irq, void *data)
@@ -222,13 +237,13 @@ static irqreturn_t ts3a227e_interrupt(int irq, void *data)
 	if (int_reg & (DETECTION_COMPLETE_EVENT | INS_REM_EVENT)) {
 		ret = ts3a227e_read_state(ts3a227e, TS3A227E_REG_ACCESSORY_STATUS,
 					  &acc_reg);
+		if (!ret)
+			ret = ts3a227e_new_jack_state(ts3a227e, acc_reg);
 		if (ret) {
-			dev_err(dev, "failed to read accessory status: %d\n", ret);
+			dev_err(dev, "failed to read jack state: %d\n", ret);
 			/* Release stale buttons without guessing the jack type. */
 			ts3a227e->buttons_held = 0;
 			status_valid = false;
-		} else {
-			ts3a227e_new_jack_state(ts3a227e, acc_reg);
 		}
 	}
 
