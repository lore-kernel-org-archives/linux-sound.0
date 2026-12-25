Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207564;
	b=P3gomvRADdqvRYQNfkO3De9MOYa2VoxpvmKiZI8Vg3xbRDvZdqkXoVR7psKHQu5/a1pz
	 m3xgciOt4wWPtOAV2d70at9i55MSfHVWX52jDxK0dS5g0kYc0q6NZJlxhkKHBZT/7TYp4
	 B3/V1HgkA5ExDVRQqeBiuFLaqmz9uEcaGiAIqax8uTq+jOGQ+0kcba4zkVPcEVCMdk3Cw
	 eGVhcZcLEJ3I5Bs64LWk8BHXrlEhngLti/BKrhtTO6HtsLzIKr64OP57du828zkRK9uex
	 dzESvMw3siW/5aiClM3V6hfsBbTUdQ0QUKahPuNRbF0N3Nz6KTw1rG0hb1Kbl0UXZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v7ylSS1PtIhJ5SKmwp4cMIKZ8X5yu7RAWorch8CHxQE=;
	b=jxz5Id4xB6g6Eh+I90OC9ptywICpyVS8y7hatffT3CoV3nuTShtpAhqHQbDKz35rtiuT
	 al0c68PISZ7PfNBR15NRSk16w/+W+b7YRXgPQa9vscVSX0AiXtEjIsOIcX54Tnwe37EPx
	 Ee+sVKfDGsZ62vA4Q6kGV/3OKfoYgAe3VLV191FHuYzTcUxolb/V7V3mvvkxM5tYqlZSv
	 puWt65SmC6xFhGErDwzDteULHoJoc88o2dazEQw7cjp+bQlFEyUYW3rUR3YeGLJijN9df
	 ZbJXrl5FShkdRT4KdcXshJ+fwSoyZtby6DrnfsgPESNS2OZfJh2S1MWqBO+AtQOnd0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlPQS81w;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D12606A324
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D12606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZlPQS81w
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2775554f8f.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 06:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207562; x=1798812362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7ylSS1PtIhJ5SKmwp4cMIKZ8X5yu7RAWorch8CHxQE=;
        b=ZlPQS81wqslmRaBT9c/fvTvDKy/GYwIuJdlDRk0pr0d97r2xdftaKUWBZ+A87v+2TL
         rsKECoTCAirRs7uzzcYzo+hB7qVvPmTc94p3WnGiEju18RFiVFyjNLJCiFj3CdVJFCnL
         2KgDJgeCINt4/IGfbmjJA5uGqNfIvqGRHKce24O7pf/F0wQGmiLcNxIdmntBxlqcCpwk
         hP8/HEq/32qV9KISDWGNDG539kwBJyJo12xYX/oz0ix0hV1KttfDfiGnEKqiSSDj6G8v
         LMhQ0Jb+hIkVl2/c8qz7lh00uNali+PL06c+qPLhN5XlPSeLBUgK70E4LWuq23yjUhhV
         3xBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207562; x=1798812362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v7ylSS1PtIhJ5SKmwp4cMIKZ8X5yu7RAWorch8CHxQE=;
        b=gvz7NDJ+pnPPQ83kvLI+IxlHsZVDu6q78MnS6j5iAk7roNPNSsmym3bR25CgjSHjZ/
         Mu4Z0ErSX5Bns7sWFwBkNSD5tWGvGpJN9j1pL9eKzK3YWT2k9ZrOhK2alRXRtnQc4m1J
         NX1HxkZxjUoCYO+udyj4+2A2eEKRaVi5Hh+8L4n68oh/t3NHN4nHeMaL3ETgrVZ791xE
         grZxWT1t2yshyBJ7As59YMAWD+wwGkpvGnlmpKcr7nZpm7XTAEwqV+4Nki8cnl1NFPlo
         KV/7Ojey0AchNmGzMEhhLfYBKaKR2vWHKaeFGBpFJ3iZ3E9G30irQUZJDx/6HWftxZmO
         H3bQ==
X-Forwarded-Encrypted: i=1; AL+hErFmQGrwd38xMQr9lyS0zZfNg4EHm1xMmJrjQQGm0D7xiBwQZh/JzDY3QxatUJidkGAefv0oZmPvX2DAGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEojZSSwEnPxKFXyRYJ3j67NSJ0sAMECoTFRa7TaBLhl0P2e3Uj
	sJ50pFtJm+gGzaQoffBUMot/fiszjxVkgz28+iFjjUKVBBF+fJx9hba4
X-Gm-Gg: AZFdTZduNv25LIyP6Lbe5dLiQLf/hZMLB0Yx5kUdZjcjvK7EBMy1UB4WiDYbznSiuob
	s6sxNGSpscgb80lawHWZLZKrYUHPjXRtE2LRilf2ZP7ei9qD8hFq3c+LqFf2RjtGPl++zU0BOj9
	y9FrOUqMfDOqK9UEuEgYZ05mTrx6mHT3JOQc5IT7MV3NLD65xC/d9/pQUqoZ705MVaVU6bV+UfN
	aOZZiGWot05a6bjeUPlLzDFnjIkqnZ7F09gcele0txmxT9xECRsI4B7YSeRksX6wlGTXU3VVugW
	xsYt840/oieJPBYgNh8DQ53SMCPB6cxtC1aCg9UAq0F2uq1eLxj0BS9Vudpj05FYs55V90MzQ+4
	hikHgZ5ut3PvzbXZI1i5h7y/qxKE+fn8Mu87hmNrLnf1hmB/3Rv94UkKI8ORREHd6vckJg5ueZN
	tPw/yPkMXFlZZs3Gg3+vjb3SiF/RVCzAPJOJAaQsMN4vjDTpaq+mPBki/94H9rPs+LsSllxK6rF
	hbMC5lWrywDllDXqDCM/FngAKPD/PVrgH1H39VOcutXmlD/y/L7y5hvLdwGgCUWh51wK5nAYBmb
	wramG8QicRalz88+8nkeWMGH7yNOqSDgHwJX035ipEvOPNoXmJO4VYRXsfsGXE9ZsZGN+rclTUB
	r9h9SCu9sAXCq8muwY0VkmeQfqYDcvO/xE5ztEGEsxwrBSv4Qf79l
X-Received: by 2002:a05:6000:4387:b0:4ef:f1e5:f376 with SMTP id ffacd0b85a97d-4f00dc0457fmr19586506f8f.39.1798207561906;
        Fri, 25 Dec 2026 06:06:01 -0800 (PST)
Received: from 1Z10 ([151.57.166.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm20778736f8f.18.2026.12.25.06.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:06:01 -0800 (PST)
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
Subject: [PATCH v9 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 15:05:39 +0100
Message-ID: <20261225140546.445667-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
References: <20261225140546.445667-1-mauriziocasciano7@gmail.com>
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
index eacc9da2feac2..a738e8c8f501f 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -322,10 +322,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 	if (ret && mic)
