Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313610;
	b=MmbjC9C+/7VJOGNqwdx3FW5xEnUEW8Qo1fUoaVs6VOXo8E4XiGq0g7rKd/Y277yEim/1
	 Dg8e6jiro9trFNQaPsJTPNofdbvo6JVoGCCjNmpY2p+fylvNRFJtmawmVu6LEXPksykTb
	 2AlP4GgsHkOFLmHwG5k4M5k8e2/Zq0HUqwyW+osiGac/weNOijsCCpcIeUhNKQAUXbk0V
	 Es99OhpEubStq60Ms5lOyHBsdHo4O3oF86TFKdnrFe/O2ivfnEs8QPutALnnkBl31HL7q
	 yh9sAUAtOZynT+1L4MpZ8TRJmRpG6UysorGXYFOVms2P2wlvM3PK0CEN/8KMrm9UlSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
	b=suHaLPGPBItVHlygPvicpqat/ZPlEAxoL9JJee0FKJjDVzNI+EgxWlCjel9eWjs4aDLb
	 egPa3aqEoNGB3Xy+Qm4rzFBu5M0DipiADMe7eHdfO7YajralsTnnGjlZImsNmipgTV0Jv
	 YPSnij6NODrNkCTlyokZIv6NyquVSr71JDQ50ZYDJAHnwB4Hk9wej7SEZKzJd4QeqJ+Eb
	 RIu/698jnW02eDQnFhGR9/uV5pjU98IIxQeRDPL40Gj6TiQpbYSZ/6ZWSqoQrXssuifdm
	 CI60mygbTDxmC5ZlLO47ekIyG4gRTm0MMGc0PWMUSdiKrs/zrU12Pse62oS93CPYAjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUeRss5N;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD8B606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 19:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUeRss5N
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26447465e9.2
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 11:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313608; x=1798918408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=sUeRss5NWUqeyEAotVuhUUFMtTX2YYURrqzhH6KUXXPxiun3fgE1DeRtpKBI6HLMK0
         6nGTuzPbXUCgIwdKBHIxAsp1xLdnVkFXBp1x4D+I9wOh4PW0jRr9xHUcwRkb2LC9d8gz
         DFmDM0bAIC89p/69mPgHu+O4gzLto97Z1U2fsK0IXimdvgTBLIn7vl4/QC32Mi05g/KX
         /BjgTEO4oRyO5DrEQmKUr84tL9/6VMgZYg7n18eVyajkgklZ7JeHgcoYtSZlSQsXmhXk
         JqEz5f7l4Gx+8I5ALqW3l4XfSu5srW6ni/ZdVZE61NySJaO+MdEFx2YxHp4bGQgKg60Y
         fR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313608; x=1798918408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=Mm/2cIBKiLkw3DL3eyCPTXGQi7OYz0wiOaCUcj9kKxNPS3UF6PFxkaQdvTdMwmVNLg
         b2gnZNVTv2xLSYNp3i75zJu59dEgeA5zSOwsjTSggrXTsgVtTqBcg/C0DvlvlH6VFw3L
         oKG+3URSP4xQXcnFQm7+ayS2Wq9rmJ0eFNfnENkiVSxkAwF9A63HyJAfZnwKDUnzcmv/
         57TTLqmpP9patLoipiaxp4b09PB0wi8HCexxNWU0/FqrOEVFYxBXgfmd2xDUp84ghA6O
         ECtrNt5CXMEWy5msRjsp8Y0tnqeMsLRjhSPIfG66cEQgDmXM/lUHqLi8qyqxS4V5RaPp
         Xq9A==
X-Forwarded-Encrypted: i=1; AL+hErHncOZ4abk6nxKhQEmmk0w82r/nO76OcoHuRHz3uck2tBrhF7D27HwL4y9x36eBcfnUzrfqzvcGrrCJjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpVJBO9P+ZwXLVK7muM+nii6Rm2kOnDSQCaCDDzo/gFSz7ku5+
	oP1mvC05MA37BOiRLHPPkXC3zXeCZl8a+JocypwqyPCHntJZdIwUehbX
