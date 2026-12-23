Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993556;
	b=vpPazxmS+3Che3ACewYTH19YieQZOIZMlADOdoi/rpmxUXtDO7OTha632gp9RAn1wXol
	 7rQKtslW0+Tii6J2nFenb5RnpwxO2Vk+k4SmASob7SywRfh8hEnJ71WpXhSjgbONgB1MI
	 UdPCqno/5OEZjOyDM4QBtHUUo8/39eGAH2UkbYgjXyI7tFDVTVRg9akAcbug6ok6ThiAS
	 7ilHkNFZohQ5sze2ethxzeJT6dP8limEm/Cdj8gAmPSvY3SUH8FB3l/ddkm2c1SfA/8K2
	 eNZWyvshakzpTJ/YDEsrHrqzxOd2gWlfzZbIci0WU81Hw45OT7qDkOra2GmaFoRMucg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wxp0BCn9RI9vh8s114zOKB/gJC+UT3ibyLLgmOQQWy0=;
	b=nighnlmxUTmeb/YFY+h01yxvYuFgHTjZXWZU0TFBOipW2K5jSdUqyIys7ER53RQ6ynrv
	 IDDEvChyUJfK1KKpXSd7tmTXtnZgGNjkdjJIizdKAA62eAfrm5VTQoV9M67RMn+/FkgJP
	 N5mewXiSFlwzhJcfQH4WS6KopZV1absdrIawj/j1IA/m3jAAdbCnLvz1PfTiwX8d08U87
	 Aa+huogyK9s4w2mG8EJy9gJTwvK4XiC87ynsGnlERrlgkxiFcPFgnjMiDw1113NpAf9cG
	 mBvQW9lvBjpMCLqL2O60B4MmpOvhTfA5IFdKXuGvA4X0QsekyADeqK4TRryww1qRHpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vw4K1oce;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07ED606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 02:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vw4K1oce
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so10699615e9.1
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 18:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993554; x=1798598354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxp0BCn9RI9vh8s114zOKB/gJC+UT3ibyLLgmOQQWy0=;
        b=vw4K1oceaW+FsnJ2UcI+DkqbxZmkUcSPmYWrT58/h0MSmuOD+sBI4kPMXMwFamGhcY
         gfBIHQSvd596sTTFX2giUnuxog5C9HCMf+wmLRgsWN2eu2i88qvDZq4B8JxjrPX7iEBs
         mozO0+BiJrs2dslxs1HZ6TAPkeMj0VLNxMRJYcU6U0aPFFuOemdjYSUiN2+AJpbFVBfc
         1pz1J/FV6mHqQWyKq6BTB4gfYM1sq0hEGLI+hSEhrGRMq4gkaRTQb510yjqd5Rc4WGPf
         QyJaxA36dViptDeZeABclz78mYxu/kpg/YEPKVDm0vZ+cN10QcmGT6T2/CdQou2wRbOf
         L4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993554; x=1798598354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wxp0BCn9RI9vh8s114zOKB/gJC+UT3ibyLLgmOQQWy0=;
        b=DZWbs6RScXMmJkm3wrsMQG/wFRpxKjssIX4m23ZCCs+sl1R4QMQ5QCH5oPtExrJaUA
         OT6J5fsQYpcr39UttgI8JJDpz76uRkzvT9gssXA/Y8psFeodGDWaR31AzCtyvJ/wTsj6
         JbnTojcgen5DkUQ7shnpgLWsPt7EKXueh6D+x/GSP8Wmx/XF+QOvXSQdr7iKQ4xhRywi
         KsYo9eKzZ61oFuHliyuP/ebQ3E6MR2J75NaIIWwLt8Wd2C19Wvr8Rl2maQK+cYJynyvr
         NWFA+rAsO5zLYAK1nCUJip3puKzIjL/u+8vc0+n04ghrAnu+pqKYPJO+mYSUHqUadA41
         yZuw==
X-Forwarded-Encrypted: i=1; AL+hErE60kkk10gkEWh0BSUCPM+fEW36CDtOgi3pfm6u6Mn2ylSPyN9WgHpcxSflpxMmof8vOikZeIK7oTSWEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBpZ6aTjtX5M7ORouOm5ltUVyms3Iq6BWkpseGpzw9rKRnElh3
	vtJfFSEE9844U9ie2ge22VXGBYrIKJoGdtGmvzY9pOpO8svwS+BkOGO3
