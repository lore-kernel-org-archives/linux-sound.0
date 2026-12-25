Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238246;
	b=Q6Dnv01YEuAXALQqqUn/05f/UX79gppC8DtbwKoymEYZ0F8rPHRUBWoc0uBZw0HVQCoB
	 0Skx/p/oVypOxMyAgoxI5vF+l1mj83WfliZ6WvXujiDl1nDrxkatuhijh0Mqv0Fdm4agV
	 NTyIzQ+ICf4IsL5uIA+W8eDTxEKEEJmFyQQF0ZGScnc+oKUxQSGC4CMUX3IvJ7cAMTlKr
	 8X01rLsGh9G5YyaICnpCeRYX7aUc4S99Vxzd4NKmRHze2v2SXiNmDIfh/f9+4NFbxAMrq
	 5JJsDJHKNjElL9XbOpXfwQ0vQPKNAQvjNrzvPtxfC1RYWstsZE4e8LLXRPiGG+xX6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
	b=B1IVSG/m8CY778lozewTdIWLyTXuea0WyVNzGkkviw8QME0hFmwIHB9ylz72cZCNC6CC
	 /6t6bxiRe+9qaxPyiC24uXJAOcq2APunjbxvscZi0Phsg31fQve3uTZ1CeO35xK9wn8R2
	 DA4H1aNnpuZNpzLy16GWOnq5uTry/OpKbGMIdoI990C53itcXc9AzWPMHHlZ+K/Nlrbpl
	 y7hI23hmrpkyOruvwX/kg1Qynohf3iTOsP4hnZeNKDNv75pD0AAd75LqHucx5FAQtgwJ/
	 xM81K84D/evjE0E+zI38UNYZZPAVTphnks1ed4DtCWPxUHp+j3Goc0MetWmLGQblAUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAG+MTOS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730C4606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 22:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 730C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAG+MTOS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so20053185e9.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 14:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798238245; x=1798843045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=OAG+MTOSkYR7ei9D90WWxwp0sHqGgocfT2WUVP61lFgbUBIrlu/1TwcNC98OhmbbdL
         UqfIKf65jNGaOucxmxcJ3c4sDVnp1qWsR6EulKUJui8PDmVL8EkWjXZ3LBDvAWXkVfKE
         DbIj1K83gOVf7cVtOZnSy5KCWnqF25bauyTNEEyuM8qBxb2Y8uyh179dlF01n5D2fRam
         vJVMxZMfyrPRnYaN+8XhwWAKxn8BzZbKwwU0OLQCQFI210pe3HJTVaOzrrs0nnoWL98u
         6AUkiFuP6yAp2smMXSoPSk0bPbgd7sWad7YcHWykyd4oc+xjazLHCNjory4qKYE8SD3V
         BviA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798238245; x=1798843045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nhndOUz/a/m6sbQtnzrW22T6wCOfxs+VCeZHVK9NdJo=;
        b=xEHSdrQrHQKplln2Sx6oF1H9O9FCKpirPh9zfgIVZNuSzi3e/LcEcJ+81slDQsku3C
         U1n7Xni4lG6QOHdPR0JNMpFoXiKckGUVS9OLlpfB7TfI9B2a1krvb26UaZ2UuU4R3aGe
         NspLG05SMFehMgWIW4j2/b/cvy5l2+PcC3bt1pECyZtI9BMNdyBGIgmpzQJ+n6q3HeaE
         qesWdLn3cEf2MMTiMjODu2Y6icRB2e3/S+MMreFLA+b1560R2FUMnV0YzgUCjX2haGTP
         O/tiUFYYugFehFmCfGDs01WvCmf8rzNKSXEaW0MjG67mhBuyoDz2r4aBxIEG4UeMUB05
         RYJw==
X-Forwarded-Encrypted: i=1; AL+hErF1nyaom+JpT0WAipoZ6Dx1R0vXpDZE/Y9bUdiCafuIk1kWTpfjpa4FZ1LXJUnyK9VOKPZiRz95TPwLNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaKv7QQmBW4wP+GEAXy/Z8cop0FGMP6eFmKktky0w29bX61VUV
	A5snJjjXRhN8iAWNXbmURu3AV9fdcFpaU9l+6KyCA7fpiec6dV8DPx2A
X-Gm-Gg: AZFdTZdTMFchgu/MTgIP+n48q2wQmK0O5Hnie1V9lhfWpSSNjleS7mn+gqMP+LXB3bc
	/gkETUuD73GZxNjFjzizaNIsjOTV5GkhU3yjEyQAAgjCvvuIzGr+ocGSOUij/fB89NZEhYu/ggz
	4U4HYQSy7nl9pywEOllHL9ody1g7tY/gVhOXLVb4Y++qyJf7Y5X2Br3n84wOddiFerU8ycrXfL0
	AjvHzoA3ZZ/fLfMtf1rq3UrPMn5J3fzh5NWVBnfLLd8/bj4OFbLDWGAz9gyk8rE6n1Lx9y/jz/T
	WDjhAtAis+KmZ6gITe5ruhSt7YH9Z8z+35Pef9sX+Svu9CrOH8UcejI6hFo+hmo1cVJl9xcDZAy
	/I/hQ23hZjf5tEsKsC6Z7SQPiOpeGsBojDVHyVDEkWNjP2oZwYbvQTmwhZVjp8jt1Z6zEFhB7va
	+eleXVKPG0KRQo0eN947bF9rsoR2aSrPVeLJFlF1rRTD24WPvFUIM95+wDVUbFJQ99/chp5dFrV
	SIMWcXb7S4uq5pFvXsDhwJINV+JR1miXHI3FGOLZDWna7hb+9h4H+FRFsj8zPO8Rnw+USuIz0F3
	chiuD5Exr+ynvBfSjMMPUAXRMPYbdEq6HMxe3ehzZVbEscfqt/l8rlbc1uDZTOuT7p1qkIFTEc4
	p1nYeVrzJym/9Sb4qH4dcszMhh6U5FygvjsQ=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr224240705e9.7.1798238244708;
        Fri, 25 Dec 2026 14:37:24 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:746f:d947:3656:4878:f22a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm433222285e9.12.2026.12.25.14.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 14:37:23 -0800 (PST)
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
Subject: [PATCH v12 04/10] ASoC: ts3a227e: Restore button detection after a headset swap
Date: Fri, 25 Dec 2026 23:37:01 +0100
Message-ID: <20261225223707.128843-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
References: <20261225223707.128843-1-mauriziocasciano7@gmail.com>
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
index e54320cc4cca5..e1c9f3ca7f296 100644
--- a/sound/soc/codecs/ts3a227e.c
+++ b/sound/soc/codecs/ts3a227e.c
@@ -352,10 +352,17 @@ static int ts3a227e_update_state(struct ts3a227e *ts, unsigned int acc)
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
 
