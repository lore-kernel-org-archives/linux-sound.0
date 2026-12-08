Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728670;
	b=4tOlY64FfOjLHiiSYSkzM0zWboD+eZrnOovKoMxremkUfKEV6V5qj87uaBeDOll414Tz
	 gSto0vGh7gAvZgvyxv/Xrt798WSMZ3s/6+/3WyMRL9qgQJv8iK9WhR64A40qQxvNZbNHa
	 87MYss0TTIWDwXs4YdFPjWv7HCHL2R7zfYnOQcXPD59LIIloQyZv2yZY7HoTl2xUrz/kQ
	 YNc2E0sZe3sMmL92zHmBg3UkD+HRF3L21UV+ZriQRtTVR98f6N87iuBZZM4bs1q+kggXp
	 De+34u7S2ay67VYUeV7QmnSB0rg+88vV1gbjpenWVvqSnnc1HwDh1CRyFWUoTU4e4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RN4St47ISQ3xdmEXp9gXys9BRMGmpqzW6b5rz8YRir0=;
	b=yu4qBnCazGfSaOf/uGGbJ1vLoZs3OidOCZbDy8bXd8m2sn/nbCYYbzfJNgXXXQJO69mV
	 Pd4BtZYtQnBhWCFc2R9N/pmNZ0aeIpZ1WBjLKaApSTl7wonRlfTTk0UeohXdJQzuEcOcU
	 yH41PDR/hxwxb6R1+kd9A54IdVdJzza2tMmnEbptN9BKoiaKnKqIfWNjh/qj3FddNQwqC
	 TObsqElGlI5OsiP26mquu1ybQAkV370tS1XyeaYtUt/tkEAVOgOVJ3FZzyC+YYW0lgWW8
	 SpzD0Ilc0qspGB9D2h7Cu32kuMGiOG5wmqfBc9Ci+r96p3Bgjd5j3LkyXCSdZGaIuFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV669wfj;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10059606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10059606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV669wfj
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b6b22be970so1794126b3a.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728669; x=1797333469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RN4St47ISQ3xdmEXp9gXys9BRMGmpqzW6b5rz8YRir0=;
        b=XV669wfjlfitqL9gFgehCzPph0FT4fMbEZLincfMYfKZP9NGW6d0vPUKUYxkQqwSnx
         WLKTN3fTql3E20+9R7LycQ/t/49r4IImoobbMv4TnYv8DUgJMouXLiTNfMj2CnI0QmVC
         WOCZGqMT/CgDa7okTG3i9LkfQzcV1cScFRr/WjAFAuu6JF2jJGwch3RoitEcX/YBQwXH
         buGL16rLRLkVJytTHMQoytvepSLszuovGQ4CpYUyxK2khB0pp3EfP8Pqht2o0a0ymnfd
         z3QcgJnBTTWkuWNc1yDtbjNUlMtivsJJQ3WGwaJ0tb59cjxbW2yk5n4q8HAN9hhV0sBP
         eDLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728669; x=1797333469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RN4St47ISQ3xdmEXp9gXys9BRMGmpqzW6b5rz8YRir0=;
        b=WPv1lNdpASj1ZcPmuX78/Hgj2mJbOrVhQCqhaK1Jpod7aBFY10BO0ft25nfN+eafeq
         mmzDfEK4/nyfQptiI3efu6Y8CMlYpQOf9qOk/p84oJnxxMBcUYSzCWOuxnmV8SklDXOI
         NF4wHJCiBODbJBXqpZ1LwjA77+3pWsecZwaUPk1MsFWTuTpn1qK+bhYNnNw/eCuryXJc
         kzb3zBDT6zvHzGeM/MWFwr/OBF2wg+9Uv1HArKiv0dwWhlPx8zxPUuL2LArnpNwGD1rc
         yQ2cUborMIS6XewDfAoebme4bna2o9R6zNyhlXXKMb1TTTOQ3R1D0U+WGm4meVDdvT4E
         4XPw==
X-Forwarded-Encrypted: i=1; AL+hErHEZbtidRhekp0VzY1X9pChjIXfYWW2c6pAfxC21Z3hzdHYwZc4t2EDtn+GwvM3k2EkRUJsGDBrCh6cig==@vger.kernel.org
X-Gm-Message-State: APuU4Z8x9mod0qgjGgD9X6gVlit1XnV66b2NWuV3vo+vGOCKBl23uDb0
	9qBeBA0l4UEJyUGkSw2j+at6V+YAkNbst9d1GLuuuYTZgx3uJ56IOIUt
