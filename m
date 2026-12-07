Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666543;
	b=vDpfboBE+kXdHAzSyrqHvwRdOnW+1UUQ8DnVBCcaJpFTEQk/5nS27dXfQobKwY0Io1q0
	 N1syo9xzklSO55FJmf9DMmp8KIHhAvg5Ouczdsr5rfnCZqCigDyEhk2oANuLvZSTwQ6cf
	 sC5ahlz+drrcV7HW5CyHFsmORBxGsP0zw0rmgNSmLmnIamIqUfV9XOL4DopqAqPCNPZZD
	 mAfaaqDxUStqogVzz6xDMDpnufH8arjuOQZzKci6sW0TtgTAajTfVe45aXyHuJivME8Zx
	 cvkjkDtgPM1p8ctaARaYR/bSxDou6Fk1uvwrlB7FBRlb0fXL+4aOeerZkN87y/QfC5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
	b=tB/9qMn6xVOImeWeW7jLhGhpIviYK5B1a3grxVDODD8oT3PTQAjEPxrfT9V/c98v88xE
	 gVy0xAZYJ8zH2rEqJpw5mR1RMtqS5SG4J7xogr/4/ZBsVgYFto52OxjY04P8cezZb4WTO
	 oSvxqu6C49Ok6w2YfKvPQ2+ZJWVPbcb3BQMzugIyz2laSmZsB2kZQS+zHZPKOZu0GnI1T
	 ZrfEz5VDi5vjmvdvHFxmJKOcVyPjqLe2vAAur6rCCcswhjl2F/3DVa7syrS9obs87LRe5
	 QRlXb0CVqSePh/wfjxFsK8ArmVHTuBvWl4wtjHeHlcMM/V32BzfWXjbYTbod5QJbudw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1E5606A335
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 18:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1E5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWgFm7r5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QK0wnYRX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVvX1887520
	for <linux-sound@vger.kernel.org>; Mon, 7 Dec 2026 18:02:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=; b=OWgFm7r5HUKJheT3
	sfUoTuNcw8SA/UPVCRS+eLuvXQaB6CsZwdBG5bfRhIiWskRaqVKukPVuSqcFNrfV
	w4O8012OpbGPY2TpCQB2Gn6dwMVRb4FfZgrF87QbNjIS7qUVFic8FS0vovTdBlV4
	AJAVzHISJS1wPB9oRwh5+2o8hyT+ZhU86x1CLL0yVNfMOH4NUwtnEmBA8a+dT+LK
	i6WsbhmLn29ihhB8IcY8Ovd9IegugVxMUN/W9vYsCnvYSpE/VmKyIhJ+LB3qPeSt
	1caNDK0Lys+24doYYB3vdt1RXrjFmVi5Akpi/wP836ROl2fYjhQPc63qmvKL7iVm
	4JQSfg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8j8xt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 18:02:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4522578a91.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 10:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666541; x=1797271341; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=QK0wnYRXt98FXWoKyia2l2KGJ+jik2SuUo16yZjn/fQlZWbW7hdSrChQQqWR4a+TZk
         IPrhLAIMCFfQVImyixO7bDfgGlXV1Zepw/2qvosWUw3LRIFuei9OpCOQRC2yrvcvYpHv
         1eCgiHDI8asU84ACSJXAl3ijzpZwa7eVIXe7cWiyQWfyqV5JUavTfG1G3Qbun7lO+1il
         0rFiUG5fQ4lEr2D93JpQTRt9wiZHD2H+iOGzLTFerry7o/l3q17Y++JV+ah6EdeMLAQS
         ZLvxSdRmLZCj6pfq9ArbJ+XlcbczgQeCQ+9uWPn746gov0e62e0gFdsKx8ZOk5RSzSKl
         nQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666541; x=1797271341;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZ4oBtDLsDX9ai1W6JCyHZpcQ1z/HuSrf7ld5lZ+DGs=;
        b=AqJ4wVYufi2snU/yewbyiuctoV5573Hi5YypcMwVR+wKCjOizCJdgrcrVuU17Sw++o
         M05EoX45x1wLh4h0Z8w9f+bxJWAIuHbemaFPKqdWFo80AGZKtWkGNs4S6jnkVKjp89mO
         h7kTG4ONuP72YU/+LQVzp++KZB3XmAHnWMVLogZyxmVYDE+RA+xk5gd8DS+cz/zMhox+
         ug03karsUitVhobC6+8aupjHaS2mwY9hP0dJ4WaWWRzaVztHXiLBG/mR6lU97BuU0rne
         VXZQ5MNvnJ8IjWobMEs9KFx4q8LXUQmeARX1dmUGxaXaB1rRWkG/3OyfUsd1SmjDHFg1
         Futg==
