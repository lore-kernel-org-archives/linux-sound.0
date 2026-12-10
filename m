Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913581;
	b=MSZG0bcj/Rr0/hMkLZphx3foPC/nrJANegzjfrvj+IXg8drGRHLOrkpX898Z/F2AyD3w
	 Yhz87ZXvlvNUiKsV2E0zC8kjxPwzasBPK1qAg+UmDdh4TOoiRG2Ek3wfJDnCGqEfQAORF
	 vqohMvcmj9KI6OJfxC1lDja3/GzUh3t3ZUF397309a2RFZwQyO06tKC9H+jSJmoD03M5k
	 /haUv7ZR2fqy9Ioyn+dPeKnVK+qQpEwEXTgYrqakj7wRqkddQQfSjvLglnMmC3mfnurp8
	 iYtkankbJR8Nj9L4IBCnHl00ZS1oacirKr03nO2C3o0MSH6wj56lYsbD4Zvtvs3fHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
	b=FJAPWyvdRNKX8ludtt6xJeykXRt/S6ZoFiOmeXFDkUH+Rd/eOLQeT+CENZNglQwkdTS+
	 ivxqwM71M91QVOXLLUKl0S/b0orgzDZDmE00XIqgytBKSMUsuur41tV1dMBNKmE3marKT
	 /O5TLQvBQ32KwCd3E+MuVf89uMxPzpUm4dRSdVYSoPxTXSASWaYEEuJFzHfPGuNv8VBKf
	 kE6CKa6bbu87cUsRX46Y+AEDX5Ix6hR18QapUHdl/hWfvWvlbL8wlKbWKA9XpfFB8gXnt
	 zZB42Dkck4/ri6T6TLO5Kg6eiSKuEEk9hUARa9TjWVk30D5FG75rHa6l5AWaVkRKVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JZUH4fev;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0765C606A32F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0765C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JZUH4fev
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso484048f8f.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913578; x=1797518378; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
        b=JZUH4fevxqmtlDwa8KsdxBgYcfF0X6ggd70u9db29MOLOjj7yyXZ4iJqeNVbLBmGRH
         aSKagBhoegDH4f2/Xomjxoi0GTydR1AB6+Y8nhAJefl/NdmF2TwAMCvnPZ5o8ZUlcm8M
         XYmIrxWP8/vyhj0Spmms4JdyOHnX7hSDFUsDv7zvchhd3SsaJ0i3XjjMK5v0lzNXdfiR
         KEhQRAucN2qYCNmYS9q04Uy7KAaGQcp1tTiAvEeoiFlEGCO/05rapIrYH+/+0YunjVIm
         RogjYjbWlihjKL1ylqBUnRt9dp70G0pgoI5Rg0Cj9X/rhqFAhTBHqm2C8nPc4k+qVppT
         jNVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913578; x=1797518378;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
        b=FpYCaYpKoocpBqcsO1sh3/OVmFmpcZgr9iTEgBnmyf/TcGCJ+LdMKbuEz36UR5LBds
         VpM0JkgijXmEXyfS1WqAmXkcyUKu4lEmN3ZenfMa1vJyh7rsy8YevCBBS1KJHNX6gVRf
         Z4Dizpgpy8F9VxL/jV9qec0Bm1Dl8ucXP+VbnF7icLQlsbLXOliUnDGDrFKHyfvQVRjV
         Y1TEbjPUQQk+zCdpDikZdJYTIjN5O6u3Sx0TjOzlJu9l8z9UHYWPRd3K7rAC53k33L2W
         OIEz1SSyG7V4v0DjobIoI3IE6WL5jlERg6Qw3iiHT7viR81XQUV5YM2IMykT9K1ZhQQz
         lhVg==
X-Gm-Message-State: AB4q+uGrLP36MNE1zcI+yR36k5/eMhz2Mb9NAVCi/uccCl6DXfeK3/NY
	M0qFvHWpWKr1K19YYtHur6PenpG2/Xz1ODNQtv7pQnFb/fNegbEluuc7jLq+a0jG/R0=
