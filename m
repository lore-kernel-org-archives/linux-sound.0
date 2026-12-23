Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031676;
	b=ICBs47f5p0HuIBTE67NCKWVpNr0gNAwsqqA3HdpILIvsxQsoDbKTaNlawj3++EUJcVSZ
	 lk2q8gpNFwBvUSRcs032gjD8pKoYZ+1WIMNtlzvOZsASKMwcHMSZfbF6B9+wV7Q7+S3um
	 fxWN2m7QJxlv342QJxj3ZGu+wpXaUDY1STeGWC1waE07vS1UZPuzFh81sxQgeFHYkhsYW
	 sMLQOLmSYsU9hJ3BmRPGOX5IPat1VwH5Yu8myGHxDn2WGVx5nl+FxekUZtLmMULWCYAef
	 1S1TJWt4k9fTU2TNY/kvBZiK7V6ANLdWdtnWAMNBpT+zOexaJaVu0NMB858dx6S0AyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztkqyd/4OndQC/u8Yff1FGGTGpFNNNbr8M6QEGYK0ms=;
	b=yPs3rXcOHNmB6mD1uEzNr70Fkeu5yCOcSAS5WFhJ2j2P9AlojjgcJQ3gGy8JBRyDtOzo
	 1hgFmF34tBkk34yJlrSyk+0W3gxPxTKxHOx0IDMvrbyOcBIKtTJD80YQVuOYgeILHta5Y
	 4CDRo7xpko10Uj5WenUelT5RKVmowApZu3AaOe0s1hOL8iqyg6HRjgGRbB2w3t2YVmhpt
	 /vkURscOaxl6FUtTeD/FvFQb62TO5Zvzdl2P/VF0hRGAsBltL5gtWMglBuuZNdUKhVXh6
	 DhD4dWfs/RLEYtKfCQ2lRGzu1z/IyOOvYXV9gFxrqic6iw1qwfIsTTHHprEtd7n7Pww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQYaQ58L;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8315606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 13:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8315606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQYaQ58L
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso15628185e9.1
        for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 05:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031674; x=1798636474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztkqyd/4OndQC/u8Yff1FGGTGpFNNNbr8M6QEGYK0ms=;
        b=aQYaQ58L477+4EqPn8TnU++nfWKF1cgSrDKmpUdQW4C8tYvgR1Y0jz15hgVTNiWAud
         PGqYXsl2Yeo7Ulilng5bG/OpDat1aOV73kz2cQsbtj+tLAVO36OBNfjauS5E8JQ6fBRN
         xA6JI/lsYZqlkrjkehv6j782O4av342Vh6kGsQNWBk+4d2n8YKKo6H+pHzAHd123wYeQ
         6gwcjK6GsR1v1dd/irHytE0IDfKorNVd07A3KkNt+dNUlVjh9y5wn0+WxL8sO9xyxtu6
         Jv1BnJwpNP9F80OfBOw+Dop2jOlCXHYRvxLK6B9wigzh3ACSIxVbcyTEvG5tJ0Ta1FwA
         nEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031674; x=1798636474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ztkqyd/4OndQC/u8Yff1FGGTGpFNNNbr8M6QEGYK0ms=;
        b=cJCzMVHNOP2u74OrvbGa90MapL8AdDvZ5pCoCTgPteQcUmkUQWX7K6dUiFFJYi27AX
         +1xeHCrR65Pr13N6KtG7BMAU/Q9UAM5s7qe/cHQWO5MHyxYQbS0farxruYD593VKF9kG
         QqJwUjHzylW2rtWtDop7bOabMK+3nJx9/LO9j6M/Igf7hKVrlcsFWdhOlQF4Nrw/z8Fp
         oJxpnmUhqRG0bY/WBkcTTFvemYJKl+FDcWFgU0hV9BEiUW1hgm5ZEAFT08sHv2QTbv1J
         AWIb4YWZQ7/+PQJwblk0i5IPyOV34wjlMJ2KU0WhyqoNUjW36mZo9FD/KwwKjgGbQszi
         64Ww==
X-Forwarded-Encrypted: i=1; AL+hErG6vvRQPcNBIp/FPrUfRyy29n1hKkdykcgdc7tu/sFQ8DeBK+KUOEI1AfGBcMESZhbvDcqhExSAfJCnoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAzX2EIt8W9sgr6iBTNK7jp5ifyE1oc/jrcULqHk88+vbmUj3/
	iGKy8id95fxvOkfCGSfzixyUSJRx7C1vPZVpre/EtJaCMZ6q5S0oPyJM
