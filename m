Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318177;
	b=WHMa16Pd0Qxc3DHA7XQ5hf4WBD0ZbIKn2dt38AbDIzru0Z1gYMSAY/H5htde+pScS+4v
	 n2vWxU5Q8s/Pygn3hDccyVIqrn0Vur385SNnvHp3f1/31OmrS6YxOx4mumRo2M2vxTjds
	 m5/3SXYGcP4d97HBgdoTnWEBblGX7bW+6JemSQDIC5cMvdBpWLkw78XrVvtfaTanRRVDa
	 cJV43PPIWUHfTF4ONHmAFYPEeOyZIHzd007rFcqaiYD5xuJezfG5v2yOAOzNE6U727DkR
	 pnS5wsOOrrEE7L8wtPt/lZBNBcIXkh3uNi9ee3mMK7ZchZX+GgV5uHrcJOsD/Hyo7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Nd+uJwizQgC2NbKZNhE1fR6EH615txVWy4hoFy5wds=;
	b=eLcrAMCJvI8QajCYK4ImTVj5/UKbgb6Nxu7RnPAuUkHg3LA/F7fEnKlHJ8MzinbL7mpw
	 fSO7DLdx1M9FUimVPtPCFGXH7oJPJHxkfoqNKNg6RfeTd0EhSsUbTDQ8L2OxjApeTbIrU
	 p6yI2bHlsRRj4YQabgCLUYbm1/e9qnc8IydYPpwBOr40OIcDvE3UggmgHof9J9FCI4vZ5
	 WTQTTQsNXn7HAMYBjnfWf/h6xaG+7CAWibrpSaH1wijUFl8+lfuryj0VwPAAmPDSA+Ckr
	 Syv1dlDQFdrio6qli+N3JLICPAAVGJxacB4oSpUFf8Cb4EucImh6Tkrt2kxSyDGMp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIHxla2Z;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56FA606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIHxla2Z
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2295895f8f.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318175; x=1798922975; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Nd+uJwizQgC2NbKZNhE1fR6EH615txVWy4hoFy5wds=;
        b=QIHxla2Z78vicA0C1zglUWfF+idfrH9ZLGYB8IlOOj1UcqTcylFLnfp2tCVSfea7zv
         Qo0No0g/tj7NUH6bFhkjb7es0j5DCKQikdux3Wy2v3UHP5e0GdrA/P3fi/jV75ieWQ3w
         bAFKVeF6LaQsOJSJ1Q8wZCiFaAVPVz3VzMb2TWiqidCvnIPEI/Ox7d+saMm7S47M9Ub3
         JSy884f9rGHwd3uIiIhi20zQ781BRQ6ESmLADA6BXow3jZPTussTXx5pfhA0g7/cfAGl
         PmYGjv5Fuy/IqDDUGkU8M3VQSjnxQT1mEfC53izvT58Sp9FnCvEEOdWmDpYPHQPFKqeG
         tK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318175; x=1798922975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Nd+uJwizQgC2NbKZNhE1fR6EH615txVWy4hoFy5wds=;
        b=vgAamH0tZ1sXK49NJ/6VPsUBqq9NVxEJ+2iN62LDyNSedxdkfqJFe88wmJRMz/DF4t
         WzbV2hUOvs4ckf470nxeOFzSNwGhQg1F4i6dKhzgf0/BVf69qj37CBL+kdJnVrOhZYiB
         /HLFvmv/LLMWRg/x7/KZuTXYy9WHFdcpwlDLxTCUCb0pfkS5IhPJYSDu7zgJL5jL+vWC
         xjCZ85CikgLk1tEd6881i2hogX/ER/FAkeXvfuEmbgGOlIQfx8UthTDCl2h+hj06PCJ2
         t7xYMxSlpusMc+lnk0/ygcvdo/Jo35XuKmeHIPkWCY4aS0Xs14NYNndW9GnMoa55fRgJ
         RvtQ==
X-Forwarded-Encrypted: i=1; AL+hErGmT89377AX1PkB7hJEAwGgbAWBDGQDVSsPHEori/EjdkCMkFbISx8Oo6d7c9oiRVWhQ+7G8//7NitLRQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEj13bX+qGfbIiUcmLO/AOhGUtZrQkPHLn4pfIt15JEh1SQWFAq
	OPvkh4r2y/VBB4E1goY6yiLIazdyt0jvQX/s4O81XlVp1YvAemEJbPFQ
X-Gm-Gg: AZFdTZfrdMm8WmrxcDf1jZIusTmZchXsTxkqaEyLrF/D5U0PmnG2Ze4bq7z4ftkOT74
	WZ2KbhUuHncUHwTDgJpmu9zTLd+316Q0jsCBsMQMF/bMmE4V6hv7Ta0cyIasCt9r0z2lNOQlMx0
	9TA81tDQ9hgFMc+AcQsNkkRUZbMdnflClLzEr0F0K9fXWrLe3pfsD14I2jH8eVp6Z2ya2CgVDE6
	ToTQZpZBjahCi5zrBrVH0buSaPG4k8jAj8rV/H2aXRZSCAPS6qlGBZlgswrXEPG46qjMETsFXsw
	Vh6YYEfWkqOwfk+SLsWDc0LpOWVYUK0G2sF7vSNMgdxV05DdGaI1KtlMN+EhSaWEyGMldmEDNFH
	RSthRYJvpl1a8Xgm+aCXFEFIxE5JYY5LTF3U+Fma7tXZHrJXjI5+CAdamTZOa1lQhJOPCuk4aQn
	usJjhRsI8JXnhYlX5hhvyKzAAjYJ4aZ6obCGDmDep860Pi/k94X5Lj57UPW5+sU0QFNKUnxwByc
	OPDhGpH0y4rBx4M2F/GmEb3iCzr01yNOKqTSMsbf3oP/FAUMxXdSqwxj/3WjTWYMhCJUld8YEKs
	jho0gv3/3Teq0rCVo7Th6lsqQZ8mAuk6GzZLmVf9r59TPwbf5bsNZKXEAQmRx1Hnk6RoBtFGT3D
	1V50hr5qcxiIRk3e5Uswkr9OeDHIz8pZ9WMU=
X-Received: by 2002:a05:6000:2385:b0:4eb:65e7:b4c6 with SMTP id ffacd0b85a97d-4effe7bd4cfmr25769364f8f.25.1798318175020;
        Sat, 26 Dec 2026 12:49:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:34 -0800 (PST)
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
Subject: [PATCH v19 05/12] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Sat, 26 Dec 2026 21:49:07 +0100
Message-ID: <20261226204914.1546866-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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
index 31608d3bad46efad76066ff0d15a827da55c5554..b4ff3791abe456440f855c54090867e440b16f65 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -357,10 +357,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
