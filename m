Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383911;
	b=shv9NzOUG7pF5azgSSwoFy+qbWUpEkgSIwaNWLp0n+x+bjdqUE3oPaAKK2PN/iA1nC0V
	 qG0GOWMoKEyjqJL8dthLLMOfsF05lhYuyC9UP1IxKE1c69GNdJ7Sd4r8QvPDwPFhaDYfS
	 5KbZXu/VXPH46ARsNJjYBVbyHM5s7q3mXIIlUZQjPFXss9jB9YAu+O0zqrfvpEyNCx2tS
	 J3/HxJ8m/S4egOXLP4LwypqzMdnPSZ+oP7tAfkKBcC0+Nsi840V7ub9dJpQe/r4vgFGbV
	 HLsht0VxJA+wRM0Ry3KO9TkARokajV5o3TWlycknCL/sJJqBkoBW6nmxT4udxlZo5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
	b=Bs50riwVCZBNsTb27odz7hTES0q7DS84NSzoYFrHRwwtOSivBiKaXUMXTHoBevjHvpAV
	 6d5k2w2PwiT6a2jxiXBJwSlIp4c5bSIiXxCYQHlUtFuxWWyDi+CjVPR51qIWnPitNCSVy
	 oNsw5U14M9zQp60O5cTUNdmyZXUdTH6CgDbx+DTkK8ZLm3sunUKLoF1XHYkVXCefspNqc
	 YkAEnaelY8/4B8gYscAKXUUJnkDgF74w7WqTHyw7aRbf+mLbmaHDQJEC+j1IcF/Enpm1n
	 bTNlVNm8eP17yNGmdBlM7ZGpR0zhjhVHqBhJ4eV7c/0hQDgnbGnWSDWOAnZdtvjcjzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LyiSYpv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF6760A6F62
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF6760A6F62
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LyiSYpv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIOWR1842646
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y40gGs9NnNb
	34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=; b=LyiSYpv/fZevDIo88div6VcOfCW
	CwnxNBbNSayMxthZ1IIBzXv6TmleYT3LIuyN8v3DkvwnDIVptS78KjPYiMi1o+i6
	VDlJ/xt57AzRx3LV5cKco/dieK0NNyJizH0FWtDRet7j7w9hqm+787iCBlSpamyv
	v7FrVuO6XTOwaLRh+dV78EXZUUu1tB9o674ZZa2O3tM+So2DQHrcjvuSDXmFYcCN
	buYzwOKGYXWk0Pz5JNjTlRT0R2qTIfpjItfm0UCoxXCCcYQPCWoDbfCS5YlZJeD0
	z0Tih4uaH0voTj51ANyJ2i0cuifubYOoEsDg3MWiFu9pTyJ2yKjoVzTSI4A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q138d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:49 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so502481241.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383908; x=1796988708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=KkSYNJTcR2DE2iVSiKFc8mZkDLuPWBha5uMY/x2FOHchQ/LstiaAcP0WUKT2YdT5Qr
         7VJ2qPrD5DwosabdH9Vvsib83LDFryzRy9pUz9d7wuLHilsPIXIO2UuYCMifsBfeoB4Z
         OF4IbAXl8+Dz7Oxiy/ybZ0OrZ4cdNqcIOhw67wjNV4jaquVBlLhXFoJdzgLCZelfRq1Q
         6bCLN7qAGPkrKF51344uxKfUqJ1u/M40zB0IXShbnZbtQPpLsk2VRLG0KRykh2lmW0s9
         Hzfi8AZoe2cGJqqukx/0jrxxgkVh0JkZoejSkf9CsadxHu2r8kMT1BwLiAQBPLif26bq
         khWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383908; x=1796988708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=0Z1uxb0Jgxvpotf9CDnsMyYhk9We97+uxnjFfL51uw1wR/l/VHzOWRF143HbIg2lwT
         xTRl/Sde54GjGsw2wTLVouW3Jj3SDK1WrKk35kGWp/3lutURbw/xi2YowNnLUX/vhB4n
         Y2EQciwQPn62e28a00bLuhqEOxyu8MFIqaldQyQO/bvsWyUgiLBTQzIx9oSppCcto8wh
         M8rwSYoEpTr8dxpOSUMTzD/3vubxF1xnF7vEIV6d6RZuptq1rn9BXKDWdJ88JhHN1LBF
         LojHfvXO5aYWjqSmzlTIlXk9PUV7kIyrEhy/KZDDcHYIH5wx1rI8xbcntj4oYywtiNXZ
         Jw4g==
