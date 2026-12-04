Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383909;
	b=SGBx4CAXijGiF1lTACokUmytabGyJT37HGGI2ucDG2c30/aA9P+brQM9MH2tjS5ImRXD
	 c3XstC7fIvnHXyMOCFlbEKHCOz2lVaKcMRvX4Q2s5jn04HNKSTQeC+ChdzEEZKpcvQVcD
	 jtsqRFFi05myxSE1uZi1JxPu5GOTgOWxZ4B+j+VZUUaQ7RE+dOv7doxkKYhbcw7EN4jFF
	 gzJNizXvCVkdebiX5D7ZAXPhC5om9wUGyvwYNtOiKUFIph2uUyag8bxFlLOdQ5UDSUHIO
	 o6t8W0ZPCeSI9MvhYCzmgUy1F8Mq+DdC5vqoXqDnkQiPWpxWPXdCS4/LG3QOgUh2s1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
	b=bAiBASoS1KMGe/056e6AqQJnZH4/sR/pHUcWP5KkE0HxjV+nOchzOpqSY9yGbTE69Z8p
	 JC555vHqGLOhtKLeQUqv9uqq95KbH/cdyuqZDB84HmWSBjU8fscdb5jroA3BOkSpmRuIE
	 lpoTMS0YTSbakKfkM87uhF5mNKtOu3U89pijNaULkMFdUBbed3zblH1zfTn6FjLUGmp7R
	 giNpIC3JjFbBW6S4SxEEEVPUpEMld9UIyRxSmAvvqWm4+bE6xmNA2VbawD1cxS3uTEseA
	 ELOW6LckgEUZoA4f3ifuYVx1EZgAenoT4i5CgMMl0g+B6XoRZR1r64Zc0AQfmyFWORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ObCJGB++;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962DB60A2621
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962DB60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ObCJGB++
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BILmu839938
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=XPSOKtVdWCwW4yHNYTO4F9w0Ule
	8YS7uNPlSqUWqBJ+3CnNCKouIDp0SYFwFlA/8jwlBLU0/NKNfnZRAsWQmfRGH41s
	zqXq1q0b04+c+2Sf65vL65GR8BBfkjkQ8EjZ6GDMI6jQdr5g8gsgnulYAlvGPG/N
	w2x77/uaFdAe2vpdxFkS4aejvBpQvtUGgP91lMhWqqKzE0pu9NxXKhonFS+icxX3
	9qSkuV4MyIlzKRzPGPo8bHenPhOUW6GfRqIrZn8kTRz7ECy1A7DJoyXUh630X9o5
	1z2kCes3QplXqg4hZLn0BB1iIt9Wmg2uhSv02CanTspq2TW3OTDakTGPGFw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps4bm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:47 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so595138241.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383907; x=1796988707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=ObCJGB++dcwJpYSHFqu2wgL7esBsmJc9U23PBP99p7FHeNEpCRgA6f1xrnKb49JB7C
         j/gmNVVHixdrrUYubb1wo4SpPWy8zf1TO0pogZBBCCbiS+739NQsploG0vT4t8foIYbQ
         mflvtC66+c2Dza3D6BSdA0B3kDteFm/GpVIrP96k8mBVnxSg925Y2SIhR2xll5BopffV
         d9Qe7ck8YwiID5DuMj5PGBXn0I/tGYM89TT7iTBq74RDrlexpLiPe5FJ+rxFQ+gWi8i7
         jalvl1KMgHOPH4I2GB0NonHtdV8lSTW6jxFyWjuaKQABedUJyoSxEA/A6hkrYAJ4+Dw/
         jm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383907; x=1796988707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=pRRnI07r87/HCGEK1Sg3cBnDi96zsvN4MRWQGwweq3r2nTLIotVXi3pgmHICMS99ky
         Pkxi07N3EAGO1+J0T/d+7BPl5dqIGZ0wmr6U3GVX3l6U1uD55OIN5VPcmcEbiKXdtVJQ
         eaaLD4HNhqk0BDGNlkxq5eZoDp+biQOENWXRQaxprUu+/AlY2dTtKd7YBBAogBIn6g/+
         olYt5MBa/4hX9HLvZKE9Acq4o4CHcJngT4bpZ6aoGh0gq3OIO+W2oI0vyR1JOU0PbpSK
         QjK9UH4nhGJ83HxDUUbSniFLpoZUxFJ3A82x7kHA78/87z5DvVrB74f/8vvoU29urQnT
         A2JQ==