X-Gm-Gg: AZFdTZd1zLvv5JCLq1AwVvn0jgRsRi7UbC7FfG9teMseqtfyScxSRw7MU0RDPgwvaUi
	Qe0Jp4SiY8LsqYXbEH9wsm1M5VNeqRGUBl0TW9lbKO3XHJy2WVsy+h95Z3VT+JFJaftCd+Qu6VS
	ycPCjHnrFIs7DiOWnY9H707upLAG2YsWcDuOJDs4ey6i2TlQWBy44FKM94m+F+h1DbeJGllvhm7
	IXjDvLaDUWmwgI4y55B7hAdqkrvr9LMGfiSgmlco2AUngd1G0Cij07ghLXhol3/PpRmpifBw5NH
	HVHJe5DoxanT7aPpKUGogwtR8wZBSe+mDemyonx0KWUwsqkTJ/Iy4iMOjfGOfMM6LKHWfbDN4Xt
	7ZmhK8FWDdfArrnpMYfaTMUksmGun9KTD+qeC2eOCEcwAb6nvn7KdQKs9vNta2Vc3pIuinB9pfP
	T5Er2tCeCAvAvIWmEM0YKv3bYvNvlben06gSxFJInXBU3+Zoo0zfNDhHI0pnwkg0qgWhHnnv/c2
	I0dh8sKSMUXYq25++a+hCAlsfaK6GU6NRlritLo2i5uuX3ryPU37t9Md+/bqBwm6DGdIpo49ob/
	nUEs5UoMVsy1H3dIMsCDAKv3tJ5Ll4YvWgRgStOk7EfdHfZN5crx1usc+5L8N6xtuH+UJyh2kQZ
	qVQPLEsCHNGpuNNsxNlkMCXWq6ReNBROpqIlriaE5VkHDggQe0XW2+hAV
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id 5b1f17b1804b1-4bdcf8ba046mr75119195e9.11.1797993554276;
        Tue, 22 Dec 2026 18:39:14 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:6d02:8ddc:e96a:9155:e51d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm107182315e9.0.2026.12.22.18.39.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:39:13 -0800 (PST)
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
	jekhor@gmail.com
Subject: [PATCH 4/4] ASoC: Intel: cht_rt5677: Power MICBIAS1 for headset buttons
Date: Wed, 23 Dec 2026 03:38:41 +0100
Message-ID: <20261223023842.1652671-5-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
References: <20261223023842.1652671-1-mauriziocasciano7@gmail.com>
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

On a Lenovo Yoga Book YB1-X91L, inserting a four-pole JBL headset
with no capture stream generated a spurious play/pause press on
four consecutive insertions. Each press followed jack detection
by about 79 ms.

Request MICBIAS1 through the RT5677 DAPM context when registering
the TS3A227E jack. Keeping just the MICBIAS1 widget on from another
power domain left the RT5677 core powered down on this board.
Keeping the codec active lets the switch sample a biased microphone
line even when no application is recording. Use the 50 ms settling
interval tested on this board before enabling button detection.

OpenAI Codex helped analyze the traces, implement the change,
write the changelog and run the tests.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b5630..6f4ebec 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -332,6 +332,8 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
 static int cht_rt5677_headset_init(struct snd_soc_component *component)
 {
 	struct snd_soc_card *card = component->card;
+	struct snd_soc_dapm_context *dapm;
+	struct snd_soc_dai *codec_dai;
 	struct snd_soc_jack *jack;
 	int jack_type;
 	int ret;
@@ -359,7 +361,14 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
 		return ret;
 	}
 
-	return ts3a227e_enable_jack_detect(component, jack);
+	codec_dai = snd_soc_card_get_codec_dai(card, CHT_CODEC_DAI);
+	if (!codec_dai)
+		return -ENODEV;
+
+	dapm = snd_soc_component_to_dapm(codec_dai->component);
+	/* Allow MICBIAS1 to settle before the switch samples MICP. */
+	return ts3a227e_enable_jack_detect_with_bias(component, jack, dapm,
+						    "MICBIAS1", 50);
 }
 
 static int cht_rt5677_aif1_startup(struct snd_pcm_substream *substream)
