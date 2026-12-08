Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728613;
	b=1gdS++0mQlMyL2hg0M8r3yaWXwfBJqlMDIPgQ4srN5rEG8YY0pRrbsnR8Q8A4y5NVwsK
	 oCnLzeMI8W3rWZARfXUgYmBlwCnZJCiprvQTDAuDkYuaGM7W2M6RgSo1IRu/1izcLEB+4
	 BIi7DWEAYiKg89Lw4a38AeIZyZ+TWKdCZDs4hfh8modJ/9KXusMvRVgp6O8nBBT9g2m47
	 ygnNl3V/COsuH7zmLX/inhyET1z6IxL6rHiW9Mck74o81KWWoH20rRRWBbsYFGLmaAYcg
	 QLJzJRMO8E8HwRlI5N9SDCFAbQFI6PREzRSgp+CRw362xOCghqq6pIODtbHK97vsrxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VateaiZ7Inbs2M3Zn+HnuQ/orq67F0lMG+OY9UCtavA=;
	b=IiPPiyoy5tICQptumoQUb/p4Gh4zykYrb5M6Ia8AbSVrSVwEi6WQ1zlrKMIahatHpFLb
	 9oC6ZBnVHql/cA0aGmjFZw2BERJ3oi+Mp4BPWrAFDQaGoPIEeznQ9O+QPqq+H7Y0S2dfo
	 WUrUjjSjwR817aDH9NBY81f5Ck7Vynvo5qlrZY7WfzJIY9HNa1FwYelOLs0YKmAIQk+ug
	 60JNiJ7RUGwy1z7uRM1A8l768ffdCxxDI1uk1fwRkl6M/EyblC4hZ+Np+DJP6tY2Pg9ed
	 +27zDTtwwWIQtkgmNODccYaiXc4B1XnucdA1WsRqIETZxV7B0Zl4inJih/3yUk6qSNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQKx07gZ;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBD2606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBD2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQKx07gZ
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f020d0169eso21367065ad.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728613; x=1797333413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VateaiZ7Inbs2M3Zn+HnuQ/orq67F0lMG+OY9UCtavA=;
        b=OQKx07gZnYlsjETCGFHwhdeBryKDv7Y4ahkSufrDmrWl/475c2fmWhj8bQiDsTb7/h
         izn4bc12O8FT2zCeG+U4asAWbeq3xF6WhWe8/SGSr/bstkKt6+xufZzqQVFuh4uRWZBs
         fE1L8b8H/C9Xy1krIercNYScVUID4sBp2FE7D+uNkEmfHqjicpuwrKNdq/H9JpCOgGFS
         9Qzcc9JwDqpPX97kvng48x+NJbOg/YrfKsgth96vblQv5f+Ns7YGpYPzZg2+Oo8yhRGv
         D4yiDytWaaxHeLfq7Ughv4U5bbxmKTufMlk9ksv3JV4TcOMTMa3mWllhhCSktrREb3Wm
         l6MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728613; x=1797333413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VateaiZ7Inbs2M3Zn+HnuQ/orq67F0lMG+OY9UCtavA=;
        b=J3DAoEuMI25A7f0gnv8vflcF7/ulFhx3gTDK8ZWclZkP78vrKyKNp8uac2YCCNXBP3
         ia3p2ROSeu7eCnF6DcF/0T8Edl/1dLEQASgj6oZeyLp7m9Phw28wsJMu0NpIPxA2pDoy
         KS2A4eAncpOrWGpw+g6U7NT2H2nGoNtQ1Jhym5S7o1p9AMiC+M5eAhPbeg+EiE07OuXM
         uArNm5faX7WZ01sEBlFq2fTCMZy6E3AxZ8dq1Dw39vdh/2P0A9bqP7p6dEgLQdgYZbGV
         kDjQ5wAmm4rWaQ9ekw0pdSO2in1jHW4gKBQfUbccZFbPCo6xYgx9rfeByoxvq9ecK8us
         qHnQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ2Sz6wgx/5GjGka7kDQ+YOza2OH4lHa60OuIPMp+JBtOMBVanjCYYn/C36LWsFfq5Yrky9zY0kn0YSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbrrvI2FhYUeHgOJfleONwOP+mVuHiEu4lET4ems5EiDOnfuOe
	MWSohoaEL60sPJel9YvJ2t7OY/utI5OxueLIgyASxxgtRSeY5yaKwTLm