X-Gm-Gg: AZFdTZfbsVCyTFNgu/A6TW7FzgrYydl+oFqr8oZiDXwfwda0CfwVe+Lc+V38RoFJ4iW
	ax8ldMwVubilUhmohh9+jCbw2avZkZzFePEB+/gSW0pEK8XIUbORhJOg2wC+azsOXW8SZubzA6Q
	gEO8NDVAkAN/LX3krKuEeWyO9bX2vNPShvk9X8Ph4GL2WmxH7z/HHoIuwiBkBqRVE7GdtVjKrPW
	jT7Xmk1fMmeotYJ0plw4PvUKdzUgLdjXwxEdDPM481d4Xs9VV2Ua9d2eNGqpZkGsJekWezFpKIt
	ttolhOM7LF7xNxMRk9e/S6F9CdwckntHtzTj9YNFio0kgWckjVifq57xQONINRpW7peyBF2RGaF
	ZDbRbOKGLaUmyfAuvJGT5VlddrO94vhTgebj4bSTqcG7Z2FPSRPOm8GnoXliBS4IVOzxQ1Qaobr
	UDKyOatUmGDcT40Yx5B5gH/vvMzQaQlnvf7pFMAdmqBNTnhW64cISxXw5rY9sUZhbJiCQIxKM0Q
	6bWtU8kfxiE8bZyYe3mkBiaSVW2gADuMsIFlPh3g91wYfIDHvdzsVzuXOMcQ7OL1BWkbnu3U8zU
	DnYo1HdXo8Vo1mw8lF7tI2nUzfea/T8Etl/2sd2wc5lL8DZ4SM6GYovheJpr+Pt+9mvrhYU3CKM
	mPnkmrbjg5zPxxKSYdRHYYNWP3tAIY0ai8BPkA2NkebLtOAUUKoBXDVR4
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr110611395e9.20.1798031674120;
        Wed, 23 Dec 2026 05:14:34 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be98:7419:996e:39c0:c980])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm342495005e9.14.2026.12.23.05.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:14:33 -0800 (PST)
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
	oder_chiou@realtek.com,
	jekhor@gmail.com
Subject: [PATCH v2 5/5] ASoC: Intel: cht_rt5677: Sequence headset keys with codec bias
Date: Wed, 23 Dec 2026 14:14:13 +0100
Message-ID: <20261223131413.3654591-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
References: <20261223131413.3654591-1-mauriziocasciano7@gmail.com>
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

On the Yoga Book YB1-X91L the TS3A227E needs microphone bias
from the RT5677 for reliable headset button detection. Map the
button supply to microphone presence and allow 50 ms for the
bias to settle before the switch samples the button ladder.

The switch can resume before the codec. Disconnect the jack
before card suspend and reconnect after the card resumes so
the switch cannot report against a suspended supplier. Detach
on link exit before the codec widgets disappear.

Sashiko identified resume and teardown ordering issues. OpenAI
Codex assisted with the code, tests and message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 45 ++++++++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 48b563046..5eac3017b 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -34,6 +34,8 @@
 #define CHT_CODEC_DAI	"rt5677-aif1"
 
 struct cht_rt5677_private {
+	struct snd_soc_component *headset;
+	struct snd_soc_jack *jack;
 	char codec_name[SND_ACPI_I2C_ID_LEN];
 	struct clk *mclk;
 	struct gpio_desc *gpio_spk_en1;
@@ -319,6 +321,10 @@ static int cht_rt5677_codec_fixup(struct snd_soc_pcm_runtime *rtd,
 }
 
 static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
+	{
+		.pin = "Headset Buttons",
+		.mask = SND_JACK_MICROPHONE,
+	},
 	{
 		.pin = "Headphone",
 		.mask = SND_JACK_HEADPHONE,
@@ -332,10 +338,20 @@ static struct snd_soc_jack_pin cht_rt5677_jack_pins[] = {
 static int cht_rt5677_headset_init(struct snd_soc_component *component)
 {
 	struct snd_soc_card *card = component->card;
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+	struct snd_soc_dai *codec_dai;
 	struct snd_soc_jack *jack;
 	int jack_type;
 	int ret;
 
+	codec_dai = snd_soc_card_get_codec_dai(card, CHT_CODEC_DAI);
+	if (!codec_dai)
+		return -ENODEV;
+
+	ret = rt5677_add_headset_bias(codec_dai->component);
+	if (ret)
+		return ret;
+
 	jack = devm_kzalloc_obj(card->dev, *jack);
 	if (!jack)
 		return -ENOMEM;
@@ -359,7 +375,30 @@ static int cht_rt5677_headset_init(struct snd_soc_component *component)
 		return ret;
 	}
 
-	return ts3a227e_enable_jack_detect(component, jack);
+	ctx->headset = component;
+	ctx->jack = jack;
+
+	return 0;
+}
+
+static int cht_rt5677_connect_jack(struct snd_soc_card *card)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+
+	/* Let MICBIAS1 settle before the switch samples MICP. */
+	return ts3a227e_set_bias_jack(ctx->headset, ctx->jack, 50);
+}
+
+static int cht_rt5677_disconnect_jack(struct snd_soc_card *card)
+{
+	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
+
+	return ts3a227e_set_bias_jack(ctx->headset, NULL, 0);
+}
+
+static void cht_rt5677_codec_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	cht_rt5677_disconnect_jack(rtd->card);
 }
 
 static int cht_rt5677_aif1_startup(struct snd_pcm_substream *substream)
@@ -416,6 +455,7 @@ static const struct snd_soc_dai_link cht_rt5677_dailink[] = {
 		.no_pcm = 1,
 		.nonatomic = true,
 		.init = cht_rt5677_codec_init,
+		.exit = cht_rt5677_codec_exit,
 		.be_hw_params_fixup = cht_rt5677_codec_fixup,
 		.ops = &cht_rt5677_be_ssp2_ops,
 		SND_SOC_DAILINK_REG(ssp2_port, ssp2_codec, platform),
@@ -426,6 +466,9 @@ static const struct snd_soc_card cht_rt5677_card = {
 	.owner = THIS_MODULE,
 	.num_links = ARRAY_SIZE(cht_rt5677_dailink),
 	.num_aux_devs = 1,
+	.late_probe = cht_rt5677_connect_jack,
+	.suspend_pre = cht_rt5677_disconnect_jack,
+	.resume_post = cht_rt5677_connect_jack,
 	.dapm_widgets = cht_rt5677_widgets,
 	.num_dapm_widgets = ARRAY_SIZE(cht_rt5677_widgets),
 	.dapm_routes = cht_rt5677_map,