X-Forwarded-Encrypted: i=1; AL+hErEMD3bYwA8nOWEb0mfgBO/UOU2WF8A1l2MVM5Hf2tp9zeUqJOJP2mjD6h0w17MBF7xhhsoDYiFm3j1Rrg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/GQTIlBI50hvuaSd/iWeLY9s6NnAc1IpARXd1Hx5zZrjf/k0Eh
	BYrv7vGzrQKVa49cIbo7g25jYVne6iughXL0ToUAw5zt24tVUM3lrD50XR1qONuyGkVCIWYr/DL
	HhU80HvZSmZrnE1osIJgwfxxPxTmu1jn9Pls7x3ZmJBbEZwSGfkgXzmyExMxvNtb0lA==
X-Gm-Gg: AZFdTZc7byW3Y33aAImgq7Imy/XpwtUwbmMVQxY0mZDmVTPuAICWiNhoQiJi3mfpXer
	l2iY8/ln153QOy8Iz1B5+eF+XiPX6yh3/C+cqz6OvJtjFhCn1Ya1jUdXWSBDtCemeYFNqMRj/Cs
	GjMInLvXrq3MpwECmQINCXTgm3UiB1qfeWMxGyyzcQPFkjP2FdGA+O77GmrvcNMgvbXi9IrkyL+
	CDTOenPJgzKWDxQG6hhofjjCaiRoHWKlThRQlC3we+beLV4s0asfnbh869Cm/1XdSri8ScwifR/
	fhW4FheTBfK2BJUcQiYV2q79RNf6JJcduAsggnaquLFC/rnxJ3fqScP0NI6FtlxHyDAuhcOtDdN
	sXFT62jy7SbY8EA6VZ7pao3lZP5inKwb03WPzlkzNakuzVYvOC2kas+hTYYdwMePg
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387680137.16.1796383908528;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387634137.16.1796383908092;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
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
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Fri,  4 Dec 2026 11:30:53 +0000
Message-ID: <20261204113101.1141644-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7wCP8FM6Jxfn
 BZFKpsspD2YbuICTF1/5Islj0UxJAo922Dxi3s0shJ/uNkyv2vZJlpMQlsKNQqFuCFY4rodJ7H0
 iIIEMFz7YeKmMGTPofXa2thhvqlkIA7Qte1PtgMqgObWRW9bszuo6SdCcHGQm3P3VfzqWvfkj9f
 xr1/VWD68BUKFypIXdLHlogji1CSicmu4rBD/yOy+J4e3ohppNK9sGIlROEERtNIt5ki5+YP/MP
 ovNhUlA8XNVRcYLnw9cbfz0aH3YoE1HTcOc2AtVuI1a9x+L3EyHwVI9eZDb51v88HZxDVVtFnec
 oy3f32Uzxpcj/8pPDx4uI53NMUM9e/oGppT0f0X6XH3oVfcorQpgaiTn6bu6+GNuPHAoIzLccce
 7k2g+xInLj0uIyxmMY/57Mw1Ul79wu/7PjzPHxm7hrxUFFUUIcRo6CeF17DkScg1hlMaCERrMpV
 2UmxtdJ6fnq1K067I0g==
X-Proofpoint-ORIG-GUID: Tisax0rraUcNyakj-WHkQjNKZZteJkXZ
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12a4a5 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzjE80Gv9uKRG
 suMVCn0dNmO+vkP+wfDOSq27Wy2DpvsLHDeK+4+VqFFZA2BTZ6PpmAW3+1AJ8MgIZr4EVKxHKX1
 krD0oAhhCl/h4e058cKhykZoHPug3Ks=
X-Proofpoint-GUID: Tisax0rraUcNyakj-WHkQjNKZZteJkXZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index fd803d6ceccd..d1f6cd2b6635 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2064,12 +2064,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