X-Gm-Gg: AZFdTZdSFCkj4I3/1P/c0uR7BirXuWMC/rxLyVMZh73dEKwN7HSs8OjO/FtauGZxnCR
	MOMGIYtQKs2JT8qU9B7qvy+uz19UAA5wo/siq87fxpYa6dN6BNVZJoC1/CLEEAshmrgJ6wUmhKC
	guOoULdttWdEyAC3BeLmFNZdKlEgFbomJIZaojuwQhUTTUWt/TwELSjA4+LxebIh8sFDlWS9UNY
	THmn0vQqjHNZSoSxrmQj4iOXbK2/bPWaZFDz4rbiHDOcRR8RcuuJYT8jlXlC5BorO8Bog2z8nuj
	R5kKAGOp4f8Z6PIYOEsjMZ7H82Y5rfkDbYHpnqYJgWdf/BFTqMQKp3BwndeGDufMB55gLY01MBF
	27Bc4WAfMp2BAtY4XAZ/q6uMf8DCwmgvppXNi6DuF01P6EleCiaR8YAfwTLh/ZFjbNRKifQ8hAu
	QO2QOdA0fOUyql5dg2w7TcV864fCZwSBmjQVsbkgMD3htVyPV7XD9+YQ+fwjL7bCFsBghF6DNXI
	t6vaKKi7NlkBNkb10lda+zShUcR6TWRmgAe+rJZCmJH1QAtXaPq5EeGe1OVMz6ZCcPEvAuS1SRR
	nPN5ny07zxHiepgb7Ht4TZY23FprG7CCrZANV1BZ9U9pcL0CqqvbqfOPkcP3OLMSODkHzXcJuCt
	qwAHV8BYlD+1GXHnkbZ2BIZyiX5N0XNWAYolCYsusI6xBPKaVqL0tfwlcOE4cvgc=
X-Received: by 2002:a05:6a00:3924:b0:89a:19ae:10e7 with SMTP id d2e1a72fcca58-8de2def1bacmr12722451b3a.42.1796728669394;
        Tue, 08 Dec 2026 03:17:49 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:48 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] ASoC: Intel: bytcr_rt5651: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:17 +0800
Message-ID: <20261208111717.1433-5-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111717.1433-1-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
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

byt_rt5651_init() enables jack detection on the codec with
snd_soc_component_set_jack() when a jack-detect source is configured or
an hp-detect GPIO is present. The driver clears the jack again on
suspend in the jack-detect source case, but the dai_link has no exit
callback. The ASoC core used to call set_jack(NULL) when removing a
component, until commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

Without it, the rt5651 keeps its jack interrupt and work running and
reports to priv->jack after the card is unbound, when the snd_jack
behind it has been freed, and after the machine driver is unbound, when
priv->jack and the hp-detect GPIO, which is devm-managed on the machine
device, have been freed.

Add an exit callback that clears the jack, under the same condition as
in byt_rt5651_init(). rt5651_set_jack(NULL) disables the codec IRQ
unconditionally, so it must not be called if jack detection was never
enabled.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcr_rt5651.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/intel/boards/bytcr_rt5651.c b/sound/soc/intel/boards/bytcr_rt5651.c
index a307053fcfac..91534febd332 100644
--- a/sound/soc/intel/boards/bytcr_rt5651.c
+++ b/sound/soc/intel/boards/bytcr_rt5651.c
@@ -709,6 +709,15 @@ static int byt_rt5651_init(struct snd_soc_pcm_runtime *runtime)
 	return 0;
 }
 
+static void byt_rt5651_exit(struct snd_soc_pcm_runtime *runtime)
+{
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
+	struct byt_rt5651_private *priv = snd_soc_card_get_drvdata(runtime->card);
+
+	if (BYT_RT5651_JDSRC(byt_rt5651_quirk) || priv->hp_detect)
+		snd_soc_component_set_jack(codec, NULL, NULL);
+}
+
 static int byt_rt5651_codec_fixup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_pcm_hw_params *params)
 {
@@ -827,6 +836,7 @@ static struct snd_soc_dai_link byt_rt5651_dais[] = {
 						| SND_SOC_DAIFMT_CBC_CFC,
 		.be_hw_params_fixup = byt_rt5651_codec_fixup,
 		.init = byt_rt5651_init,
+		.exit = byt_rt5651_exit,
 		.ops = &byt_rt5651_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
 	},
-- 
2.55.0.windows.5

