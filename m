Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166823;
	b=qsgPJZkCkSjBFb5zQeIXeHTIYJXAJkXJABV3ZptHcp6WWCIzrgiCbKwSQMOiLT+BY5o3
	 jzYcymwSo/9iBEIGGzeyCeWkeCz/gq9w7wnCLLRVVCRWHr4JLea44NJDcrT/a6TK0fvX3
	 e7t+fppKieITJdrpLfypa4QHaOrkGfHjyVMcJXqxeRm9CawUe5QO/RpwC4Tzsb1Q3CL/T
	 xZPeRr5LupD/6CVZMuHwWG62Dap3j4j2HqaZSeBZks8k1a2+cmJPbWLEk8oXDU2+BOLPK
	 q31mudpIPXai+ThV/CO5tbwocfQNTimugYfr8bM1bAeniTxGFb2g9DBDHIfWpb+mPUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=84RC/sU6cBUFI0adTfKzRKtygYGEDXy7pOVmZoOyAWc=;
	b=M2dRIC9RbAdk2TyhcZdJ8+H7l/ruBJ48PCYTPljHBuzRh1A93K+60CQGrV6DwKBoM7sj
	 bnqVHSTbaVi83NvlyBjsb/DT/Dw/17x7+5KED6PZcGsCEUkD2uQeKKBfhHixlwSpCmC6K
	 lvAznVrgps2oB5j9tuiMzFlny5OzuSfs1cd25lPO/Vklo8vGQsWI6ftm5SxA1Wyr2uQ55
	 XbEZc0BCEm3wq/no8pdLdZ5yoLwOVU5nMZ35bHs1r6dpIeQ6Lkf0I6v8tnSX5AWAtPb1S
	 h3T/U7RRJ/Xoyqn/aqRst7tiIEztv+RlGD8MY+3DfqrR7ftk0Ab+l6ITFsm/eL5zNkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg4kT6+G;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8F9606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 02:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bg4kT6+G
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1267557f8f.2
        for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 18:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166822; x=1798771622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84RC/sU6cBUFI0adTfKzRKtygYGEDXy7pOVmZoOyAWc=;
        b=Bg4kT6+GmMWeteM8VC6tC3RjZIi7ilYy9pswC2Bf6lcJoue1xIPi0rIKcItQ2wvZ0R
         JaApTjzwA4AcFsw5DIjPSp5PAo82rJTlkp4+f/i0Jk731CxBVnPVwXUYx/XrCZXp2rQp
         OFnuKiMKL195/4V//rrD3hAwTH1y3irTM2WvQRk5YxX2hqR4FxND2JdATapxQc5ZynCL
         dUd4aVlnRE1B5OCb92mx5oqT/6G/y6hRAMAKa2O/D2FeagDloMbdm7+4oxxeUWHVW2N1
         QrxUCO7MTnwQQYbZ0KkiN++midraJuHyAFilLfJgWd383pHZu+XoTSq1Y2NY56ym5+/h
         Vhfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166822; x=1798771622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=84RC/sU6cBUFI0adTfKzRKtygYGEDXy7pOVmZoOyAWc=;
        b=Kxv4R0ZLLz33O/ekgeEYIkujIN4eklcLcqaRFG8ywR/4qna1Gqi2K6P+0vUoId2vl1
         ws0T9eW1Su1zKrroWBMwldV1aXjUp0/ngaoHi+hMRN/rzserG8O9/83gegchk+N/OlqG
         yrj0oWvi2YlwErqs7bDLTUg0Q3/TG++9vmaowkyjY/lKcJAtPmxDg1yF7/NRKJ30rORW
         LYwIJ3MIAgJKqEUNmlSGt+Vbe/2bghZ4h31n2IaJQmpBzXS2348IVkDFOk0UGaX0oR6e
         ZKmCEiHjX9/6FWJwNG2ayxecY1hM1aDhIjumQVqNhW/CFGJ7uX/LbE1guL4ZB8qBvWe1
         hmcw==
X-Forwarded-Encrypted: i=1; AL+hErFuokYQd3hmrOhq+Q7WP2+xmXOUoixexUOhQ6rUS65nI/5MSaQZMANhdM5RBY9rq9uOJh9OSvJVxLECMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvGFP5mRPOEii43d0wpBDu2TtmyB1UmrCmDO61fJrjFJecHsFF
	bb53+jJBJuC9IIJ1v9cgLqLyjKzNxwjAVbH2e6bB8v+I6z7L44K+yIal
X-Gm-Gg: AZFdTZcsfxyeME6enYar46IwSa+m9ER6W5BvYb6c/HVFsHSfxOIhDpJCE/4B8A9jtPW
	+YHlhw6B1PFNE8d5VN8c2SRppXotrSDMLN6GhoKcw2450F10c3KSch5UwOIbwTmFQNUGESyRuwW
	nzwV6N4u6KbtCv7F1xHek4jknlzGJuKok/Z+rH9oOmbyb0CsKofCqDxy+vU8YGEs2/aqCB9HFq4
	+/KASfyUjoZ6+fnYA7VXutSgl4hjHFraJhc1i9GptLnKp/llSGh8TKh0myLSbgr5qxo5e2XRQy2
	K4lulAXnJ7koLDoG+hSro/URMvQw/AifdWzeYRtgaC3x74+MyJSSyzKjgY5sFdahOBFcxYd6B7S
	R9Pc+UxDQZLA8jeGutrSBdZjagNz5h733NCooOzSQfoESYfW++yIMwyL+g6FNiubG+m35aB/O8Z
	bGjR8t3Iv+pWnfoMQxwZjiGPzDizrlvWJRwDDRt/HE+NEo44AObSaK5DORNFX26avCDRBSCGVCu
	1HYy3+pjawozYwBhqH88VtDWZUyujbp4+gTUpbzLZEB/QG0VaSmh9eSV2DYPMeXLwJOtuCmfmhH
	Sqtwr94zwhdVga5/Ca5wGiiKjJdny6bWS52/vfF2d9gSEd++K4AzExglXrbi6yWGl/2zCV2emTG
	T+Qxl2xjYzRvnUorL4kUcDnp4VKFVn/auukgLZ65kKCkm/7HEdseM+J3K
X-Received: by 2002:a05:6000:1868:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4effbcba6f2mr19386954f8f.16.1798166821722;
        Thu, 24 Dec 2026 18:47:01 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm41488697f8f.56.2026.12.24.18.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:47:00 -0800 (PST)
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
Subject: [PATCH v8 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 03:46:35 +0100
Message-ID: <20261225024641.786815-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
References: <20261225024641.786815-1-mauriziocasciano7@gmail.com>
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
index 44e82ae7c656b..a9b37c59d58d8 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -317,10 +317,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
