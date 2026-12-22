Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936974;
	b=fJOgLqect+n6+zVOQEK/0MJvaJ/ZCrzZE2h/m2HgZZlqU80CcKgI0DfpmKP7u/CgKWrA
	 qtru5C1Kn1XfcklZpaBLYs67yTI8aTcpUxZuhdjeXhAm1myNWkzSK49Z80kKtmuFhCwnt
	 5GJx0mezk8jxZmq3T1gOkdkXD6n+l8+1TjIotk74TqCKVNmFWrPW5tSs86XCgqWSXYzKP
	 Oonl1aBT4SYmB2c8LGVxEdyKjj1OUOMUFjnVBu7ct6HhMz51ySq3H82ims1kU3GrlKCre
	 nzCzeKQ+HYQGNiVyiU52PdO/IstGY3/4lJ4XfBdRDfSSMuC5MPWt6wa2waQBeEaMKZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uaetFsAeX0McyQSsSI65VbnNjbQxKAH8HPYm5y9//Ho=;
	b=HlgSFufCsD8bhK2QVdv0K/Is6zeIU5SEHfQt9X5M1a0Akctz6wXWFOhYsevkxieVQMg/
	 qlR459EcF2As0+RGVg1oMjgGP8Q5GfkQPsaWlO7k3XUc61ab1MTHrPxKWYaGH/tY1XkLH
	 Pokz4X4jHXsirNlnk6KarWZ9VR8STA+U7a7WPGfbjMbG2JPDNU2j/V90yIVWfjNWzi76M
	 r8MYmwLz3ZWqOnYUY53rwlWlwtVZC1Idx34nhXZ09WacBMuh8Jsqw4g1gCl4fKJ7r22lg
	 5MWMAHPWtzrQkB39HfMuczFFD0/rXE/WnCKQI+a180wyUzDBpkwYe6geSeSLJ2BzM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k75BJqOd;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AE8606A31A
	for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 10:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k75BJqOd
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4648965e9.3
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 02:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797936973; x=1798541773; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uaetFsAeX0McyQSsSI65VbnNjbQxKAH8HPYm5y9//Ho=;
        b=k75BJqOdiixiA2RfXQ5S/RBVokKLtTYbKOigO5Aue3/x/kZAqvxgHRce0KN7dYcTN/
         ROALBz5uvwljJTF/YcGSyj6U/fww1FBZd4l+lYapd5jz51KxzQSy1GgCkZ3TkrGnN7A2
         86wDLrKP550Q8DpTR1I3wfx5EBDAV5Un8yEL3F3cX/6PyXaKfzREqj/aW5GSDNVC/IPB
         U0BQm6ftBtEVdMwpnIDkutS1jmujzBFSIBG0+rLt/ZTkSAVCyCsiAyTo9WwA7Abyxjq3
         hm5bqRR6uNZkoir+sePckAAtd8uzjDbHrQbfVRRLVfKJYuHclxPavGM9hPUhmyN2Z4Qc
         brTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936973; x=1798541773;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uaetFsAeX0McyQSsSI65VbnNjbQxKAH8HPYm5y9//Ho=;
        b=ZWt59dXgYLlMMGYkZ3Hcu9qnhK72A4MTRgFiLSEXTiqetHm+aWH6nZzRkennConvSv
         bW752ru6uqwNyS36tdflVBQRgswSwCT7+wPQa5fsVSDRu57DS2b8aptBpHC9RwJxAOvR
         TCx3hQWJi7c7OSYU1Q9DY1Z0ZUzMKdKzdLhqheUhRXj5HmeK5gSell6OoIEzH3879oa8
         FkjtOzPxfwxBRO8gl04YIbVwmEGLUoxqohNKSsj2HjxvkVmbo+Cwv3gMgxxFeC51E90Y
         zYbwIpw05WgEJ9Pljj9gXxPtXncLyDHfp7VpZ4lx8/NGgsdTTkl1+AwN9h3I2u+6SF/K
         jFQg==
X-Forwarded-Encrypted: i=1; AL+hErF41IT1uz6FoPuW3lB8IE64hNcAS4CxbPdwhnYpfVW3RE4/QKHwJZQK+9nmwLE9ZtjwSoHyq6bpgyJL0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhsV8+LBzmMJPnZI3UUtxgK6PNAqmue7hC48zI5hUG9BppmYUa
	pmRAXDFUcs+8JpJJ4Hg7axgWmCTrNnISaEPTElxGpEtOPmRCfnRcsHipHQUpFa5amxM=
X-Gm-Gg: AZFdTZf8x0wVkP15ffyWtHaXSb6jrbzu3TO2+Qy2sX8zbtqz3VNgJugDz52JnwMA9N8
	VXjl9vE+z6Z6xODdAB1CkmVobpqE/yKW6pnaSEeXF3hzPTbZDcmwMWmfHay4m93uebQkOT7x9MT
	LXNljGmCmDdgSRvrTNdJNBuDshCVwqtknnPFbmN9t/ZiTvyQYdlbufslBh0wjsZ3mGkwYUy03fQ
	zP11GxnIyKaiLMcH/PB648/SkYuHLIF0o9/xh9tw1IpjVGGAkDANUR0YOKjrv2JaAejiZ/xmD/E
	gXuUJ4FQqit/HSBFrnU3fp9NTITDdvw/kY5tBIGuu32m1lRDlOiI2DPViqUEdH7k7f7UxhUA+ln
	zY1K36xvaY9MpX3ykwLmWfGgfvTdd/xYi1kUn99va73jeQcoZdh/Hfd4LliOA2B9A5zWaCoZQbE
	RX87Z5RETVR933Woh/O61yw+zITLsztT/eO5rEyoI4iWdnpPbsQX2lFtUfGLBT53HVKtdc6l+bY
	nXrBRM+cRwnBVdnC3LCEilNcFhvzXjldh+lIOkc97MU3ntD3zX+efGK7f9eIEtVHGzdFejK78so
	GaIl3vbkWLl9D++yJBaaLzTDd97M+W83CljO5nwK9E3PHW1iJjKOhZYmYkNwm7Y=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr22871835e9.22.1797936972638;
        Tue, 22 Dec 2026 02:56:12 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:7bb2:6938:7027:52f1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm41335235e9.2.2026.12.22.02.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:56:12 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Tue, 22 Dec 2026 11:55:59 +0100
