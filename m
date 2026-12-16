Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408251;
	b=CX0xwyZ67taVhpq6E4c/bv7j6uWKU/JaLzwMJtb5QKVP6EL82mAGHNwrQVCDhEYWYVhW
	 Vnrhx+VW6GUfogyrPj+SlRiMYUAE4NBUknyJrB/deJq0rKS8VxqstvAHGPnfIbAGcF2Pn
	 +cJehxANsU0RKqT0SiT9usyu6/+0X5FFiXMjzsxlPX46qaxZG0Oee70+Em+J8jCIWgkhU
	 pRIc+HePSIgCBfJ6ceqv3Npfnx9HmdLm8ZXU6ZW/BvSgMTko+F3gPANepC0XQgL8+wCxO
	 tlzfYgeWZZ20z+QQF7+hoptD9yc154XD+HjnDhblZ5+bBYzYlwa/OVjOQYuVjGQX7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
	b=uVLuIhs6sDh3qo0qn8XPvjQnqVlW1vdrudHBiaGEAxXeAF/wqc1FVFdFD/EHu/PtbWLa
	 i4aVw+BP5e7Fd85Jnx/P1QJ0eRZhc/gVfpsYJCf9U7bQuGG0fUp3Fm/lFKcHTwu2U3zSB
	 vLASCtLys/cYmcXSa9s5Fo9QVUCsPAwgKG44aoq1doOhgBRKEN7AJ+pAFFHxXNAOyTrCy
	 zoNIN1gni58ljLqpRcfEgTUQYc7o9jTpkekCBv3WX4aJWn9U0KDcL8GESjbTiF/lFXP/J
	 FpLXanm6DqLhXEaEsdZLS0le8yweqClnw3XeHS4sLdkr77Z50EyhjEZ3ps2M1jVvxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kZ/gjnj4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSkRo82L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E4D60A2628
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E4D60A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZ/gjnj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSkRo82L
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7btc9088305
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=//U4gZfnHR6
	PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=; b=kZ/gjnj4O3IT7au4CeSWd8F389Z
	hPaLLGZfbGfCvuGqLKuafoHEUyJh5t94nN0c9dWC6U5wYJSQ0rWkTq+0asUNkPL1
	ON8DVVTGvXkgtrA4JuHeo5tkkbhah102RJhfZfQzaxArWHg7L4Y6wgfmRFkTlx76
	rBfcjMIZCXFSY1m+PEja7OiMFkHzlH/HMoEwEg0VDulSEqS8NNacHmH1RpG32tW+
	RZSaMxvC0qqtQLCJdPD+fZgkxwWBbXcfSiulPBgB/1C8DTk+LOKGU23ewdO6zcWl
	VM7yW/IwkSgMdNynTeDZJ2Gb5q/d+A1A3bllJA4wdVxcOlzYvK0ThW02YOw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjjhk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:10 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1067598eeso759601241.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408249; x=1798013049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=DSkRo82LBmtfbXzD4beHW0Xg2FN1kWx7O3fDzL8qEQ2pB5pAFXw/GCaYW4XmuQwgJA
         +43AcpturLhs6xHjLTDdcwxRNh2VkzSCOQKMzdnx6t+USXTGPTMU9TrKoN9WQcatgI5F
         vi7odzUNQJoFv4U2SoGr0qsUOKHQKr/KjP52UyVUnT48zqo38g2iJFjqzKe1uWwg/dxr
         orL3PtZfju+a8knGUqgxFhbZIAS+d15XKpeH7qptGc5T9775U1+gFDGDweXQFpdYTGAz
         8gYTvo3GiuDgNxCIed6GkW4sohVJpuEJ3VGBtDh9bIzbGctVuRwo85qviJKsKAR0jqUy
         L3Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408249; x=1798013049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=D7FdWr0IJa5mRpblj92tlRiKGLe6oK5WMLf3sNOkzaWQdsvkihXBzD9/meE2Uw12pB
         hW9XMhBhlSJ2H8vd50WWVO05c4363ASRhT4rTVJD9nEKLidTTuJM8snn89RaRmkoGpsP
         fACPjIBOeR7Jbk9sA3e1DphJiWPuaoip5KWogE69RA/QG9CP6ie/sBSpg8zMpaI5g5Ot
         gwgdLAKm9SAAT3YuuPzRqsGFKaUVrglwvhAvx4F7dPkXLFeqVGdvpy7cABfxhF3AkVLy
         dD2gqG6vNS7ptHJ4xv1QMbC1g1gy2TC7Sjn+O8P7CIxyxl1iWqUdv9Nse1YbGpJyvZly
         D5Uw==
