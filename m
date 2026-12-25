Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223868;
	b=LZApBlwgVbASxUWHCdPjeThm0EP+BCUi0o96u0uANEWSY9IoFIj+C26O4k2HPdvPd7D+
	 FndzwJEIsa+O5Jknt4ZS/OoCgXdR5sWZVc+Bl1sIOlMJqs1mu65ycYG93Wr7nNnSQBh/M
	 FWv0qU8t7tyxgbGkereArCP//rGarsSwiatu1T0VObnYxqj6jWlBwNEK8MulbeSlEj/RC
	 NLySCjQrNTXgW99iNbuznrcuXaw67zRSgi0jbzdpCfjhqxgOk04wVAVPB0J7Nz7u+aEkE
	 B5K4f35DQFnv6ONxJSyzTD658z9oh4woAhzB/4AqUrEVUJHt4/ZTkZW7QTVC+gg/nhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uc9nCtiLB16wvWNnaSIeMKcqgaJvxaSPCanF+U6i3x8=;
	b=j8r89NchzwnSLuCmvW8kIprmwLvh6Qin94M0sk9thRpneqXoYwr8LT4smzT7Iooom72O
	 zEpEoR23SPHbkUjplqkGOhbvOplOrtPTUv3b2WTsdbgsXeZS4o5F/wKRy2W5mvILQgi+8
	 YTktL6+wLbLD0w6gtmUsNOuEE6f+nzmkSTEvlAegxU+3ZTMCY14loS7EvjxyOc1rBlrR6
	 KOUJgdP4VbOaK6MQYeKSJE4LUHsV3Z2rfBvSs9RJcxyDWbA0FYu5B7cfodN65cr5fm0FY
	 RiiqGx2GBuKMrSq2i6/5VvM9lcVDFZNwV7OVKh3cG8UTZxf13Zw1wmaD5m0jMukHWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h85KrtRB;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E583E606A323
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 18:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E583E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h85KrtRB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so223759f8f.0
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 10:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798223866; x=1798828666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uc9nCtiLB16wvWNnaSIeMKcqgaJvxaSPCanF+U6i3x8=;
        b=h85KrtRBnUX2d70Jy+yJY9u82jliADPl3mL4RmXIaCLo2jtijpQPQA6X3JytOPgqoy
         eIM0DVIe7NGwbyno6AOD8qQZDWbi/8PIeUwqj7/flJ/bLX6K5p08W/kdwzWROmPH+o5J
         S+CotXt5+LMqOetfUPxQu14M6zwPcHEpKWBUjjXU1PrTr66ucXE+H00dXPpogmSoeNXB
         HVHuQ+kLl+hUrqEXW39+MGshUEvkBUgkBtKEk00+Czvx0xsFzQDHO+QUhIF1qYl7V2Cf
         S5DHAGErfHH+e/rwat38KTc3PxH2bb3JdXI5/yOe0QPtjiAbxxwNJslI1PJXUYQ2/p1o
         E8Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223866; x=1798828666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uc9nCtiLB16wvWNnaSIeMKcqgaJvxaSPCanF+U6i3x8=;
        b=HKSXuvFUxFF7BbyfXHBGye3PVLlpXohLY/dST5KZKOJQ4MrYshg5DSZNQ4GqDObWg3
         wqJPpoEPwjxonDVZhiijPxLzFXbCubestQI+rG+E8hJptg3VyTagsmrdwwUyXOX+Rz1A
         Yjq2mNCy1ikDZuRQ9JuZNKSY6A8xqMxHJGLWyuSdeiz1JoCH/ykegz7ejwqM6ZanX42e
         IxV2Bp2Mi72CJnmcCqUG7PBGJ9EliFVGoIAfrZpFlkX32GUTBIKqvYhKrgPaVuquRLoe
         lWJDhu56Am8OoIGf3mD5haUE8EVYnfsAOa2+UeydTQRFadfphYqvV49lBShecKLmXPRb
         xrOA==
X-Forwarded-Encrypted: i=1; AL+hErGzTDp3cuE+P1fLcvObIxkxADxD/Q+dcT3qVf0EO3kQyRuSrlh2fPYpy1HxEsl/7Rl5h8H2qh1rc5oR6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGAIT2FYzrTXQCIODE969vUzgDIMvbj4XKrV28Oc4HLcD92+VT
	ZdmB6GUUt8Xe4eJcyVhiPRh5kBMqv7XI2bV4D0jkcVBqWL/IDDPAwwfq
X-Gm-Gg: AZFdTZdll9q8M5LU6jy7y+izWQXr1OGmTpvJJjiEpBxhMjbwyhBsPMef55HF/GOU+0i
	TOocPLHU0a8lcgAPUf+jDeuOwjUeM8/WYpOPlS/lAJDBGkQKPjWSfXGGa01wuGpNQBHw9utLLKU
	CIt8mZ35MOd96RUa4oh6d7NftqIHeVOodmR/LDaIJ5LjDdj2m1UzcF75TQyvTYh+Oz+ih/fRteX
	AcIJxE5nTJaeLgrOc8a7D5AkZthdzHFk2oiLdY6zJrUhogFymCV7aoSyyd7MRtBDFVAJ0QaC+A/
	qV78utsB4bUbk7nF+plsmXXSyUBCaazb/NEv+qV7NFLHqMOWmE+NYfQhI8y2VzJQffztURrppVV
	c2tdVI07f+7/ax0Yi/OGvJr3QDQbnhMoCduSmjGQNlmhsJdjxsnKwrgB6DZgewuTSrUMfDNpdlD
	08YRVJfzG6F+M4qFaFt99nuc2DbrSTquBsJkKvkr99Kr9AN+U0EsIRHNqd8+JvtbCek4A3IRylC
	1ts+Nxzi37KQZs4WDiHDcIb0KLLGyPYjrJsoMt2XsJLWc96HSrVeZ/eCY5XakQZsSEnkqbER7g5
	q5tTnOql/E/4W7jsY1+i/w/uMHhNypV+DRgl31niEraYWu/x8oDVXkQc10Fb72iM9SqwlTRcRFl
	eVGWLpfAVZUyB5cCl1ZyupwFGOTo+WwNcExA=
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr22407664f8f.37.1798223866244;
        Fri, 25 Dec 2026 10:37:46 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:fc8e:8753:f467:f494:bc6d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm13119646f8f.2.2026.12.25.10.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:37:45 -0800 (PST)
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
Subject: [PATCH v10 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 19:37:22 +0100
Message-ID: <20261225183728.805928-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
References: <20261225183728.805928-1-mauriziocasciano7@gmail.com>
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
index 8e56a75842551..efd401a2107de 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -351,10 +351,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
