Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728624;
	b=PN94HZOe9huunVpbiw9OnFTROPNYWlGTgK2g1D+W+IfK4b4ujxhHuJ1RnG4M+w5GQT5A
	 9lbNlBTgPJBdTKH34m5iRjljrfjz4HPL9kv0CN0nXJApmsjeudL6S0en0HFKUsfc7jxVf
	 foYqYIqMeV1VrQy3eyF6mLalnI2KwW1UB2T4KN+yaEx4AOtxpNpvRbyJ87gqBOz8bFwop
	 LL9D9RNlFl806koMsJAuA48zsyoAtnvtzWpRlNc8KRzOTGmq4TjYNtsSQhlExAbQsfbk7
	 egnrAlY6gt4SwZeeApnTVgNXDzPeyW47r2fWbqiewAxXJ7mMX2rOmkg/1CHhc3UJwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aR69t2fhmu7rNpwaRI/HDTybPbDoxy1SVFfT+UbdVWw=;
	b=RmVWw0/lwUijwvF9tw3IXKLeb+Qbfafx0Cq5whijN5AXApcbNoQKHoKk22vOSsFJBguS
	 AOckhXdAK1S4uTfdUNSrxrFNEDul7pj430gwMhb3Z8NrNxmtW4CVOZAOgwkU2kDy4aO9W
	 IIUUc3EFJ+PgfYb4wys8FIWub+HNkMSdsAvJvuXXA24Xz1gr513ibwYzKbUT0qbQHL3al
	 WNn67jVnxFf2ciI1TYzkA808jB59QEv/+Swa9tmpEYsHne8Mq6a1u5PdNqaYoAzRbcPk8
	 AZdiloYz5tYhJWjnhc/JL2UCmHfUZC6LGybMEqNdtxE3xjg1W+T7z8ujUP8cVLM8jIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQwhGdZJ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EDB606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6EDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQwhGdZJ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03eeda984so25288175ad.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728623; x=1797333423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aR69t2fhmu7rNpwaRI/HDTybPbDoxy1SVFfT+UbdVWw=;
        b=dQwhGdZJy+hAYg5v3jzpgrvdH9EDci7F6YLv3tGuSLybR4GDEx9MRGtXNgQm6TVn5+
         5EA2BFIWmvGhF2aHInugdWc+2tDjM4/hlkJfwXNobRoXq3kV8SIBpOE/OzCLPf9BQ1fl
         u4QRXuhsg/uiXriYa3sx9BxQ9Gw1gEgP8Eg7zEBu0uFfcAZPBT94prty7LxffqezEgp6
         sW2Ke9IZ8py4KpaZTPL6o6y5ISSBWlB4GbInf5z9v2s5mAbFlCivorvVBa6am+hSR3O4
         PLWKNJ61ZTd9k7Rfa5E15d17Ovz8LWP1XZ7Wb8yv5Br+l9wC3kQxiZRVRtRH57cAH+aV
         9sGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728623; x=1797333423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aR69t2fhmu7rNpwaRI/HDTybPbDoxy1SVFfT+UbdVWw=;
        b=Z+XxpD3nTx7KfD8iuA5Mm0QKqwTn+kLgehSh1Q/hQ2S/nTROqhJ4CwMPPnS7hRLoQ7
         ZXzFTyT1ktR+cBsYtCh38I4wl3xXvnXGAZLIGGhdm8wz12XOVQrIXJAcysd/G0vioMjI
         tnIBXKlv5r5RdI9FsIB3dgQX1H27R5mWr3/dKU0v1p2WVP5bc3SqDXmZxo31r0VpSJAk
         AJkOeQpUQJoV6LRcojIwT8b0KjWeGdwIxVUvKmH+5szKYM+oFjC+LQzHmZQeoBeUdaEn
         Zgmb+PeXsJVB2xymIya0iEymPEtEdFRePlombsoNjp+ygezY+6oahR3M7poDxEVru2nQ
         uOHg==
X-Forwarded-Encrypted: i=1; AL+hErH9nfrtdhRKjvkY3pbolvxAyHXt39LcmgwxSbXVYRh+dC1grFLUxMlhR3vZr+0cZDpd5MrFnjNLMgc5bA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGq9WtYk+K0nyRYBqBmxuVZi4hhOwBH2YGbUI0sMw5ejgU7vcH
	JCa9XYyVr0+2fZR6LXtEhVUU+fu9BqHj4WDRvD4vNOZidw3HW6WGrMjt
