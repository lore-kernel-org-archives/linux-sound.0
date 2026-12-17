Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489956;
	b=oT4Y1T6htjLo1ptryWXno3QP4dOZDf8k2ifUYWG8hAafNHjArLPAMDMj63yIWY4EBa26
	 VSAiSpzr8VI1W3N23FSy7pMdDK6h8qm2AB9Jless/1HIK4h/J4xhnRxXNqNv4nbcV+jBy
	 Ep/EOqoJR/Njp9xZzqJOFkGReDhXFR+eVX76xQ2joUvxjv7m/bmi+8alJV5EYEV2IEwlP
	 8nQNEj0/742TyIR4Ze+x/X5EOf4k6JHbKADNT7dk27gI0twB6AZ0aRWJbl3gicBgmMGRT
	 cZ7YzUZZeElZ2/8E2ivnAn0W1hQ/x+TQwT29nqD3t6+c7XF90MeSHbN9QBcFIIrN2WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
	b=dPIlFH5zviMT9cHC4gUeeufJAAI190mj0/IFNdGDRM/tIC99dw6zEYJrzd/5cf+sp7g7
	 NvI02qx7awCOnG/V9a75SUhOnjvXXBPkSJMxjM3lkIKVrsjqIfpIYajREG/ctTFyW5nFY
	 QFdEh437qk7CsL99peYdIOVQVSh8wNjy21tV0RZzjlvhwsqLjMwBGvJbMy/0ejInigupY
	 xVZqenvZpOVq1+0TFNsgmWTVlKxlEi9n7t/8QuVvG9hyOtHkFyBL6sAYzCbP2th4I0CGM
	 q+3Y90J9FZzxNAsKWaE3Q9l17VLs8s3ageKj3HRHfujuztS/buqbFMlCCxWcxSh6vXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pONH5PoW;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B61A606A329
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 06:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B61A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pONH5PoW
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-537548b811aso2731581cf.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 22:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489955; x=1798094755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
        b=pONH5PoWg94gSAP/03yk9CJ6zHDCHLFqGVv/hZqHxYIQfRrYg0ayIC5Xr0awmLWrT1
         Ij+aP0cUxfjmL76sKDGiydmfKDEuteTNcJi0Sni+P2OdknjGQdLyoQpcD4mckeQ1aZCD
         dY3Xx7vbhVV8EVQNKt/PSaN8xnkyX2mOaamKKKseYV9z8N3ojtc30VdxqbTtL9eVAlhM
         yNmCg9lF9Oe5x4ZZliYHszOFVIrmwp3KatPApsvHNxW2unUxMIoRZsJ2sZ2JNGqHBeNw
         zUoWIEfwsRr9H3BkNLY8uySJeMPkB+LjXDEbsi58Xpz2pDtj1FdXalyMbJwjJBcXlMBi
         jGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489955; x=1798094755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
        b=eLNlmZBgFZxtB3GXV8Dg5SqYNqcnrLTNw+T4ymCvR/Xle2EMvQnnQYnj0poapiiP+E
         T2J0MArYA83BKpaa3sAOmTyzDAT1BiNQ/5iBiipI4bXTSq2HC1+sZxYKxOjVy2wL+icV
         ONe74EJWTnBiJcHraSjl9X0QQ04XSrqrEMCNa/QKW7p5CanbI4rUxe8HqtElaQWy1CX0
         9zb1fkxZ7a2czGG1ii3NrLX3Y+j+/ZKBddTW1z4jTqE4tKC5hmMBvlTl4DathOuvHH0B
         dHSMWZD5eLfyrlbgcMFUbU3iZOB/tB9FN5JN/0VKCYa6J37sKPmyRNImXYg6ub7/WpPO
         CX2g==
X-Forwarded-Encrypted: i=1; AL+hErHQ4vqFY3xP6j/HTxSYFbKPKxG4i+28Jw97OtcJ2M8Ailc+CnXY3onXahjNAPIHvoGvzOsfBzCLFfVojg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyfJhLJNbY3po2UlL1j3HDA/BHF2aEbpfueW7D9k69WB6QTlGQ
	zvggMDAUy6dsjiDkS7qcGGKyrNmrostpdncwDw5LSMSYp14osu5kcE68
