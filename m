Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148081;
	b=Vb7OCYaoHqTO85TgQzKxNT/mG1ItiWBB2y2MjHwHHCGxkdacIKDnaKxqLfRmFHeik5iQ
	 BL2simHccwrkMKaLxpkGE4KkTF0387qyzh+ylMaheOH9sv/Y7DwsBZIfzuKRVb2wCwl04
	 agFiQ6b1sNzgZnpGhzHkW7Xi+uU3yJvtWSUy9G5LBDpXtHkxH3gZFaRcAd0IIHsMS4rTz
	 GhWAnRBsqdi+3ic81X3B9QfDRKqpBgyaEUJry8HQHuq7UOUkFq/eokWRLgU/5Y8z+fP8q
	 KZP6EdfZSw56+ZFdaCZz+F7Ag7UBdL4AO5HSyTQ9voxtAZlXTomvuv6nEdpd8FaaJWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LcxjQVikbHEp7yO0VFFDZzXXtVOjGQbBBaCH9gA4CMY=;
	b=UlyGUpUn7xm9st279NDKkIwuEbwf2YR1wM31EgKT1dd90P/dI+4rs4LTXnEO+2v48EjP
	 HHfcXu+2GdOL5f6QY2lHm16WDI1Z7nuiOQVWRjieAT8PDSuVKzpWMbkeyLQfsmJTMr5k2
	 Q1wOSloRu/fgmyn52A5dQQGHxOEhKBvwQAhH91nCv85np8ufSxU0+YEEYA/JmUwVa2EJP
	 vKvlq8dQuPa8MRngXlmBDpYHM+aRdbku9vyK4ksZYeIuqX4k8eRw7tdjyoZljaI+rQqSL
	 z48hGmj0CFmEKxifam0Cr06YPgN1uzArX3/wh9U0UvLQQ1OAPm251WeUVJ+Ax8Pz8Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDjCdQxF;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65477606A333
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 21:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65477606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDjCdQxF
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25619345e9.3
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 13:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148078; x=1798752878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcxjQVikbHEp7yO0VFFDZzXXtVOjGQbBBaCH9gA4CMY=;
        b=YDjCdQxFuH8BKmnyS3tZK8xkN+XTg4fhPQv3MIsVDpGEXMC9OG5rqh9GUs21+Fg7TJ
         1dIevgw6d/6Te+a4bmbm8zG1MwZ87tXHUHbAL3t94q0HV8Cz/0JC5sZfCwpBUezsQ+Zq
         ozftjtLJIa86+ci/v12KDtQAUrKQC66NU8Ixq02xnRNx+w2/wWy0TxhpNOmMRGUl3I7R
         K6Dxn0nJGNLC03fPdQefhluNRvP+nBekXJhczT3DrvWXmWxGgM5fIR4s58T6MAsEbh5s
         gd1ZwLIdxSSt3oiTq2fIk8TcEgQ/y6filW+CuCvASXPSjB/qnWPUKvdo/GL2URnbwnBj
         PHPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148078; x=1798752878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcxjQVikbHEp7yO0VFFDZzXXtVOjGQbBBaCH9gA4CMY=;
        b=f0WjkUCU2fRPKDEC1lHeIYmSCH43rkEA8U3+//6RIT2hMU3Qtt/fdXqq3Y27cw6sfS
         K91o9LbsPpO+MS5nq5lopAiR8h9E1oZdNPdJkT+a+QXycThTQ89g+lGYN5P/TW6hF67D
         6WxJJQsY0EzV6O82z+Ampr686opNy72pW2Yn9maSOiuuIpOliGMOJzCwcZCyGnnokU8l
         HCOLj50+jpkX+jvNGuSMqR+30IPKrCVbUKKKyUumMMpfFHQz68FN5Kyg9EXh/sQm7PQt
         Mlm8IyeUzcH1Qi9A8Xv6RURgN0BGLdQNE6qeeUzN6HPjtGcmTQ13Sxw+X2VVyIHWqhp1
         KPfg==
X-Forwarded-Encrypted: i=1; AL+hErFX5wOcm8n9J4fAgdgDxgia93DvrCLEZCq7d7oXpaMS7DS627awyvTFBVBu2Lm9+siPF7iYvZwk38uS9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ/JFdvByX5OXe85snkpNt1paDz7F+CeNC3kw7VbDhc7n3VU5r
	3TOCeZJqENDni+VUpSuT/GgLUaKRT1BL52RwhS45qOw4khkW9SlEa0nE
X-Gm-Gg: AZFdTZek1xk+mjyphYNGZa5g1R1HOb3tBhu3NeGzIbVfvTGCDtNy37WoDNmmv66Zcl1
	zTeNvfzAXIxmd398z0lFnPoNw8cO400W/2f/TgAXqjzaUNp31Gg7/VwyTdvR83VnBxUDBt69fia
	EJKTrzzxB2aOsPLcWLf3JQaSh79PM+6+w6now6X7nHAICgAx1XGDvQU8jEl06RTFLQyjCjwXvEg
	EPwgofHreKNFwOAnTzwk2ObiQ7RKrNzD6wT07ZPT+4Ibfad8+WuNY5/RL1vUWfXQOD8V/ahpPPD
	Nr/be+IlZ+nme5pkccEDdmBhG3lpKHgaqPeEednIzucOpiWWaBlqNly6g9cahHTx1uwr7pLJbe1
	L9yiAjI16HtEsx+K95it1DglTI7Sj56dmHgGedqGb375h+/GfnZBxRuUJJIbTZB02Yd5XwxckvQ
	VK3MS1klqd0Ut5sAf6FMp+7VJuWgpwk3ZegkiUyxm/f/jJDw/7ZEDw8k/Ps7X/xK7nrzYIu39pU
	LtQY2kBtQ40qPjyOsFoZf6O3BIe513AkoFaLsPdvCuiYz9zEpQ/CP1YaGaCU/tc2Mda8akesEbJ
	hSTK7zGe3o7xeLPtEgOvfeoA8CZ/vbrMZXVYZjl4nbENic33sKxNMPoX1eGVD3assPqBmnRNvIx
	yrSbu1OmQ1LeajrTRM8kFLBcgTAG5l3pGiG8=
X-Received: by 2002:a05:600c:3baa:b0:4bd:d328:83d4 with SMTP id 5b1f17b1804b1-4bdd3288777mr143686255e9.3.1798148077643;
        Thu, 24 Dec 2026 13:34:37 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm321447925e9.3.2026.12.24.13.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:37 -0800 (PST)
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
Subject: [PATCH v5 2/7] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Thu, 24 Dec 2026 22:34:22 +0100
Message-ID: <20261224213427.405117-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
References: <20261224213427.405117-1-mauriziocasciano7@gmail.com>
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
index 3dd5a274c24..f13eda7ac92 100644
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