X-Gm-Gg: AZFdTZeTY5jvmIpe7QItfZct4YsQEcGadyM897UZoly2TdraKfkP+LLWDNB1KeVJ5oU
	2kO+vURpH+NTGqc0U9K2Xt6RsX6UUdXZrZf6hn5mNxm4mSOnBIFopvLWQrM9EYmmTJ8A5OJ+uC+
	Y3HHC1EYol6krPbvnC0nO2hXby/484lkMTgpG8KbgO/g0Rl1wOMFHOUfxb9EmSQkycPdfLppVog
	EG9a6qYXwfUCJEzc8DnDLi3HJ0OXQ3WEbSAMoqABDHrqcKq676kTok96ARUSKmb/Xt5+rRQ4Ybn
	5hUd1qtVqGfH2t3RO6BTg3ppFT1G5TtadCvK3kAvzRbzh7m0LF9rXaArFCo2lOVRqTKjoXK9rfF
	wt1K717N5224SaUSMWFG+Q2ZgVIgZy+M5S/NJQ4IYcB4TMSSxOHzTN0i6Q2cH0zMTO2mFA4P/N4
	KDIEHZXRL6EhZFFRnhbE480Xt9kAWWW3eNgarhaxMFrmEDx0nk/nZ6fgVHKzS3I81BI0+n3h3hy
	7o3Bqq6qiO9QuaPBYRGo+tBPeGnsRO5/DLs7wiIu8w3vYM405439NxLKZW/ks/mltBC3b1rhUrB
	T1WKXU4VjJMqUa0ybjEuWXgMqP8HO+FFn33/BiAxKRHfI/MeOKzCUCDYRfQU3EfkfBnRlNMTfGn
	eAD8tJlgjK8lP/qYkSmbevhvLEcvwE8pKaRs=
X-Received: by 2002:a05:600c:524e:b0:4bd:c9a2:a631 with SMTP id 5b1f17b1804b1-4bdcf8d77e8mr262831585e9.24.1798313608038;
        Sat, 26 Dec 2026 11:33:28 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm23235207f8f.29.2026.12.26.11.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:33:27 -0800 (PST)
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
Subject: [PATCH v18 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 20:31:24 +0100
Message-ID: <20261226193124.1454905-12-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
References: <20261226193124.1454905-1-mauriziocasciano7@gmail.com>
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

The codec may apply a GPIO write even when the bus reports an
error. The headphone path then leaves the amplifier enabled.
The speaker path turns off the boost but can leave the second
enable asserted.

Drive the affected enable low after an ambiguous error. Preserve
the original error and warn if cleanup fails. Always attempt to
disable the boost even if the second GPIO cannot be cleared.

Fault injection in the DAPM callbacks reproduced both cases and
checked recovery on the next power cycle. OpenAI Codex assisted
with the change, testing and description.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 47ba0217fcddfb9ff38f87940c89a445a91e1db3..6d9735989e1bab0ce4129530a887578ec7631c82 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,9 +128,17 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 {
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
-
-	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
-					 SND_SOC_DAPM_EVENT_ON(event));
+	bool enable = SND_SOC_DAPM_EVENT_ON(event);
+	int ret, err;
+
+	ret = gpiod_set_value_cansleep(ctx->gpio_hp_en, enable);
+	if (ret && enable) {
+		/* The failed write may have reached the codec. */
+		err = gpiod_set_value_cansleep(ctx->gpio_hp_en, 0);
+		if (err)
+			dev_warn(card->dev, "disabling headphone GPIO failed: %d\n", err);
+	}
+	return ret;
 }
 
 static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
@@ -163,8 +171,13 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 		goto disable_boost;
 
 	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
-	if (ret)
+	if (ret) {
+		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		if (rollback_ret)
+			dev_warn(card->dev, "disabling speaker GPIO failed: %d\n",
+				 rollback_ret);
 		goto disable_boost;
+	}
 
 	msleep(50);
 