X-Gm-Gg: AZFdTZeANgZHLIRhezsXifVlJmdfeQaZk84qyfbvCsaT9F0zFbEb7Xwg1I4Ob79L/t7
	paz7wXz9L6g+i2N7PlRjVga48rD4UJGrCnfoxTasOQZOubQY7ei4U1w7eSpNxPhr9SfpY8hgWUq
	HitLpko8atc6MHF3muY5j6K6QkgBZ3XgsWEVHZWT+io6BVGnpGEAuSUJnN+9iMCj5GYZrfA1RxH
	IKjtxt4A1CEuWigAK8hFNtLU18PU8dFqDhnijKFptBoxvAY3DCaj9aX9xKX1mrziodnh+HuHf7V
	mJ9Sn7zt9w6d0q7V2zbMBSKODpCpzoCWh9SM3BVejNI0UudVjIMsn7jjx18ebYuAOtF9iJ2krrc
	ysQiXPW+6HNS/lOLQI26Mfb2Vate4X4EXa8Xvt76RaYb9vI42cYirWjgSFKkEhrM1+XMLf0csgJ
	Q6OErVazlhkCk/B+8HcwtTlGPz5pUZePOfd5Why7lu/aRmdr52X1Lz8EFzj5hhKbbVI6hJIuqv9
	OhAgeNivABrwpDCX0DdpRysg52xciYvb3W3opdhLQ3PL9vicoe6qnJCs6qrSErBJ/A4/0vUQlp1
	gaY2G1KjbAjd0tA85bigS/CS0STJ/f1XVrphyVK43bV6TH1Xqmv413BkzXHhA1pbYeuE2fPXMiA
	n246rO7w=
X-Received: by 2002:a05:622a:2b44:b0:560:2009:6b1f with SMTP id d75a77b69052e-56050b12943mr10474851cf.72.1797489955391;
        Wed, 16 Dec 2026 22:45:55 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0647sm38024821cf.25.2026.12.16.22.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:55 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: start playback backends first on Q6AFE DP cards
Date: Thu, 17 Dec 2026 11:45:37 +0500
Message-ID: <20261217064538.73952-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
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

By default DPCM starts q6asm before triggering the playback backend.
Moving the DP port start to trigger then causes an AFE timeout
(-110) on a Xiaomi Pad 6 with a 960-frame period and a 3840-frame
buffer.

Use post-trigger ordering for playback frontends on cards with a
Q6AFE DISPLAY_PORT_RX backend. The mixer can route multiple
frontends to the same DP port.

Fixes: 98a8920e7b07 ("drm/msm/dp: reuse generic HDMI codec implementation")
Link: https://lore.kernel.org/r/20261005161824.36445-1-jean-francois.bobier@laposte.net
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 sound/soc/qcom/common.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..93a269679b5e 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -279,7 +279,8 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 {
 	struct device *dev = card->dev;
 	struct snd_soc_dai_link *link;
-	int ret, num_links;
+	bool has_q6afe_dp = false;
+	int ret, num_links, i;
 
 	ret = snd_soc_of_parse_card_name(card, "model");
 	if (ret == 0 && !card->name)
@@ -354,9 +355,22 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 		if (ret)
 			return ret;
 
+		if (link->no_pcm && link->id == DISPLAY_PORT_RX &&
+		    of_device_is_compatible(link->cpus->of_node, "qcom,q6afe-dais"))
+			has_q6afe_dp = true;
+
 		link++;
 	}
 
+	/* Start the DP port before q6asm feeds it from a playback frontend. */
+	if (has_q6afe_dp) {
+		for_each_card_prelinks(card, i, link) {
+			if (link->dynamic)
+				link->trigger[SNDRV_PCM_STREAM_PLAYBACK] =
+					SND_SOC_DPCM_TRIGGER_POST;
+		}
+	}
+
 	if (!card->dapm_widgets) {
 		card->dapm_widgets = qcom_jack_snd_widgets;
 		card->num_dapm_widgets = ARRAY_SIZE(qcom_jack_snd_widgets);
