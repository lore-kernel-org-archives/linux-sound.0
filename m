Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129312;
	b=uvD0HBfeHZEgrGxLN2jK3XBsfKF9khxcYaJbBOZw8K6VCHUkrCBaBQp9PJFT3rLNVMxB
	 mie59aW5f2AazJRbIJOr332FWYhxb4cJyMH362IzddIrB1AX4D7MmQn+U93AuqhKZhI2o
	 nv0GpzbyRtt4HA6UfB2DTT9GvJbE7NQBa5cIwY+7lRf+7VRU5yKwgqwipEweI93TFprhk
	 gyb3du0BSgSV7G/gu20c0ggcGHtw6XMIgmQTHAnFF4A939yvfys1Yr9nLq/2UZTkYti1J
	 RDA0B0Z7IaZFLPfVm83yPtdMjA1jUMXaxcz11F+NsKoGO80AwixMQoeo6z2FC+QWG7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
	b=o+v0hVV766kjqGh46nTZbEhI+Gs2n8KHSuDAXh3Nb0v1ifNk8PeafZH0nRtYjemgz24v
	 qhKrNJXqOc5o6ZMS7KdLform2ws7B7loV6q4GA9bERB9VRq5vqtCvwk72d8WqUjCVDTD7
	 fwXKRVjF/w3nRNU2LOXUwXAPfmYfZO/5M+pghy7ATOD/M4iWQaUVGuHhevKS5nrPd0crv
	 5i5N03NEqJJ+SLXyQ5kLOJvW9GB3YV2e0acpdE+0oNlVZzuUTRxVSNtVF32rskm7HkLg/
	 ql8MTetPnMPsBsai27VSoZdIr0OFaFg4ow1RguIYsg1hBJ19H+wOrDtqNB1OtTlAFnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZCcUDfE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24286606BBC0
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24286606BBC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZCcUDfE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQa5X1379134
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=EGJcqro5iFZm0LXv7sD0WNqbm8O
	omg5YRxknNSRvbqJoy3nV8pWx9UmGt8/0qYSBe/WWclkLC3SZkHxffMqJaaVHl7G
	9M7bqHfdWVbj8tfnG3nZxwS3ihi87WEgB5Wi2gsXbvKlhHe+C1DFM4cDIT7LpMhO
	ve0NkQq5v59HdQetN3hHyITI/gKF59uLtjevXjozd8hFWqMujOwsUOHQ1rmnxFoq
	AA4DhLCnyQ1nfhJuu1DHKQLOE1uHSPCtawjwNN42Fu5jqzF+0zjk2bRfXQF1Txtz
	qkHYfcX36n9DE3GN7HUiKrEJalcfTfYvKNFzqt3eX3TmjgNiQnCTKx8xFtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso1148831685a.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129310; x=1796734110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=iZCcUDfE6W43t5iib0EsqwH3tCYdRTRO7zYEUZYdXufVq39AK0jrRkVL6eF9Bf7ZLq
         FjTue2G/+ClU9WIpHtdYgesvweH031vWipZI48fBjHlYu+T7Nhk0EuLb8bqH3qHVMJSe
         crvVgyCEqNFFM7k6fmdnQi4JPw9dnNB148s2oUFx16Fm7c0T5R5WwSeoJuvJ3ylrqgr6
         TJXOOymUdwIt9SAcACIHs9R0OdsOhcJnYH38LhLy1kjwSNFmO5/moOvVKkfL0gbhAp/n
         OaXdhIslRe5+v4LjgpJSUm0kLTegbE7EC0bkb24etprySlHzeuUeAI8q/IrcNOZuLUMS
         tNtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129310; x=1796734110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=xIK+NyhGm8dwj125WR0L0014MN+sv/dcfu4hUT+HiwUb0GbOWhe1vqaHh2IV3VM0xU
         FhS5YnnjLWfuKJDvzJ8T7HUQ0j/32Bbidmg881v7qZAz3Aewwug3vWBakY7xfz7GzFNv
         n0ykS+LjPjzo0e6OA7lPfCyayGYvks1xqn7MH3CHw6LImtuQbnBy+Y5BSIT2uMR5zuQv
         RcWW2bd6gVJeiIkj5YXHaaQt59cRoijdhzcIh180vy3RfiLsOEeLDah6GLpRo899lH8h
         MzSuJWLZYwqfTx0i/PD37lWT/l0uyC3KRA3ekiDipjfvsAwCGnhB6blKJ/IjssVJqsVJ
         t2Uw==
