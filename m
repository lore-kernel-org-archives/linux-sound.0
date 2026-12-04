Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399617;
	b=I/TuPROKqOoTmDBYGqShinKgm0kBPRw50xH9SXnugNyLHlcCoPLjJW67xqebVzgKjjdO
	 pewHm/YHOiD1a1meTECDQnwsiMtIVsLX3zx7ieJV79nz2zI73d4/C3groTk5N3Xe5I+8W
	 wnN2jdbYpOBusbBiVNnmUSXwy1FPW9bwrE3nvSpydn1/IPSp1CnX+ekhutZcJDc1/3z2m
	 FMAQp2NtLUIddUj4rbYtNGk9h3WFYYf6YUq7bX5HkK2XCzDXWpGq9N+FWaSK+ov3RVBXJ
	 CaX93ovC5w/uwcDXeEp/BXm//MbtRS+wDElKpTzZUlVaw5zB5OSug0j6FpLYYY3Gp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
	b=E7cXE+fW4SlYha7AFReI4I+Zvx2X2EJqgKRc8zt57zoa1XWzRchBhRmvRqKreNNxzDnu
	 iAnW/c6MpOP9VinfUyvgzsBxmiuejUtV/JdUlTL73Z1ArQL5bkfDgFVfl5hD78vk6DaMG
	 rYArLcuiOOXTn6JrDEclriLj98imDnkgUwkq1++hd03AR8go1dR3tmNv3mrJ6XhIGcWUQ
	 Riabq9Ei3tTBerCOJc6qPHFOh3hViIJj0/4ko/w4hzj6stXg5cnRBKBSZsiVJRJO1I39H
	 rPO5iqDJ/JOwNA+dDUOgx4D59eRF4XTwCrGAT3SxnfrFgCmDKrntqM0l9ky0qvudQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGIWm96H;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E01606A6BD
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E01606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGIWm96H
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so6712045e9.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 07:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399615; x=1797004415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
        b=JGIWm96Hk7aTFXT0LiVbWLwZx6FMvFFoNaS7riN77R1lfqrK2WMMPQZGTCksFTEvEu
         AfK8JX2S69Z/knBaOk8spHfOkk/+xhLLLvnjZ28aQ/Q/k8qKnSXfSlOOm40dJfLJHC7E
         w4mAuZ6DhaQ9Y767xL73NwbEnAY5K86Ui/kl/9tlR0gdSpDcToItIlTcbyuCKnsmEQlv
         8JOhxKPf46zc2Cae8KGmvLSevCnkKCMN+Q9ltB3AWS5cYHOmVI/VZya+6GhctRDIlUbo
         kxv0xUgdpa2ejSSoshaffcAjQt/pXj9ZAcX8cNrs595De475R8gOttXbg5T7T6OiRGip
         CRPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399615; x=1797004415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
        b=TIKi3jS1je+pQIxCbAZimLxFNB4a/yjIMvlH8+yRtaHDrhrI4bpxcOwguQm79J+3/n
         /mgZ1V/r6RGHwcLBC5I+XP0pzTj0HUHpg3b78FtJUK1sBd8NuHDCznYZ7kTC1hn0ylF5
         Laljr6E57vP6BlbaZr0vR7U2aiYHOI4ZjwIGrYumZtoz1lEMJjkmg1FWpS8y0RajbVFd
         Cb5EiwYea9yUW2/aGTD9gSJcrIxm8Rjf/Z13E97soZX9nGGzsc4CBzVmZ1venCYlKblD
         vJd8VIbWvgjudjig9mHtZ/dk1+TN1bfW7zFR+ysdPVFTg9NADI5zcyXh1DwXrtU8AWxZ
         zG2g==
X-Gm-Message-State: APuU4Z+zcysc3/CkE2ZqrBwjKZfDvXlmej0MFwVslAmsi2hZx4WSWPi1
	uiGcPAg9zY9cUt9vt5evbjY6VRy4eoudpniGUJRtY31imrF93fTPqaq91/UNJ6JV110=
X-Gm-Gg: AZFdTZflXgCoxJc4oOsaOEe2yYTwjZOrZCrykizdvpowUlHkXn5ITNtr+wQigS4RF35
	TeFfxBOYYD14BTUb1AAOBMaGir3uLGDEQPa0AiLqiG1EDbo9HUXhbwUoOt2nH5kSA49lM7QyF5Z
	M90ShimjNSdEli3p3kPYd77tUI7/OUVrrjsDptyZ+KyLlyQH86+BdZoVYouhKCuNUKbur8BEHHN
	Zf7SErrtdjAGQ1tgwJD66mcwvV+ieMsSclDQU8LXDZLLiRycCl0MSI/cXNhio1MXfDb8o9yHvJK
	JRwQZT0g5Va6MMTslJ6e/lOD3cGgDjY5L4WnXQ13bD+ywLkBsu4nOqGzDgtCmqjphOxJ2L5mTNk
	p1GpHtiyAPrdyRGLq5wHjiLqxpJRL4ruVGwYwYeCuHl4ea9fmIOJRFoFb3jCM/l5MCmSz7FTCua
	Xt2/s2CFPXdMP5yg4Z7R20IOQsSe64mo5eWRt3Wzv+VTDrjfqmGNmEOo0vTjRL5d/bIjL0O4wrc
	KxTEZ6GmP+B6urrSJqZz9+cFaBT4gjw35gPirR/iD9BzqYe6dB6+uCN4Mhok0SOzNqLo884NUFc
	p/ZWXT3YasdMYLuI0/cSJbiZIrlg2vI8V+yQg9MHNTT0PmtVnFs=
