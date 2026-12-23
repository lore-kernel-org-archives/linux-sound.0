Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068052;
	b=p8BWjzXKblaMIO+CnmmJsvbpwmmd7D23ZuGNSzB6IleGSzlr7tapN/I2/IYKwd+FSvmY
	 bCIXU+CIDuM5xC3011kbPuN626Sjc612S7meIOV4w/jrTA+UXBtIOL8ANg7dr3yV4fhIB
	 gBACiK+VighuEbmLqCfHOj9vDNcwnij812p3qMgqv3n1O7FTGrEjL4k54m1GC2Nd67EIl
	 XJa+utdnqxp2c+VdxwxZe1pHCcB37Mzui0aqJr9yqATs5M81b+9EPXNZSmlRZy5UVXD8W
	 u/wdgIumbJWw0YE81zcPGKxnITsHPx9z23fYliJhMsY6dBH8yrLpHhyGAUvnUZ98vew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C966WJzkJSrKuguZl6sZuQADgpnjIuHx8UOPF0zF7L4=;
	b=3wLvJVzYz3HYBACpr7LpHhGrG108jRWMeoLFJdDiBOH5YFIXGEcj67gF3bGfEgURlbH2
	 KzxFf472LO0ffAsN09VOyoCnTTYQlZVp1DxaZeOhQ6C0FiMXB/2Rarpc8oGII57naIMQH
	 4ZBj6aHrNv4WcMOHbxV2aqBosGEc8GeNxDnKTgRFUI9+gjqAe6P03mH/JYI4MkaH2bGss
	 h1PY/oXJBzOELDEdDDvqleXu2A37rn+icETM1WA18OzbnspoNchp0xC6iMpKjK8x+ekFE
	 tLrAEfJRNAbiGU4WaD2BYzaoh2MPzVamk571Xy5nEwf6lbs7kTG9kerZ2GBMcTZFqQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKLs63Lb;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF36606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 23:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKLs63Lb
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so18817555e9.2
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 15:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068050; x=1798672850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C966WJzkJSrKuguZl6sZuQADgpnjIuHx8UOPF0zF7L4=;
        b=NKLs63Lb5aJ0Y6GuedazPUkAxXCDpiFhcV3+OrbKZnGznEjucL64EC8xF0e5LUU4ZH
         luuGNdebahGJimq6j0RkIB5924TQOa84jzcbZcSvXK4c4stB1x5itCYnvQ5ndqggAzmi
         j3Deu1WIlmXaL/7DboEE3KnvyCA0ClCKXpzzD2LlFGb/mqbL3shd9Xaeqc0EcZ9D7p/X
         kv3ZP4nO0Mvo7IfZS3OvLRummPkh/aJBJIdl9jNb2iaTYgrT46OZUzA4MKa8gNYyKqqx
         3Sh9ca8229H0bgEKK5i7gJxLR8S+GQ+VQnZXQ+x+xjAm4K83KMjYeWwufp/Bgk7yJBfl
         rmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068050; x=1798672850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C966WJzkJSrKuguZl6sZuQADgpnjIuHx8UOPF0zF7L4=;
        b=M1kGx6pq3/DDsMOrzHUwm2cTZf6GJ/HXvc3Hqiu9iGMbfSTvItpmQGmfumgV9Fy7vG
         fuJk5uoM/PZnBtJ9bCyn4of7gZPuL+JeQnX1qk19gDw31LT2PlcTkP4mg793nie/B0z5
         AsGbA6bjDV3qJWBRspo4SVkrXVEBfIJqIHKsc/y2nXfsqjfqxJdPFfpw93JfAOQi1psd
         4EmikAIRQECUbZ4JgIsjfeLAZXOVEpXMB9uy64BhXqC+//76KtkSZhn+bKK2+gbejBTv
         5bZ6IoA/5Pzg/Co+kJUJgBnnh/MiME4j0/Jpxxu91BmHkm/pe6a2F3qd6QlTIqauNYmn
         5gcw==
X-Forwarded-Encrypted: i=1; AL+hErFI2WzphcaEyegNiKXlivjhmq2sHr5xLXRLnDcdZyrM79974b/H0SWRLIDHzlKDo9NutaheJim+w3XK+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEekLCFZBQJvZOMYVMHHDA0e8qYoWdm7QvFt65FrMrtSBBmWV60
	pvR/pmC0LIfAzq1ryUN+W1Xb+vEaMRvD54kKbssL0DHDFRDjOnREhJj14V7fpGAu4ls=
X-Gm-Gg: AZFdTZcK2aXaZlFCtyjVlKuWYruqXeOcWljiXRPRyWjHd+HysdX/YOo6uvtC3C9gJl1
	74POJFt0EyvbkwGkrQ7MofkyG7F3sUl7tTRGg4GoMQqADmTUwE3h5uSl/aMWmG5Sk3xTrwWOjtb
	Y2qC+WXlLwdUO8balr8CwSHCOaqzAc7KiCQMIDMeAx4xphoJwA+GZlHL6vd/nwYq3Zukrkrt8vp
	Uu+diJi6NWlKw9+Wi3YTcyfGQUSovpigTUaphy0+zPp8y8rtHWWnNGZk4hVG8CrQAqN2ONaeuwU
	mvZ23BeauUYluOJIPwp61yKrvBGtKr3A92GOJSeYO9oiJi7jdXC36MYUT1FDQ9FkGBuECLFVviO
	1Hsm7gu052pv93PfF9c5F2StJRUwqhamR7/YymfwICME6gOJBUakpQAYdGLxEdOkqk/z4+s/SvO
	/oFP1t5zNkvISDluJ+/C/xidt21Zz7CqP/bN1wjl7NxEN6SHkv2v/Vs02lJ1wEXSk2EGXNApZ3F
	ahU/jBZn4JlBweWjxHdwcZ285V9Q2Bfm4d0SW0qRHYLwGx7ZXCuxmH1LJmwEHTnK1HHPcAUKQNB
	StsbmuydMiXJxg/SbJfrcGq47yhjmgoeVzl3+aP7zASzO15Ssxym5rC5L18IpBuAIH8m47ZHEOH
	zQ4cY2RlpyGwc38nY9q13NGK/xE7TOJHDoqU=
X-Received: by 2002:a05:600c:a00c:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdcf8b88bfmr126040025e9.27.1798068050283;
        Wed, 23 Dec 2026 15:20:50 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm13994703f8f.15.2026.12.23.15.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:20:49 -0800 (PST)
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
	oder_chiou@realtek.com
Subject: [PATCH v3 2/5] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Thu, 24 Dec 2026 00:20:34 +0100
Message-ID: <20261223232038.1335323-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
References: <20261223232038.1335323-1-mauriziocasciano7@gmail.com>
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
index 052e96f40..97be86c0c 100644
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