X-Forwarded-Encrypted: i=1; AL+hErHToRCoWfTWT/cjDdscuumcDaMDTrDTsFsXRnHtU/HF7qEGcFP6l9enoWpeZFvczRT4T4P0d8nDmQyt+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqnH68ytHIBLrHf3rWdXdNRP6nNjSUc5XjE6EgT70FPV0CD7ba
	/7SmbFkl6EZUqiJ+gepGycKiNrywpIDeYJSEexYLiAMDUuZZVMlPtIywJ39QByY9q7VY/MdNyan
	7YcgB2O3EdmsmgtbuHFvMO/OXVAro6qHfD8sA+VXYeNdVSsr7ch5KjuT3dM41DQC8Zg==
X-Gm-Gg: AZFdTZdkLT8twq2k965R7c4wcCM6ECDD+Y5LJox6TZq5nScVKjobsUtqSO1UxW90RYr
	SrIBu5SKFonTB/5567hg2lZSYpoEyOUb5sSw7sGf7+QDu1WOiXsMit34YTXMwK1y1k4RWksLHLE
	gh8SU19M8FuLC7fGgWJNLRiNUG+4E++Jzj3Wzbt/QA70xVn2m8c5Nu+5irjGEc3KV7f8RjSaMt1
	1M5GeHsnGIZgvernPthPQQAvA9XqdjyH714u0/QCiLc5m99wMEGD21C8atBw5y0AQh20Z7B7pg2
	tDSyVgXFR9Zl04YV6Fa1TM24/b/BMuCYsSSvnC19eeAkZZ1FuoLrV3h+jGdxFU9UDgMkYEWk22D
	8u4VZ70SDzQ9Rn/9lGLiGNnjPKs3I6/QiStoxBBpEydndkh58ybab2ltKiVIyy+YLBs4fPg3PXh
	AbIT2/HPpXkg==
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100357a91.40.1796666541393;
        Mon, 07 Dec 2026 10:02:21 -0800 (PST)
X-Received: by 2002:a17:90b:4f8b:b0:3b3:bd07:665b with SMTP id 98e67ed59e1d1-3b5e06844c7mr11100326a91.40.1796666540881;
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:40 +0530
Subject: [PATCH v9 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
 version string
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
Message-Id: <20261207-add_shikra_support-v9-2-0de030b0b6d0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=1281;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=f/nwwRyjnEUJbdgBBiY79dBsBgqzfV4KSRegkdQpAWw=;
 b=6m5fL7Zk1lS83rEy8QR8hGJ7zlt3wg85MJ6KFVZLxMM0LCvHteSwE1R8RiCnjtHCIgcQ8oFs9
 st2+tuXE9PND/OysE6plSRo1Okbr8gSj0OhOD5R+9OlKzilWI/MBYqT
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX6bhNCqAzGQrd
 L2Icz9nyDT4LvcDtz7NrFuMqvu6+IBiL6RZTVqsMCeO1Ew9AA5BOTxVBnX+r94i5Z/TX9RlhIkB
 JB0V9wnAHXzf/n/nQpfMFJ2Irj/LgDw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX0MVmxXkTAxUo
 NZWe/Lcfyt0m7Vtbn5rD5IJcRlDlyf2/j2ZHhzOsb4EEFzahh7n6yKWdCFmxReDzHL7Es5VM0ru
 1J+OPiP8+w3nHriKnPCkDozACaVvU/egdwFxrEkswJHSETY2+/BXKQocjsB/YWsegg2uLd0IdjY
 rpklG7POy831vjoI/PWPtVOz4mRc9GxxhG9PIfTTvinUL+nAOQh9O7wweVgiddHxpCp9iaQ8aXg
 o3fkjkYjHQSQv+Gx3s3kPqf1Yld0hwVDSeU15dOkXu7/mAjOBJ0VzQC8zF3XBcH+JwR+uwYPCAw
 FTwtWPK4iNga4UJ5kosTJGdXXu2vvBP90ATJjUfbgwgnMiA4oi5SvfDvIoEhMcIBas8Z/D70lem
 GgAmBzI9sP5cTLBnb6LwBDXfjEUDI6IoJna64xlnbRqZXznVpPaj+qFnAZZFLg7MT6coyCP4Bf5
 jhoP0Ln3Slm2a2BXBnw==
X-Proofpoint-GUID: PQOMP_Qmr592q7LiZMrEbcsBPSTyFXQs
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16f4ae cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: PQOMP_Qmr592q7LiZMrEbcsBPSTyFXQs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-macro-common.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/lpass-macro-common.h b/sound/soc/codecs/lpass-macro-common.h
index 10ad682019fa..573b2145e1c4 100644
--- a/sound/soc/codecs/lpass-macro-common.h
+++ b/sound/soc/codecs/lpass-macro-common.h
@@ -68,6 +68,8 @@ static inline const char *lpass_macro_get_codec_version_string(int version)
 		return "v2.7";
 	case LPASS_CODEC_VERSION_2_8:
 		return "v2.8";
+	case LPASS_CODEC_VERSION_2_9:
+		return "v2.9";
 	default:
 		break;
 	}

-- 
2.34.1

