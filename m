Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294643;
	b=Fw7peREKy3WnIpsSG4k78n+v8Y589USIEMyv6Gcd//srq4FeTd46YoewyFk2KGW1vW6p
	 mlYLBDByZzb6BthfG+Ep8JZL17dBvXsaDXRGbTU6t0xWkOyd+bJunGTMwRJdeg0UxDZjs
	 h/CFUN6YIxLMyrQbyyIzqH8tjeeosM0xP5JczIV21Ee5j9pVXbVX/1z5mq5FVM4hdhSrN
	 PIR0q0G6l87HhF2w66rliJ5/DfhiPgcBIDTsnT5n71mcVf+1r3LlF3i9R2lyclf/hw3Wy
	 3uNXuwpZuL1Vd+Xzac1JUfWvlBJIcE5kuCkQ6VJcthECp8rjXCxyG435fmnLxtZREFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
	b=Xa05aCdWudufmURWOa38EElcKqLY/vN+7GXO8Jy7KGcNa2O4HYG8F4F+FB9NwwpRAfX2
	 twsYQKwA2PxuPa3KZYFznrKovUDWq6foMJGqO5B2OzIkArPvIu9Zl2y6ws/ItIJaYRhXy
	 STFafOtz0qePwvjOtnmD+sdMd9wB4UvnwctqDHfET7sWVk95mSpSy+5rbj9NcK1UkhKNb
	 bGNHc8yuyb17TbDRNtaFmy6/q6G2L5KGYtnDH0ni/96Cia6LC/Y7Vp7/iAsGamEDjbmTe
	 /PgIj/LDIz/1gzU/UuId0EUg45XZ4juRH39bIQAu0rAWlBEmtFLGuo2kzAXO/TlVwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOk0RqmY;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F70606A323
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 14:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F70606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOk0RqmY
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2430117f8f.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 06:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294641; x=1798899441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=DOk0RqmY2/oRbTb9t3iwPXNKtjY8VnKzALCCuhKEm2un6B8hMPYQlfxO23V84LHh9J
         eixJF6PXMoaHlY5GUdPWNJ7K/PevxciagzTqWiRjQqvkKPuMtY0A49sV2CP+VD4Pewsz
         jXI53QWf++a7ecT+C4SS9m5yyIwBN83ddvKa1BzJORSNLdP7eCuujqBlC2VdAZ4Iafam
         J1Xw9UkZhOQebMFUkZl8h/8qXFp5DifYtsY5zL49r3O1dsIhkJ/c4BtCtgE4KxFh71rs
         8tTkO4VTBLhzEb+f2XVNe0py9s7g2wStElw3pqVXP3b53QtpDQPBpJ+/6bZEgGRNPF0l
         kx/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294641; x=1798899441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMKtsPdGbIEr19JOpWx6sxBH/qVwOfmWWfmvV+YSdws=;
        b=ryINSplojWcH/tXe2FZkUK1Y2yESueMGsGlX2F/4RNp/xV9yvF3YmwJcpUHCsz1uts
         Q/lAqxG1QCNcE2ZGEfhWVQbeuQk/Y8bEAYuo9tiDLWpUOscDpr7WPS/qciQNX5XACvuC
         Vvq/c3Wq00/YVLjl2uKK7ByWXpOUb0m9iz8sgHSveLRCsEnv9wkEQ8GA+oNGATxmj63z
         zHVyyw8pBEw/NOQHqmKXfuab9M/jM0aH2WpbDtqK5pxBmjTMhklhqP5HgkyC/eOcVlRR
         Y+gBKuxQfPkLxo3tB7iXlX2t9UJlteAifIuch/Dnl3lxqhqd3tlWXWEH3wkmhL2msToZ
         Qr7A==
X-Forwarded-Encrypted: i=1; AL+hErGpfDptQr//NzF0v3/dnCs78b4vSHNE7xwv5MlK5QlByOewgUcPjBefsu5DF6j7eutbuxktDalMkmaZdw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4cmWI0DcNh+9sxqNNQnTjmk1HiiJs3XGnkT/B6WT59ayKybPM
	iGuN+8p5H+c4Pt0WHADpx07S4Rhi8bpkLoN7b9UNONU7ifKq+KNTGFFF
X-Gm-Gg: AZFdTZchSn+jNyDEu94Hx0pi32jo5b68PSxs7MLSaFbdMBxpSbR6wFYEWQdVJ63AoxF
	huYYnhOmaXRgUKiQ/TLH8g5VYnmGCZC6YB1eejcqr2vHsbiHcZ7R0+3kV6tXQpC1q2k1hmAzRds
	eeXZ5GksCWF+B5qWlE/U7AxzMne+UdvNMV63uqje6l6FLK5sUHiHxmaW0KaeHfgEE4DWm8AAWYu
	LHipm9Ykt9M+WE8IwUc0Me2+3tpHqv0zwzJ5Ps7wJxIbW3da65JquGHQvwJDcd/1GXjaPJYrtDl
	HoUekoBr68zGh37tI8XMLY7EY7HyDz4ujDlucciCmCPBTzf3OiZjgpym35tYPSMO78HuLR9ClF+
	1VrhNsjsNhSmkQbNrfg2Ij4VamTkPwOVxsKOoYnrh4DbsHT40L0wPRWng5SpvFfDOvkqkLN+7ez
	mPb3TXA5QQ3UaXqXTVpEDWTjy+oCYw4lX++dzyz1xhpyrR4cLv6wO98Aitan++W1FGLlJXOkRCH
	jAvXY32OT7tWSqDauXqg2G7H3oHrbm01n19vMmSO0QuVYEscgYB6fIoK4voL4DYqW9RI2AeIcM/
	0e+lH3YVz1PzwXdPfFAkxjxjpfo/jPtqhn+1nMUbazMmcsHxWjOc2QwNWWxJuhFl8bavk7pL3mc
	i58gT4sjS7N+gSSkASLU6f03RCd1BqrIqRyxE/H/Dgrp22Esf/KVlHs8=
X-Received: by 2002:a05:600c:3b01:b0:4bd:ca2d:63f9 with SMTP id 5b1f17b1804b1-4bdcf8b92c1mr236886875e9.11.1798294641086;
        Sat, 26 Dec 2026 06:17:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm23003123f8f.35.2026.12.26.06.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:20 -0800 (PST)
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
Subject: [PATCH v15 04/11] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 15:16:57 +0100
Message-ID: <20261226141704.961205-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
References: <20261226141704.961205-1-mauriziocasciano7@gmail.com>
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
index 7567182846a1ae30f08fe684988eac29c44de3dc..ec1ee8699723cce7666d8ab4e33bff049f8a7e49 100644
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
 
