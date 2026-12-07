Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666560;
	b=JdVfM1xQD9XJx+jUHzuU7ShFP8GDtYmQx1MtafOhYlAaC9eSSri38lE+05GQgyvO4Fqu
	 b/mEzWrvSuaaVKKSralMbzNO/jbYqL1PhTBuIpNOv5EsCpw+gEymE4mn/n0TAUakw5R/j
	 KBobndR3L35Cv2t5qGotKGgbPJCC1/HiwxWa5gs84H44zSbootvnfJwThSJFf/8qK1d2c
	 /pHJ7nT743Eb9OTkxUK42KsyEA7bLaYL6hrhobbTacrTbP6kOpd5Vkc6YoaZuJJjv6F9R
	 zlPkI91xdYpEJI38Cs+wGh/9LgnyfbfgpgHv0iS9ETJjfyu60/6URfKwsi7kzQCAitQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fgGYRY8iJZVb5MG8S8mybtRiAD0IQIOXKhqy9zQ6xiI=;
	b=4KXOgTg3IIzUGNKywy5+G489uvZPpCod5isLdyQHqCAuvz1ZnRy9jpti3YuXcQPfwfA8
	 yyUcZ67jdp1KGWX/jHHrbg18dR0jJPaq6ol+1WGZK9B+I6RWCcKaiu8en3J+wOctQlUI0
	 5jvaeeOvo2snh181i0JQLe9f6ThvXvPYqwvbVq3yhCiDHZZmcuDxZ8EgM6DXHliZQYNMN
	 eKkTiTdLFXujn5tuijEEG+Tp9eefv2ngxJoBre58W93bPlLFna84v895tdVSrc4dhi01n
	 kMqIQonGTFtkmw1or1EVtlIPZhKknvq7B2YvpRYdjJ7sAve+E2NIVRGLnmUa4/r+jNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fgXZ2OkR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BiuXCYpW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D114D606A33C
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D114D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fgXZ2OkR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BiuXCYpW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVUfn3645580
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 18:02:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fgGYRY8iJZVb5MG8S8mybtRiAD0IQIOXKhqy9zQ6xiI=; b=fgXZ2OkRPl5tOjJZ
	2BYSjPGKzTPmASw87iFDdz1i44u6eRM2VLlckgtyWdXFnumRFzyQHm45kG2nE0qi
	h9T8kS7JJ+SkWSLs1e7QrUMAM/s1G8KazG3aHwW/reuyh6V9xSXUi31+BGEavrqt
	22r48gnyZvokXTyVyNq1FSv4OUOIBZojS1TNTzS2h+37Jp+oChhdL7ND0VIMcBjh
	gO6wYjsHUGGmTZ4hDsSlGWBuxoKyfqBXoyYVcEVOIK/OOh24N0Pq8c2ZV/5YHIzi
	wohdm96yvwsmHh9uQUtki0TXRmZqGpDqMpGR4b4mnxbMMsGwrNfshi6M5VAPH7kl
	jJziXA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41tjf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 18:02:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so3518489a91.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 10:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666558; x=1797271358; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgGYRY8iJZVb5MG8S8mybtRiAD0IQIOXKhqy9zQ6xiI=;
        b=BiuXCYpWyHk5XtlkfsvYzm2dtopKsVMnAVhHpe7/VNSNnP18rpRSXsr8Tqt4+kv/yb
         0fxdA0tHlDhh2NU8So9LWK8VssdECHUN9XAsXGhk7Kdcfa0RporMAIiUr3k/J/jHm9+f
         4BS2+iNiIRjbF0jNptGM/YwKudAQhZQ0OJcO0DUVFre5kr0GsAnAmpMKmOqgI0mtVYhE
         bgSHd0xj8NpGusKwGXACwhndB2/tNyyWMgejx3PlHzMpJO9Qq61WyQnMwzRMepNpYfpm
         TSU5EFcxgTU0gZaYce4Xo6mh6n8aEk0D61kgByCBvkMnp/JidB81JMuomcpB9mRaJjtw
         kd2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666558; x=1797271358;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fgGYRY8iJZVb5MG8S8mybtRiAD0IQIOXKhqy9zQ6xiI=;
        b=LyuOF+yjcoM995hhyzfWcr/Ab9jq0BRuZ2TRO4lnHMFy7jk2XzOXH/adbgn0m4kFF9
         PPoE0Lalx6l7kPmtE9Yzy99oPH518jy3L30VPewdRBPOmHHS9USjUNnEm34gCcW9Zf4a
         6uOg6t647oI7KYhd8jRSvFjBjzxYXuVKeUKQBLwJHWr1E3dpagdIajSgetu/VLdMHBwu
         BKLL6KlzbrTPC5Gt0BUDE1tcFLf1jDZ5ew4qevqePtiSA4ZC+CqOYc+jFNKX2P2Tt4sQ
         RMhSnHthCORAWrjlk7gcTx0fJQLEVg09YpFvnDbak1A22PrhdnY+Uynj1vm0bP/yGROZ
         1lDw==