X-Forwarded-Encrypted: i=1; AL+hErHHk5gMsjdX2bLhlwu9dAntXg+OQ26T+DuigNVx1jxzgRSJavSs+Bw2U0h8l9a//XFkIDhIgF+EBbnKww==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+AWM1o3yjZ0B30wQibSywx+GKP9g11yxN5+0AYDlaQU+HJ09Q
	rVb5fF0g3BxSznlbAT1SLDPulNxyeAkq7FvmmyY1LwyD6ff/6i46M96UypSWGfNbtnQTZaZSmR1
	hKSzwgGCuTmbgZC5j7O7zFgNA0HBf5Wm26gxLrOOo6+tprU6HUPyDJ816MmXj9JGU6g==
X-Gm-Gg: AZFdTZeSpcBD7ra+F9+DWhCkrGFDEEnGVAkNlJl/C9DKTG9Q5OW4GsRU4TJYUi6dCZO
	3rFv6C9/8a8YUScBZgUCFfVW3dicakt3GQmG56zNQvgJOmQwDhViscK1S4Svf1ibnwfPDwEY115
	+5k5mv89EjYqmi8LNbaGLfimW5yX58VtDUt3dqyZ3lEZMgcenkh3nUMhObij9rxqh1qXORm8fN8
	E+vpCesKjlKL15z7JWJPDUQR0BSpcny32OdIVt4dugAQ0xVKTeNSn5eYCl72WssoGAzzFJZ8BUX
	kWq1JwLkWMyT8sFpNdEfF3pZWFsTqhx7dDFeuImvbC5l3wJqTRvSmfKPGGya673xHfLCEnOOqXQ
	OpEDdRmFE/MtJ9V0Qja8fFNfkLmkb2nK6rD3E2Niyfn1gukLq9vXQV8Uxz2cUBPIe0Hvs0gc+gu
	Q=
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7dbd0222e05mr1008215137.22.1797408249501;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7dbd0222e05mr1008209137.22.1797408249124;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:08 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 17/25] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Wed, 16 Dec 2026 08:03:15 +0000
Message-ID: <20261216080323.19893-18-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX1BzdIalnjSDP
 GgqzyyLKRbizFht0GY9TUsjSY2FWX+jcVJ1fheou7JETjm/JGW01HItG0HKsWGYof6LQCFDvAQv
 xS5qlhVs5yVjmR2ee8f6hwjSGtkHiWY=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2245fa cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=tGMcDJELFufbX9-zSLsA:9 a=TD8TdBvy0hsOASGTdmB-:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-ORIG-GUID: WhwE7PtpN2g8hn4_2umVUuhriFMf7RYW
X-Proofpoint-GUID: WhwE7PtpN2g8hn4_2umVUuhriFMf7RYW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX25BqORJtW61h
 UMci7K6+eilOCtCykOM8TRzBvOnWGNPs7nagIcyYDAFjXIQlLdqkwOtOiFrT5LMn0pEQkm+LOU2
 +ATNLclwAA/94PxVdC95+dtAXr7ZTxMo5ffWKBbngLd23AHYT01ZrfZyK5GrFyYdV7ACHbUZH/y
 /GlB43keF8BvO4yH8A6bo4xLKU/t39w69OpNyjmjQ3EMY64pH6E2in9XAQcGZo83Ub7L+SEbekr
 I/1z3IdeckixZwbzLqTBy/zETCUygvMTFA+VzaQJzy/gqdy8F2/RNdMvglGE0ksfKbezQPdP/aP
 2Z0BaLU1uSKc6fPsljKmFdorRJTAlkupggiYxnNPxXF0I4IMAKOe/n/GhzIy1uKBz045muj4uvI
 VbajJH87hGq8yLvmq2l5JfdV+kS8KqjnAIDKHYV6904xjSoErTqTV70d5Y4l607C8CuAPJlw12r
 U84E79ocn1UyR34X45g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 85 ++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 3b5485d0f53a..38f1bfd751a0 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1474,6 +1474,56 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1514,6 +1564,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1525,14 +1576,38 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	switch (le32_to_cpu(hdr->ops.get)) {
 	case SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		ret = audioreach_control_load_mix(scomp, scontrol, kc, hdr);
 		break;
 	case SND_SOC_AR_TPLG_VOL_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_ENUM)
+			goto type_mismatch;
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		/*
+		 * Read-only status: enter Calibration via the
+		 * "Speaker Protection Calibrate" trigger instead, so a stale
+		 * alsactl state file cannot flip the DSP into Calibration.
+		 */
+		kc->access = SNDRV_CTL_ELEM_ACCESS_READ |
+			     SNDRV_CTL_ELEM_ACCESS_VOLATILE;
+		kc->put = NULL;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1542,6 +1617,12 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	dobj->private = scontrol;
 	return ret;
+
+type_mismatch:
+	dev_warn(scomp->dev, "control ops id %d does not match tplg type %d\n",
+		 le32_to_cpu(hdr->ops.get), le32_to_cpu(hdr->type));
+	kfree(scontrol);
+	return -EINVAL;
 }
 
 static int audioreach_control_unload(struct snd_soc_component *scomp,
@@ -1559,6 +1640,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		NULL, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