X-Forwarded-Encrypted: i=1; AL+hErExLUmNfgOpoNvjtx0hcePHZqdHQg34izGRe7jJSTXMG8CTZeop29cS5dCQ41270ONEXpBJo7j71CA8ww==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OcwxHk+7aNTCvEPRg0tUhduSaetR43pVWBhaYhrZLI0DW/g0S
	a4O0Aa9v02Fl0iopyJr+ddRq6NGwTUCdfACiXKlSKYs3QMJeKQYg6q5o6mRCPwUEVUkTgrYOzd7
	D+V3xB4ifIyjfT25om/+eWGlkEYo3yKlcfGln+T+t0ZkMQI5DRZzGTvhGYV4kARDMWA==
X-Gm-Gg: AZFdTZeGolkmnIkqzcvMnbG+DU8+EbYC6xY9a0VTZuaWkgpB1eauqI8tJiJLJEpzR00
	6szoG1l5RaN4+NH0h6KhOSLsyGguSNYc6tNg1TUVtbvQ/S0OV0hflAFfKWvwj+nOXRsg4UCKbzK
	gJcqb+GPJmNIGqUdYx0Mrl6rKDpAoM5bW4lfAtq8+IU7bQw1I7TO+nKq9PJf4rsvwHLWuX7tXWq
	imluzzIKqfh6N+CuanDKZCtnZmxZA/RyRphbOQKP52m+tl+S/U8Y1VzSstD9fZ7jgsIJv0r80Fr
	ctNdRP7AOwZ4YovOpaQrf9QTCTypeLMwWdar2exNU/4DWCEIFxbpRlz0zqvD4ma/L9g6F7Ik4QW
	EMWfvzkBfENjoHiSTe8Fb7vL2CUxNubMVlLYbIfxT2Lh55lyY4eoygc2JiwPn+8l8
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr6092027285a.79.1796129310337;
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr6092021385a.79.1796129309826;
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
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
Subject: [PATCH v4 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Tue,  1 Dec 2026 12:47:45 +0000
Message-ID: <20261201124753.196748-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec21f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzF+VOgkyWI9j
 JrLWSwaCKuB7Kl3PM3ti6oEIZ9XASIUK0R23xyRh72I9hFjy8VrmRpizqSLKMhF/HKaqXWHS+br
 typphHT1oU9W05NKsJFBP8G4Wgf9O/Q=
X-Proofpoint-GUID: e86gsB9K4zMlf77r1V86eymjK2A0rBav
X-Proofpoint-ORIG-GUID: e86gsB9K4zMlf77r1V86eymjK2A0rBav
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX0vcg+MhTiFg/
 bMUhKr+wt2T+zkk9qQM2fIRlggz3DTe1OVj9D9IsV0m1uVEUDvAc/c2oqvs0suB5x25rqRLZSJc
 6OlWDD6MLoE1p7vTKW+KdGkzqfSVaDoxentiTV9qG+IVELGGABihma2y+ZuDtoK/lNOYYFtz8dS
 vi4jve/GzXdfAiDWQZamr5WW+i0h32Bw/FxJruoS6S4Nuai3fVcnh6SDdo1swJGnFw7yFhcbGbk
 XGvWuPv1wJggcGq4X6GGlZb7UQVRwZ7ou0Efo22e35vLCaHQP50NSNbVJ5dhLH33H0vGhsuCzoL
 0mrOZA3Cmd/IjVsRCCd6j415USyUTdWfX6YYNE5NonLubFkxX0pLcvc5uxz6YsV3K+1mEoidMTB
 G0C2fdRIczK+8kc7JWINRZY8iFvHAAz8QlsWkBEP3KNuRvV4bRJZhvH0DcDt5wVMvGwuf4VjZ4+
 MtYS9Lauh2YdT2kFB/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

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