X-Forwarded-Encrypted: i=1; AL+hErGorW+j+qObz4g9H4QJQGKMW+uaaiuaf9libirKk5aLLpQCMjhu9TjLytpWMzYtmcrTYTExZQr/kzvS0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0MCEPplvMyD2fb2orJJ4HrF99HRZnUsNtWl2zXril+Nqbvvq7
	uvy0x3lfxtyXjaCDQKSFEzQSKh8KBfX+5ov89GMqIHdeng3wXvPhWIkol+NVfhHvEU5sPA7YCWx
	UubHN7HEqy2+P8c6J4Wo5gqJY2YlIl8YWKjdiUslljYRPyM7/9ecO9mtDfkjFqwlnMg==
X-Gm-Gg: AZFdTZdZa0a33sZd94V+At1SxJejjNOPcu61v0JqB8Qiv1Tx0QI5LvdDtQnXEnPw1U8
	XQYxWFc51CtHLqmkDRxuCSRBpV14QN2QibJSdE52je8wa+F1vug1uJC4wqvf+C9RKea7UNZm69T
	DI/tFmYSVh5jyXSm2pWaDQs0ID0j7bWklwc5aAIBlsvmcAgVHRof1zPJp1vSUEqBCP1fFgmiiGU
	0T26X/7ybqp/+Ru9vpVY/Lz3fHxb4bIoSpyzbYMYJXE2HxS3U7kQ5DiTCNhKmd+kuT2U38apank
	7ugLUdaOiV1Oyg04SUJQhsn0zjhMLd9X6WvCcbURXadGU1yGjcBC2wFhHQuMJAmThAIqxKrnk0+
	kBmZGa0gWE0EJ9IcC7rpT6ZIP6kkaKIFfEyJl4I+hK7KYftYnyvaXIJ+4vTnlR3fi
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id ada2fe7eead31-7dad6acbbf0mr3722441137.32.1796383907091;
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id ada2fe7eead31-7dad6acbbf0mr3722427137.32.1796383906652;
        Fri, 04 Dec 2026 03:31:46 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Fri,  4 Dec 2026 11:30:52 +0000
Message-ID: <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX1X8qVgBpJXNu
 +zvj/ILLTORDmns4RQxM5KSN6Iab+jX4Kn0EWm3SPFW+9I6FetOk2bokObNVB014hrMZ2695LyC
 TWQRufm65I6+KuomGFvn+C5eF2Yy1sLXe8aGnfBWJdB0xbZxA3BbuwSQIuZw1CVnSsBGCxgpcBA
 trKcCdk2gCpeyJK3nssp0wNpTATdXh224bzB/mArV3eFj1/CtW+cf2wG7cr8CeKX9z1GWbRbV0W
 OZvSesWrAPgKurkqlrGp0jJ0TzQjjl+BxJ45wEVQEk5v/wr5OeK9594AjRXzxhBHlmATq/qc9j1
 Ziy0nicLVcK3++AnKNCCzFDCLCw+GxF2pmnH7zaUCsTs8cAIjQzQOiA2cf9RJ0OVv9ut6w+jT22
 v3g4uJ9tJLsHRVLzU8E2chFKDL3PDDVcRgDy7m7+vB/fcXzhSrgI5TCu5Qeg3rImPq5/Opa9hbV
 VN/JhWLJECjqq9tHAGA==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a4a3 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=TD8TdBvy0hsOASGTdmB-:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6dsuKSjG6/Pk
 8cGTAyY6G4q2QBy7qGZG6wdO71ZVGhSMlKpYOszaxKhqiKrYzWRXJSiB+iM9BMUeszE3tkQfeti
 hRNmiHPyPLDOxJ1x207yWkKo0qvaKCM=
X-Proofpoint-ORIG-GUID: -EaTrxsgPx6K-I51PIm2bRSO9VWdiMmk
X-Proofpoint-GUID: -EaTrxsgPx6K-I51PIm2bRSO9VWdiMmk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 75 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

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
index 5dd7f2c51d5c..f9a3e9cf4119 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1465,6 +1465,68 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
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
+/*
+ * "Speaker Protection Operation Mode" is read-only status. Enter
+ * Calibration via the "Speaker Protection Calibrate" trigger instead,
+ * so a stale alsactl state file cannot flip the DSP into Calibration
+ * and nothing can leave the system stuck there.
+ */
+static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	return -EACCES;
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
@@ -1505,6 +1567,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1524,6 +1587,14 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1550,6 +1621,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		audioreach_put_sp_op_mode, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