Subject: [PATCH] ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync
 and data-delay to DSP
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ7CMAxA0atUnrFEDPLAVRCD0zhgBKXEAVFVv
 XsDjG/4fwbXYupw6GYo+ja3x9AQNh30FxnOipaagbbEgYjwmXxkrOmOSapg0ptMKDnHsIvKzHt
 o6Vg02+e3PZ7+9le8al+/L1iWFUV54+l4AAAA
X-Change-ID: 20261222-qdsp6-tdm-data-delay-affb13be6664
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Richard Acayan <mailingradian@gmail.com>
X-Mailer: b4 0.15.2

The q6afe-dai driver parses the "qcom,tdm-data-out", "qcom,tdm-invert-sync"
and "qcom,tdm-data-delay" DT properties for TDM DAIs, but the values are
never passed to the DSP. The AFE struct (q6afe_tdm_cfg) has no fields for
them and q6afe_tdm_port_prepare() never sets the fields in the DSP struct
(afe_param_id_tdm_cfg). The port structure is zero-allocated, so the DSP
always gets 0 for all three.

For example, "qcom,tdm-data-delay = <1>" is needed for the DSP_A format.
The data starts one bit clock after the frame sync. Without this change,
the DSP starts the data together with the frame sync instead. On MDM9607
with a NAU8810 codec configured for DSP_A, playback is noticeably louder
and sounds like it is clipping, with crackling on louder passages. This
matches the codec reading every sample shifted left by one bit, which
doubles the sample value (+6 dB) and overflows into the sign bit on louder
samples.

Pass the parsed values through struct q6afe_tdm_cfg into the TDM port
configuration, so the DT properties take effect as documented. There are no
in-tree users of the q6afe TDM DAIs yet, so behavior for existing boards
supported upstream is unchanged.

Fixes: 0e66cf5c77e2 ("ASoC: qdsp6: q6afe-dai: add support to tdm dais")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
This was already noticed in a discussion about the DSP_A/DSP_B format used
for the CS35L36 amplifiers on the Pixel 3 ("qcom,tdm-data-delay" was
reported to have no effect [1]). The proposed Pixel 3 DT also sets
"qcom,tdm-data-delay = <1>", so with this change the DSP should send DSP_A
framing there as well. I only tested on MDM9607.

[1]: https://lore.kernel.org/r/ajlSW1NYc5qh1bL1@rdacayan/
---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 3 +++
 sound/soc/qcom/qdsp6/q6afe.c     | 3 +++
 sound/soc/qcom/qdsp6/q6afe.h     | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..0d13ec41b3aa 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -278,6 +278,9 @@ static int q6tdm_hw_params(struct snd_pcm_substream *substream,
 	tdm->data_align_type = dai_data->priv[dai->id].data_align;
 	tdm->sync_src = dai_data->priv[dai->id].sync_src;
 	tdm->sync_mode = dai_data->priv[dai->id].sync_mode;
+	tdm->data_out_enable = dai_data->priv[dai->id].data_out_enable;
+	tdm->invert_sync = dai_data->priv[dai->id].invert_sync;
+	tdm->data_delay = dai_data->priv[dai->id].data_delay;
 
 	return 0;
 }
diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index 4b2620cb9c4a..38baaace0591 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -1411,6 +1411,9 @@ void q6afe_tdm_port_prepare(struct q6afe_port *port,
 	pcfg->tdm_cfg.sync_mode = cfg->sync_mode;
 	pcfg->tdm_cfg.sync_src = cfg->sync_src;
 	pcfg->tdm_cfg.nslots_per_frame = cfg->nslots_per_frame;
+	pcfg->tdm_cfg.ctrl_data_out_enable = cfg->data_out_enable;
+	pcfg->tdm_cfg.ctrl_invert_sync_pulse = cfg->invert_sync;
+	pcfg->tdm_cfg.ctrl_sync_data_delay = cfg->data_delay;
 
 	pcfg->tdm_cfg.slot_width = cfg->slot_width;
 	pcfg->tdm_cfg.slot_mask = cfg->slot_mask;
diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
index 1ac70eb62857..079fe28d10f3 100644
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -190,6 +190,9 @@ struct q6afe_tdm_cfg {
 	u16	sync_mode;
 	u16	sync_src;
 	u16	nslots_per_frame;
+	u16	data_out_enable;
+	u16	invert_sync;
+	u16	data_delay;
 	u16	slot_width;
 	u16	slot_mask;
 	u32	data_align_type;

---
base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
change-id: 20261222-qdsp6-tdm-data-delay-affb13be6664

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