X-Gm-Gg: AZFdTZcPcxvtEEGgkR+gU9tOxoXCHpglUBUs/aLKJv4ZYujs51uDOqQxFgFpuYqrjzG
	ehZ606od/tI5l7XvFqyCjH4hZhoGNgDXB690qQ8006wakoXB8Y6WBxGit+z8+pCx/ssBkZPRqMV
	MMM2R5VluATs01RTZosUz19pegR8KGU/jGOlX1wj74vddn9bwTtZvcz/hH6DR8f6qiWkxod7W+L
	ohOVDSQYelt+cgHystkcM6GzlddEqCkw+T6mWW4xruyeKvGUvTHpRD0p4lmlhBa/A5inV9AtNM2
	6VMITnESU4HSng4YkCtA6rEoj65AJDbEH1QH6FcIZ0IExNRsLzVIOLdHoEAW9TN2zfJqrz1boPe
	cZdwuQlhGPFG+wmZai4YZsL0qv/Wox/s30m6oadarohvG9bLRb1tQ2HnQWb+XEitq2X80UnjR+y
	RLHxfy93ZAxhT8HgxnQ+9L06jpBOOndsD/jwRvbMEmnWEdPBGtzUaiT0xRrGFSvCmnvkUD5anLq
	I3WjJ/5P0eWnNZ+IcMA8mDWt5MQDel9OJsQnYA34q1FYODoQ8NE5DBDJiZIyNGmoJ4rDCbiBNV4
	FpXV7bvLEozAxTJxYfqXdYwun6mwk9Xptew8R6NrAvNSWA8ulw==
X-Received: by 2002:a05:6000:183:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4e04879771amr8828798f8f.52.1796913578120;
        Thu, 10 Dec 2026 06:39:38 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:26 +0100
Subject: [PATCH 03/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on lpass-cpu links exit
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-3-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1646;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=FSbpKplVdwYHCvkSmt7P3VJJGnR+YiA/UHoL5WKcOLs=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmhOVqw1p/kM/zpT9fJgJ0mmsFriAug1oDO0gzW
 /pKlTe+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oQAKCRB33NvayMhJ0VRWEA
 CfEqFXjju7FvsH8PTU74oBGGiuCIp+lamBOh9GuCVxJmAy3rll2OglTEOuF+O8zGHay4RJOLhbCt8w
 jWUiYMTpfkquFiJpiX9dYwBWa9uWbECsCwwyzMQMa6EMW8uCOapOBitiZM7qRLpiBxANQLihiSCB5n
 0Wth7PTv28LFEFxbI526XMPIIGqsw6fJ3yQ7KXU9xDJpuNCKxTLCzMT3kjiTHgAAMkWO4be7ytb/B/
 qfeSxXLBbtB5RRHOdK1NA+eKqH8kGb4hvGGaD+L8xTHwelwPEpsx9Lrr9AXUslLQ4Sv8KJbqrbSh6X
 VbL+g8/zVHqBVgEFSOw13YTSWAO2MhWFTTLAtoK0K3rv+Mule1a5jRkn5yYUn6tDjaw5YKJ15X+cvP
 iYBrel/yIxwIUD8srD4sExlVas2Rc+LCjmOOJ1bjKWV6wEzA25+mSmp63qDCAYRfSX4xHAGAxLyvio
 SJ3zd2UqL2S28CAvqEyiCrkP/kMiQ1jLAzWPQ/ZVn24JIyG7V6liI1rr2YEd+5hHXqWC1D7NiD2a+x
 AA9KgzMnr1CTPB36SDEkxWROkc/hNFmMlbvJN4XA1bNQW7o2179FbUii3z3ryuYzlJL8RMPfVFBSn3
 wlVaQs0AJIKJBl4zBYy1aAldfJBxc6SprzLVLYT7femF95KGYPlV+BlxTFhA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The lpass-cpu links setup the WCD headset jack on init but have no exit
callback, so jack_setup is never reset and on a card rebind the freed
jack is attached again to the WCD codec.

Add an exit callback to the lpass-cpu links to detach the jack and reset
jack_setup, like for the DSP links.

Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/sc8280xp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e6c95ff3e829..ac3a807562c7 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -638,6 +638,14 @@ static int sc8280xp_lpass_snd_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static void sc8280xp_lpass_snd_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct sc8280xp_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+
+	if (data->priv->wcd_jack)
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+}
+
 static const struct snd_soc_ops sc8280xp_lpass_ops = {
 	.startup = qcom_snd_sdw_startup,
 	.shutdown = qcom_snd_sdw_shutdown,
@@ -670,6 +678,7 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 		} else if (!link->dynamic) {
 			/* DSP Bypass link, neither a DPCM frontend nor a backend */
 			link->init = sc8280xp_lpass_snd_init;
+			link->exit = sc8280xp_lpass_snd_exit;
 			link->ops = &sc8280xp_lpass_ops;
 		}
 	}

-- 
2.34.1