X-Forwarded-Encrypted: i=1; AL+hErGdsY/qeUZLTkYWd1DSrx2TpSUTm4nnsthumyQpQgve2YWqJylS7BhMmSC/MCDbKHoCM0oIuJk8z6EwYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjY3QCIgPBxZtON11zsUdIp9OWyUpB8EaBVmdZd+rX1wwKPJte
	pp3Q5slVb7XkFZXxUj05YDNg6jAogYQAW6x6h+LiPqVHYi4Fb2ujmqAKld7xH+q99saymfcyn3Q
	Y8yXce0kpdk3wLN+RezCoH2AlOgyRKEdRkvGOe2LYlTL6nETtRReOyFzILp7XUXpOZw==
X-Gm-Gg: AZFdTZcbTT12LzV+WqDzkhCwoVJBx+sj0qXjBq9i71GLSG1KIKRjIpZqkXichuayIOP
	3fuOjwI2GHauCPJ/Gq6dw62dEKXtbfoF2tAUsEWFaA3kA4bopdaC6Z90QTO8PuRAWSP4oRPLYHY
	k9dvo3ANmjOeGRHKeaP75/6BgI1Cb/4x1l8wp4Vj9EmTv/N7icMtifctfFxkny2f/ANdj6IzUHA
	q2I1rY7ANEMXLgflgBPHwbmbZDbzELYH4iHvz9LqEGFWzg4qWDXix03s8k0l9/PlEoF8cfcIvNr
	Dlf5gZnVHIvNj8CYMweKTuhymr9iBmcL8WrsMH4EiL6dxVNR/26CErRc1oSEsLtzPN6wRlVkUOD
	hNMXh7wZhtyhFi1u8s8RMTtxN5E2Er+VX9GCddhlq4h5pSUOPF39ihplWbSNpp9ctRQYOnXlA0c
	QLt0EmtSS3aw==
X-Received: by 2002:a17:90b:58c8:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b5e063eb9fmr10468925a91.36.1796666557754;
        Mon, 07 Dec 2026 10:02:37 -0800 (PST)
X-Received: by 2002:a17:90b:58c8:b0:3b3:b71e:b2e7 with SMTP id 98e67ed59e1d1-3b5e063eb9fmr10468877a91.36.1796666557037;
        Mon, 07 Dec 2026 10:02:37 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:36 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:43 +0530
Subject: [PATCH v9 5/9] ASoC: qcom: lpass-va-macro: Add SoundWire
 microphone support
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
Message-Id: <20261207-add_shikra_support-v9-5-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=15082;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=7ODupBIYy3+w9elaTq4ihb/C6AAj3llvUlxIwFUj3pU=;
 b=19BdEvwRZPnGo6tvfldQVuEbmAz4ZdHf8XuD/tjpyMzgYZGjCa9e0O6h6xzCeVjyfOimCqyF7
 U640ov0vSXDAwwNLsqq+Ik2eS5lvLtwsxehKb0qmlp1e1vpWXR9sLZ5
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: dzPoII9tfVxu7P8EPSLKoyi3RfHXzB6u
X-Proofpoint-GUID: dzPoII9tfVxu7P8EPSLKoyi3RfHXzB6u
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16f4be cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VOJ_fMWPB0q2jxTjYlIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXwkYzDT3HpSfa
 +9ZiLTqaCjjn2XLGltaYN/KEWk3qcSK0A5R8mq1dlDkXLd2NTHV0MThtcD+Rbk0FvMGOnAU4SdH
 6UALnxO2jAi41ViypJm2DUTV4EnAJVQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX6RJzwSZC6jg4
 jqbVNEtmJ4jdTRjpTzrmh9xjv7hZayAgCgcsVz3zcm7Xav/9GUp0CZT8SnRJbSLDehNV2mkLftY
 2WcvXXvPWiKf23KWstS45dqK3ELr9HATDubGO4Q8XyPw17+CByKNUbIA2RMQ78kjMfNDQevbwNX
 UbWeKQ4NTo7y3LvqZJzDddDmqALdTEtDjp2mTib0UCU228SqwPOG/zHaxfN80yyUXp0tqJ9MnTe
 sSBc/C8t5xJQvz0PEuG9l/6xu+CWburLiyfzOAIp8qhvPZOF2vXdXdJbCAN4sCPPCU5Q+gffmmW
 GPW3JfuGWLUK3/YRwhJn9KJrgnmNuikKTzrWPdS7SstpUL5l2m9xc+lJ2uH60CkczlelnZ/v+d8
 hdS3XvH7qYrymiuUiIgXGl6ZJLKZM5sjRlVmmCYYwpBBFayaFL6Nw30+saCVS4cNPI5aD37F9io
 kebuVttRA6s3m55L9yg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