X-Gm-Gg: AZFdTZfOi8IzxwIeBtDEhQlu/Kgr7sqSZl5fXUG7rqJjpEZ51FGqmimbKgFRpGvbOGt
	79/k2KTR+8+RSykXJpDxwmqxV7lN38/hXYO1KdzOuT52uivJAZs5DveG39ycR232IBmCqlmpyTm
	BH7HdghM7QV+PWqoC2OlyU2j3UToQ4VMgrWHTQcJlNmqOYWIUOoZep1LEtRSgWXV7Mb2+89wJl4
	qe8MYT6HEvBidb5nVJnM/1pEdDqbyWNIBabNUz7XtGF0F4/+nX7S+665G2uyEB6vezq+FPriGlk
	r8xkLU9H/F35BxTtORu4IqHqLsmCQ0SRyzR2GCwV++jOM93YwA5ZpWcKB04AM5jJ9qoi6Z2iKCD
	L3TmavZIiSUYWT5vmAXYVnK2b6nLj1qzA2d+j2HZCXA/xzF6/g9hmhXtTOJwB4YCuC+ydbFhGbL
	SmAO/vrvXtDxZ0hZmuni8PoC2gVL87L0++AHRZn6Jc3Il4wIjpOB2oVWDd4V2yceOETQngj+OOB
	CJRbQEwaauZYa8HSxO44i4DgRKjnKRRxuG5dJvQsCOyguR0N7J9PSyMxCP3W5T03/IpTu1QPAXy
	y+NBrOftvHIus0z2BQWV6flafxRi2Y5yO2CLu+tzrBgC7KlxlZM5GSDOPPpnWL05+TvS/kkKACO
	GtCVQOJmeDN6wduBTdHsaAW7eI1OZMBHNFagLJkP0Z5zfylZiLTnN05bSoFdnFg==
X-Received: by 2002:a17:903:1a44:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f1ba1a583amr127729665ad.35.1796728612435;
        Tue, 08 Dec 2026 03:16:52 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:52 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/5] ASoC: arizona-jack: Undo the rev A MICD workaround when disabling jack detection
Date: Tue,  8 Dec 2026 19:16:20 +0800
Message-ID: <20261208111622.1453-4-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111622.1453-1-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

On wm5102 rev A, arizona_start_mic() writes 0x0 to the test register
0x294 before enabling MICD, and arizona_stop_mic() writes 0x2 back after
disabling it. arizona_jack_disable_jack_detect() disables MICD directly
and leaves 0x294 at 0x0 if MICD was enabled at that point, for example
with a headset plugged in.

Restore 0x294 when the disable path turns MICD off, the same way
arizona_stop_mic() does.

Sashiko pointed this out while reviewing v2.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index 5e888c40c6e4..72eb8b448194 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1444,6 +1444,17 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	if (ret < 0) {
 		dev_err(arizona->dev, "Failed to disable micd on remove: %d\n", ret);
 	} else if (change) {
+		if (info->micd_reva) {
+			const struct reg_sequence reva[] = {
+				{ 0x80,  0x3 },
+				{ 0x294, 0x2 },
+				{ 0x80,  0x0 },
+			};
+
+			regmap_multi_reg_write(arizona->regmap, reva,
+					       ARRAY_SIZE(reva));
+		}
+
 		regulator_disable(info->micvdd);
 		pm_runtime_put(arizona->dev);
 	}
-- 
2.55.0.windows.5