X-Gm-Gg: AZFdTZftfUcTdgfvZMGx2g11nPFqC/rg/XXsDf+PeTMZwXPQbKCBIxW8tKIkemOd6oL
	ala1CFleAkHf9pXCcrwFmIzEjG2OtQddpNfsMJAczAV67R449BJAd6QBuskGGDNCDQsOMK6L3ka
	CreeHb4OkQ7lZb7g1CcMQGo7Thclie0guDLrUiqI0MzXF1D2VmsoX5CncAoMwttpK+y+4B0VNX0
	/FKpAetwNTJakJ7ZjerjSB3dtENAbszwkA+Y7zJamVaMh1/gw37mKdMi5UBA2gLOxQ8/Q0jiUox
	Gkaar8wVbrAZx1b1wO0KSVg2BNxc4iRsszrz6x2+Vi3Jq0ESvEK92mZMyDZ8zjeTIYjrU3cl0gA
	84p/sGJonN1lhqanFZXxGb8ubt7Izm8n4jZ2wcri8mlLcp9KhzW1H+KTLXhbti7v3I6uCZP8wKK
	RhR33TA1GteTTflT3j+ELkGpu8F2A1gcbJ6dPjp5hV19duGuOYjqM/xcUGQCmgLwIMiAMc0M0oN
	6gPuKT4Z61GdIIAwlggxFGmRgWBCZccIUqzBGLaSZCa3IUFAtwnSfapOlyDe5z8AH+htr7c4rr4
	diOx0R1anlkj+4jIJ2sJbbCoD99beCx6jtIKNfdANKIXs0vqJELUPuGDvhuDjV/MCnGbGDzaZvp
	M5kaxjt42ak9Lwhzl/jnCLI13TOLbHIwBxuQgpyGeE7WpAmAqpbZDmkHVc5ebFw==
X-Received: by 2002:a17:903:2a8b:b0:2f0:2c63:69b2 with SMTP id d9443c01a7336-2f1ba146755mr137671255ad.16.1796728623298;
        Tue, 08 Dec 2026 03:17:03 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:02 -0800 (PST)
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
Subject: [PATCH v3 5/5] ASoC: Intel: bytcr_wm5102: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:16:22 +0800
Message-ID: <20261208111622.1453-6-shyckless@gmail.com>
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

byt_wm5102_init() enables jack detection on the codec with
snd_soc_component_set_jack(), but nothing disables it again. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

For the arizona codecs, jack detection keeps the jack, MICDET and HPDET
interrupts of the MFD requested and reports events to priv->jack. When
the card is unbound, the snd_jack behind priv->jack is freed with it,
and when the machine driver is unbound, priv->jack itself is freed too.
A later plug or unplug event can then report to freed memory.

Add an exit callback to the dai_link that clears the jack again, like
the init callback sets it.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcr_wm5102.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_wm5102.c b/sound/soc/intel/boards/bytcr_wm5102.c
index 9bccaccd6a7b..8a93282d2ed7 100644
--- a/sound/soc/intel/boards/bytcr_wm5102.c
+++ b/sound/soc/intel/boards/bytcr_wm5102.c
@@ -375,6 +375,13 @@ static int byt_wm5102_init(struct snd_soc_pcm_runtime *runtime)
 	return 0;
 }
 
+static void byt_wm5102_exit(struct snd_soc_pcm_runtime *runtime)
+{
+	struct snd_soc_component *component = snd_soc_rtd_to_codec(runtime, 0)->component;
+
+	snd_soc_component_set_jack(component, NULL, NULL);
+}
+
 static int byt_wm5102_codec_fixup(struct snd_soc_pcm_runtime *rtd,
 				  struct snd_pcm_hw_params *params)
 {
@@ -490,6 +497,7 @@ static struct snd_soc_dai_link byt_wm5102_dais[] = {
 						| SND_SOC_DAIFMT_CBC_CFC,
 		.be_hw_params_fixup = byt_wm5102_codec_fixup,
 		.init = byt_wm5102_init,
+		.exit = byt_wm5102_exit,
 		SND_SOC_DAILINK_REG(ssp0_port, ssp0_codec, platform),
 	},
 };
-- 
2.55.0.windows.5