The VA decimators can currently capture audio only from DMIC inputs.
Add support for routing audio from SoundWire microphone (SMIC) inputs
as well.

Update the decimator source selection logic to switch between DMIC and
SMIC sources based on the active input path.

The ADC_DMIC_SEL bit of CDC_VA_TXn_TX_PATH_CFG0 is shared by the DMIC and
the SoundWire mic mux, so a mixer write to the mux that is not part of the
active path can leave it stale. Program it from the resolved mux state
when the decimator is enabled, so capture does not depend on the order in
which userspace restores the two controls.

The VA DECn MUX controls select which of the two sub muxes feeds the
decimator, so ADC_DMIC_SEL has to follow them as well. Give them a put
callback that programs it: switching between VA_DMIC and SWR_MIC while
both sub muxes have an input selected leaves the decimator powered, so
va_macro_enable_dec() does not run and ADC_DMIC_SEL would otherwise stay
on the previous input domain.

Add a helper to detect whether a decimator is using a SoundWire microphone
input. Use this information to skip DMIC-specific HPF programming sequences
when the decimator is configured for an SMIC source.

This enables VA decimators to capture audio from either DMIC or SoundWire
microphone inputs.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-va-macro.c | 250 +++++++++++++++++++++++++++++++++++---
 1 file changed, 234 insertions(+), 16 deletions(-)

diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index 4d92efbc0617..75944b5c1e95 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -724,6 +724,16 @@ static int va_macro_mclk_event(struct snd_soc_dapm_widget *w,
 	return 0;
 }
 