X-Received: by 2002:a05:600c:8b34:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bbeb8512c9mr46783805e9.5.1796399615377;
        Fri, 04 Dec 2026 07:53:35 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:22 +0100
Subject: [PATCH v3 14/19] ASoC: qcom: lpass: support LPM memory type for
 I2S LPAIFs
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
Message-Id: <20261204-topic-sm8650-el2-v3-14-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2400;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UX1Tne2tKvwx98oB7eZ/uqM9X8LAabEMp74ho5pRl64=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHvxTfG/8nqmVeZJVJGwveZgP5Mt2r/KTBajdu3
 MOXcYIaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7wAKCRB33NvayMhJ0ZxzEA
 CzDa7hlRp5SbtGhO/Bx2KXZY+G/ig+U+TvZdXofkof1V9r+FI7DoF/cnGjZzrFauPyOT63s781m7Jc
 1t82hveLGKtfWnRo5tgDi+kFs0fC4yTeblr1MIKuKHlmCNxjJe5CHmQPST33WM+T1v0JSg8rZoegJI
 ZVVhUTnFW+YBwk556ZoUOYI/51xcqyFzkZutx3zXK4c7iwI2A5gd0Hzjn4PWCkVoelLU3wuhqcLhRU
 Ic9D/wopBp2tPYvMy1+iQYMiJdh85hikBVImsmQfAR+bHEZhrDvHhxr1RqCAhpb9e/sul4x0p9tSBL
 4AToeTVNnmMPtD3mHQEge6EYAjciWI49FgzlrMMd7tekawqhBRzC8sbF49/6M6FpS7n066d8gveuGl
 jnwh5GNmsU0Lx0uTgBCvjt5BPOlVBmrBrqCBPq2w2YRRB0JgV84nwpG4TlnoNniH9SboVJ2o3iZ+Q3
 4ZSYkEQBALH62z/D4XYCb86D8kquKEgZ97gxXfjNNmwHIpIekwyi0TOGL/XF4oLXqbqezpWIh7jgUK
 YYM18YrNV6RZVpEROojXWO4pUnjxEaSqoUoXssTQm7OHJXKA2V9FdJ0I48+yVZjOUaYWiVg2WtrFrf
 Cfqxh3/6eQZzif92IQn9uMF2hfHKbN39EaeMasJMApRedgwtO0F2VfvgILUQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When using MI2S on non-core LPAIFs, the hardware can only
fetch data from the LPM buffers and not from DDR memory,
like the RXTX/VA/WSA codec handlers, so add a way to describe
which LPM memory is used for each LPAIF in the MI2S
descriptor.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c |  1 +
 sound/soc/qcom/lpass.h     | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 902ad6554510..a83507c2cd55 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1437,6 +1437,7 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 						&drvdata->lpaif[lpaif_idx];
 					drvdata->mi2s_intf[port_id] =
 						desc->port_desc[lpaif_port].intf;
+					drvdata->mi2s_lpm[port_id] = desc->lpm_type;
 				}
 			}
 		} else {
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 70d64bf3f073..71f1274dfa89 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -153,10 +153,17 @@ struct mi2s_port_desc {
 	unsigned int id;	/* DAI ID */
 };
 
+enum lpass_lpm {
+	LPASS_LPM_NONE = 0,	/* DMA buffer in DDR */
+	LPASS_RXTX_CDC_LPM,	/* CODEC LPM */
+	LPASS_VA_CDC_LPM,	/* VA LPM */
+};
+
 /* Extended LPAIF MI2S layout */
 struct lpaif_mi2s_desc {
 	const char *reg_name;
 	const char *irq_name;
+	enum lpass_lpm lpm_type;
 	struct mi2s_port_desc *port_desc;
 	unsigned int port_desc_count;
 };
@@ -197,6 +204,7 @@ struct lpass_data {
 	/* LPAIF instance and interface index of each MI2S port */
 	struct lpass_lpaif *mi2s_lpaif[LPASS_MAX_MI2S_PORTS];
 	unsigned int mi2s_intf[LPASS_MAX_MI2S_PORTS];
+	enum lpass_lpm mi2s_lpm[LPASS_MAX_MI2S_PORTS];
 	unsigned long lpaif_port_enable;
 
 	/* low-power audio interface (LPAIF) registers */
@@ -261,6 +269,19 @@ struct lpass_data {
 	struct lpass_sstream_ctl *sstream_ctl;
 };
 
+static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai_id)
+{
+	unsigned int port_id;
+
+	switch (dai_id) {
+	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		port_id = mi2s_port_id(dai_id);
+		return drvdata->mi2s_lpm[port_id] != LPASS_LPM_NONE;
+	}
+	return false;
+}
+
 /* Vairant data per each SOC */
 struct lpass_variant {
 	u32	irq_reg_base;

-- 
2.34.1