+static bool is_amic_enabled(struct snd_soc_component *comp, int decimator)
+{
+	u16 adc_mux_reg;
+
+	adc_mux_reg = CDC_VA_INP_MUX_ADC_MUX0_CFG1 +
+		      VA_MACRO_ADC_MUX_CFG_OFFSET * decimator;
+
+	return snd_soc_component_read(comp, adc_mux_reg) & BIT(0);
+}
+
 static int va_macro_put_dec_enum(struct snd_kcontrol *kcontrol,
 				 struct snd_ctl_elem_value *ucontrol)
 {
@@ -733,20 +743,29 @@ static int va_macro_put_dec_enum(struct snd_kcontrol *kcontrol,
 	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
 	unsigned int val;
 	u16 mic_sel_reg;
+	int decimator;
+	bool smic_mux;
+	int ret;
 
 	val = ucontrol->value.enumerated.item[0];
+	if (val >= e->items)
+		return -EINVAL;
 
 	switch (e->reg) {
 	case CDC_VA_INP_MUX_ADC_MUX0_CFG0:
+		decimator = 0;
 		mic_sel_reg = CDC_VA_TX0_TX_PATH_CFG0;
 		break;
 	case CDC_VA_INP_MUX_ADC_MUX1_CFG0:
+		decimator = 1;
 		mic_sel_reg = CDC_VA_TX1_TX_PATH_CFG0;
 		break;
 	case CDC_VA_INP_MUX_ADC_MUX2_CFG0:
+		decimator = 2;
 		mic_sel_reg = CDC_VA_TX2_TX_PATH_CFG0;
 		break;
 	case CDC_VA_INP_MUX_ADC_MUX3_CFG0:
+		decimator = 3;
 		mic_sel_reg = CDC_VA_TX3_TX_PATH_CFG0;
 		break;
 	default:
@@ -755,12 +774,94 @@ static int va_macro_put_dec_enum(struct snd_kcontrol *kcontrol,
 		return -EINVAL;
 	}
 
-	if (val != 0)
+	/*
+	 * SMIC enums use shift 0 (lower nibble of CFG0), DMIC enums use
+	 * shift 4 (upper nibble of CFG0). Use e->shift_l to distinguish them
+	 * without relying on widget name comparisons.
+	 */
+	smic_mux = (e->shift_l == 0);
+
+	ret = snd_soc_dapm_put_enum_double(kcontrol, ucontrol);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * Both muxes feed the same decimator and share ADC_DMIC_SEL, so only
+	 * the one the decimator is routed through may program it. A write to
+	 * the mux that is not part of the active path would otherwise switch
+	 * the input domain of a running capture.
+	 *
+	 * Program it only once DAPM has accepted the new mux state, so that
+	 * ADC_DMIC_SEL is derived from the same mux registers that the
+	 * decimator power up sequence reads.
+	 */
+	if (val != 0 && smic_mux == is_amic_enabled(component, decimator))
 		snd_soc_component_update_bits(component, mic_sel_reg,
 					      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
-					      CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
+					      smic_mux ? CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
+							 CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
 
-	return snd_soc_dapm_put_enum_double(kcontrol, ucontrol);
+	return ret;
+}
+
+static int va_macro_put_dec_mux(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_dapm_widget *widget = snd_soc_dapm_kcontrol_to_widget(kcontrol);
+	struct snd_soc_component *component =
+		snd_soc_dapm_to_component(widget->dapm);
+	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
+	unsigned int val;
+	u16 mic_sel_reg;
+	int decimator;
+	int ret;
+
+	val = ucontrol->value.enumerated.item[0];
+	if (val >= e->items)
+		return -EINVAL;
+
+	switch (e->reg) {
+	case CDC_VA_INP_MUX_ADC_MUX0_CFG1:
+		decimator = 0;
+		mic_sel_reg = CDC_VA_TX0_TX_PATH_CFG0;
+		break;
+	case CDC_VA_INP_MUX_ADC_MUX1_CFG1:
+		decimator = 1;
+		mic_sel_reg = CDC_VA_TX1_TX_PATH_CFG0;
+		break;
+	case CDC_VA_INP_MUX_ADC_MUX2_CFG1:
+		decimator = 2;
+		mic_sel_reg = CDC_VA_TX2_TX_PATH_CFG0;
+		break;
+	case CDC_VA_INP_MUX_ADC_MUX3_CFG1:
+		decimator = 3;
+		mic_sel_reg = CDC_VA_TX3_TX_PATH_CFG0;
+		break;
+	default:
+		dev_err(component->dev, "%s: e->reg: 0x%x not expected\n",
+			__func__, e->reg);
+		return -EINVAL;
+	}
+
+	ret = snd_soc_dapm_put_enum_double(kcontrol, ucontrol);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * This mux selects the input domain of the decimator, so ADC_DMIC_SEL
+	 * has to follow it. Resolve it from the mux register once DAPM has
+	 * accepted the write, the same way the decimator power up sequence
+	 * does. When both sub muxes have an input selected the decimator stays
+	 * powered across the switch, so va_macro_enable_dec() does not run and
+	 * would leave ADC_DMIC_SEL on the previous domain.
+	 */
+	snd_soc_component_update_bits(component, mic_sel_reg,
+				      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
+				      is_amic_enabled(component, decimator) ?
+				      CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
+				      CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
+
+	return ret;
 }
 
 static int va_macro_tx_mixer_get(struct snd_kcontrol *kcontrol,
@@ -948,7 +1049,6 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 	u16 tx_gain_ctl_reg;
 	u16 adpt_ctrl_reg;
 	u8 hpf_cut_off_freq;
-
 	struct va_macro *va = snd_soc_component_get_drvdata(comp);
 
 	decimator = w->shift;
@@ -965,6 +1065,18 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 
 	switch (event) {
 	case SND_SOC_DAPM_PRE_PMU:
+		/*
+		 * ADC_DMIC_SEL is shared by the DMIC and the SoundWire mic
+		 * mux, so its value depends on the order in which userspace
+		 * restores the two controls. Program it from the resolved
+		 * mux state of this decimator, which is what selects the
+		 * input domain.
+		 */
+		snd_soc_component_update_bits(comp, dec_cfg_reg,
+					      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
+					      is_amic_enabled(comp, decimator) ?
+					      CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
+					      CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
 		snd_soc_component_update_bits(comp,
 			dec_cfg_reg, CDC_VA_ADC_MODE_MASK,
 			va->dec_mode[decimator] << CDC_VA_ADC_MODE_SHIFT);
@@ -979,9 +1091,15 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 		snd_soc_component_update_bits(comp, tx_vol_ctl_reg,
 					      CDC_VA_TX_PATH_CLK_EN_MASK,
 					      CDC_VA_TX_PATH_CLK_EN);
-		snd_soc_component_update_bits(comp, hpf_gate_reg,
-					      CDC_VA_TX_HPF_ZERO_GATE_MASK,
-					      CDC_VA_TX_HPF_ZERO_GATE);
+		/*
+		 * Only the HPF zero gate assertion is specific to the DMIC
+		 * path; the cutoff programming and the gate release below
+		 * apply to both input domains.
+		 */
+		if (!is_amic_enabled(comp, decimator))
+			snd_soc_component_update_bits(comp, hpf_gate_reg,
+						      CDC_VA_TX_HPF_ZERO_GATE_MASK,
+						      CDC_VA_TX_HPF_ZERO_GATE);
 
 		usleep_range(1000, 1010);
 		hpf_cut_off_freq = (snd_soc_component_read(comp, dec_cfg_reg) &
@@ -1007,7 +1125,6 @@ static int va_macro_enable_dec(struct snd_soc_dapm_widget *w,
 				0x0);
 		}
 
-
 		usleep_range(1000, 1010);
 		snd_soc_component_update_bits(comp, hpf_gate_reg,
 					      CDC_VA_TX_HPF_ZERO_GATE_MASK,
@@ -1207,6 +1324,39 @@ static const char * const adc_mux_text[] = {
 	"VA_DMIC", "SWR_MIC"
 };
 
+static const char * const smic_mux_text[] = {
+	"ZERO", "ADC0", "ADC1", "ADC2", "ADC3", "SWR_MIC0", "SWR_MIC1",
+	"SWR_MIC2", "SWR_MIC3", "SWR_MIC4", "SWR_MIC5", "SWR_MIC6", "SWR_MIC7"
+};
+
+static SOC_ENUM_SINGLE_DECL(va_smic0_enum, CDC_VA_INP_MUX_ADC_MUX0_CFG0,
+			0, smic_mux_text);
+
+static SOC_ENUM_SINGLE_DECL(va_smic1_enum, CDC_VA_INP_MUX_ADC_MUX1_CFG0,
+			0, smic_mux_text);
+
+static SOC_ENUM_SINGLE_DECL(va_smic2_enum, CDC_VA_INP_MUX_ADC_MUX2_CFG0,
+			0, smic_mux_text);
+
+static SOC_ENUM_SINGLE_DECL(va_smic3_enum, CDC_VA_INP_MUX_ADC_MUX3_CFG0,
+			0, smic_mux_text);
+
+static const struct snd_kcontrol_new va_smic0_mux = SOC_DAPM_ENUM_EXT("va_smic0",
+			 va_smic0_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_enum);
+
+static const struct snd_kcontrol_new va_smic1_mux = SOC_DAPM_ENUM_EXT("va_smic1",
+			 va_smic1_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_enum);
+
+static const struct snd_kcontrol_new va_smic2_mux = SOC_DAPM_ENUM_EXT("va_smic2",
+			 va_smic2_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_enum);
+
+static const struct snd_kcontrol_new va_smic3_mux = SOC_DAPM_ENUM_EXT("va_smic3",
+			 va_smic3_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_enum);
+
 static SOC_ENUM_SINGLE_DECL(va_dec0_enum, CDC_VA_INP_MUX_ADC_MUX0_CFG1,
 		   0, adc_mux_text);
 static SOC_ENUM_SINGLE_DECL(va_dec1_enum, CDC_VA_INP_MUX_ADC_MUX1_CFG1,
@@ -1216,14 +1366,21 @@ static SOC_ENUM_SINGLE_DECL(va_dec2_enum, CDC_VA_INP_MUX_ADC_MUX2_CFG1,
 static SOC_ENUM_SINGLE_DECL(va_dec3_enum, CDC_VA_INP_MUX_ADC_MUX3_CFG1,
 		   0, adc_mux_text);
 
-static const struct snd_kcontrol_new va_dec0_mux = SOC_DAPM_ENUM("va_dec0",
-								 va_dec0_enum);
-static const struct snd_kcontrol_new va_dec1_mux = SOC_DAPM_ENUM("va_dec1",
-								 va_dec1_enum);
-static const struct snd_kcontrol_new va_dec2_mux = SOC_DAPM_ENUM("va_dec2",
-								 va_dec2_enum);
-static const struct snd_kcontrol_new va_dec3_mux = SOC_DAPM_ENUM("va_dec3",
-								 va_dec3_enum);
+static const struct snd_kcontrol_new va_dec0_mux = SOC_DAPM_ENUM_EXT("va_dec0",
+			 va_dec0_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_mux);
+
+static const struct snd_kcontrol_new va_dec1_mux = SOC_DAPM_ENUM_EXT("va_dec1",
+			 va_dec1_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_mux);
+
+static const struct snd_kcontrol_new va_dec2_mux = SOC_DAPM_ENUM_EXT("va_dec2",
+			 va_dec2_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_mux);
+
+static const struct snd_kcontrol_new va_dec3_mux = SOC_DAPM_ENUM_EXT("va_dec3",
+			 va_dec3_enum, snd_soc_dapm_get_enum_double,
+			 va_macro_put_dec_mux);
 
 static const char * const dmic_mux_text[] = {
 	"ZERO", "DMIC0", "DMIC1", "DMIC2", "DMIC3",
@@ -1342,6 +1499,11 @@ static const struct snd_soc_dapm_widget va_macro_dapm_widgets[] = {
 	SND_SOC_DAPM_MUX("VA DMIC MUX2", SND_SOC_NOPM, 0, 0, &va_dmic2_mux),
 	SND_SOC_DAPM_MUX("VA DMIC MUX3", SND_SOC_NOPM, 0, 0, &va_dmic3_mux),
 
+	SND_SOC_DAPM_MUX("VA SMIC MUX0", SND_SOC_NOPM, 0, 0, &va_smic0_mux),
+	SND_SOC_DAPM_MUX("VA SMIC MUX1", SND_SOC_NOPM, 0, 0, &va_smic1_mux),
+	SND_SOC_DAPM_MUX("VA SMIC MUX2", SND_SOC_NOPM, 0, 0, &va_smic2_mux),
+	SND_SOC_DAPM_MUX("VA SMIC MUX3", SND_SOC_NOPM, 0, 0, &va_smic3_mux),
+
 	SND_SOC_DAPM_REGULATOR_SUPPLY("vdd-micb", 0, 0),
 	SND_SOC_DAPM_INPUT("DMIC0 Pin"),
 	SND_SOC_DAPM_INPUT("DMIC1 Pin"),
@@ -1486,6 +1648,62 @@ static const struct snd_soc_dapm_route va_audio_map[] = {
 	{"VA DMIC MUX3", "DMIC6", "VA DMIC6"},
 	{"VA DMIC MUX3", "DMIC7", "VA DMIC7"},
 
+	{"VA DEC0 MUX", "SWR_MIC", "VA SMIC MUX0"},
+	{"VA SMIC MUX0", "ADC0", "VA SWR_ADC0"},
+	{"VA SMIC MUX0", "ADC1", "VA SWR_ADC1"},
+	{"VA SMIC MUX0", "ADC2", "VA SWR_ADC2"},
+	{"VA SMIC MUX0", "ADC3", "VA SWR_ADC3"},
+	{"VA SMIC MUX0", "SWR_MIC0", "VA SWR_MIC0"},
+	{"VA SMIC MUX0", "SWR_MIC1", "VA SWR_MIC1"},
+	{"VA SMIC MUX0", "SWR_MIC2", "VA SWR_MIC2"},
+	{"VA SMIC MUX0", "SWR_MIC3", "VA SWR_MIC3"},
+	{"VA SMIC MUX0", "SWR_MIC4", "VA SWR_MIC4"},
+	{"VA SMIC MUX0", "SWR_MIC5", "VA SWR_MIC5"},
+	{"VA SMIC MUX0", "SWR_MIC6", "VA SWR_MIC6"},
+	{"VA SMIC MUX0", "SWR_MIC7", "VA SWR_MIC7"},
+
+	{"VA DEC1 MUX", "SWR_MIC", "VA SMIC MUX1"},
+	{"VA SMIC MUX1", "ADC0", "VA SWR_ADC0"},
+	{"VA SMIC MUX1", "ADC1", "VA SWR_ADC1"},
+	{"VA SMIC MUX1", "ADC2", "VA SWR_ADC2"},
+	{"VA SMIC MUX1", "ADC3", "VA SWR_ADC3"},
+	{"VA SMIC MUX1", "SWR_MIC0", "VA SWR_MIC0"},
+	{"VA SMIC MUX1", "SWR_MIC1", "VA SWR_MIC1"},
+	{"VA SMIC MUX1", "SWR_MIC2", "VA SWR_MIC2"},
+	{"VA SMIC MUX1", "SWR_MIC3", "VA SWR_MIC3"},
+	{"VA SMIC MUX1", "SWR_MIC4", "VA SWR_MIC4"},
+	{"VA SMIC MUX1", "SWR_MIC5", "VA SWR_MIC5"},
+	{"VA SMIC MUX1", "SWR_MIC6", "VA SWR_MIC6"},
+	{"VA SMIC MUX1", "SWR_MIC7", "VA SWR_MIC7"},
+
+	{"VA DEC2 MUX", "SWR_MIC", "VA SMIC MUX2"},
+	{"VA SMIC MUX2", "ADC0", "VA SWR_ADC0"},
+	{"VA SMIC MUX2", "ADC1", "VA SWR_ADC1"},
+	{"VA SMIC MUX2", "ADC2", "VA SWR_ADC2"},
+	{"VA SMIC MUX2", "ADC3", "VA SWR_ADC3"},
+	{"VA SMIC MUX2", "SWR_MIC0", "VA SWR_MIC0"},
+	{"VA SMIC MUX2", "SWR_MIC1", "VA SWR_MIC1"},
+	{"VA SMIC MUX2", "SWR_MIC2", "VA SWR_MIC2"},
+	{"VA SMIC MUX2", "SWR_MIC3", "VA SWR_MIC3"},
+	{"VA SMIC MUX2", "SWR_MIC4", "VA SWR_MIC4"},
+	{"VA SMIC MUX2", "SWR_MIC5", "VA SWR_MIC5"},
+	{"VA SMIC MUX2", "SWR_MIC6", "VA SWR_MIC6"},
+	{"VA SMIC MUX2", "SWR_MIC7", "VA SWR_MIC7"},
+
+	{"VA DEC3 MUX", "SWR_MIC", "VA SMIC MUX3"},
+	{"VA SMIC MUX3", "ADC0", "VA SWR_ADC0"},
+	{"VA SMIC MUX3", "ADC1", "VA SWR_ADC1"},
+	{"VA SMIC MUX3", "ADC2", "VA SWR_ADC2"},
+	{"VA SMIC MUX3", "ADC3", "VA SWR_ADC3"},
+	{"VA SMIC MUX3", "SWR_MIC0", "VA SWR_MIC0"},
+	{"VA SMIC MUX3", "SWR_MIC1", "VA SWR_MIC1"},
+	{"VA SMIC MUX3", "SWR_MIC2", "VA SWR_MIC2"},
+	{"VA SMIC MUX3", "SWR_MIC3", "VA SWR_MIC3"},
+	{"VA SMIC MUX3", "SWR_MIC4", "VA SWR_MIC4"},
+	{"VA SMIC MUX3", "SWR_MIC5", "VA SWR_MIC5"},
+	{"VA SMIC MUX3", "SWR_MIC6", "VA SWR_MIC6"},
+	{"VA SMIC MUX3", "SWR_MIC7", "VA SWR_MIC7"},
+
 	{ "VA DMIC0", NULL, "DMIC0 Pin" },
 	{ "VA DMIC1", NULL, "DMIC1 Pin" },
 	{ "VA DMIC2", NULL, "DMIC2 Pin" },

-- 
2.34.1

