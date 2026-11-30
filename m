Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074478;
	b=PxuARmVczOHHdO3oL3Unp0cArJz7tQTudqlg9DW8Td/2kzyo26noQ4ECoNA0Sfyw6SMX
	 7Kuy1tiqOhPA1VavjWSz0hDT6HIQT1iX6iFmgwLjN1u+oQ8pa+ZKWRc/c+PDj0/jJdqT5
	 TjY/JR5+kw7OU9kx3o0i1DZeqUzSSewZG0pbVPxkxlIvAmHkalenWItUiyCD7lpMpF9Ph
	 WE4ofsZ4lhRRVhy67KqPsmUzTlyK/GbFUho3yic/Iy6eYuBcEgzk9Z/0X3FLwQjH94TOn
	 cnyIM/5+kSqlpQLKEuNYsSbTFPZWuG4Qv0RPdr8bplMcx8l5PKtkRHs8U3wdeksLipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
	b=wLPRJNwMsGPD90a6Dfot1YB78vphXunp9oM9ihTtB19Nc7snIaGsI7slLUwOtV2svQMx
	 cANnq3NGvMY+p8MZ6pu39KOrsn+ZqNDJdrJGr0B8p9VcHl/C6n/rkGx5vv7ywIeUdHuHn
	 R4TmLVD3Pr2Z+9/P4vFzRFAF0qYnp/6PsgAEQk6f5KpghOaPEwojm6qicC3juuBu8VHTa
	 HFY3bsdfo9AZTXd3pCJTAqf7e8PDS2MUqgTRfPPAYFuTIJYAuJYCM9ILh78kUVnkYidRf
	 pA++Uv1/kA/PhNEz5tzSfUPnA61J+QP+3D9jY09VB+NfmNFbbjCVop0ddtCbxDgS2hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CaXp3kD+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021A2606A33A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021A2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=auihmpyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CaXp3kD+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDUZ2820217
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=; b=auihmpySL+88vAJp
	Xa7a0UpoCEKtXL1PjmukUXFhuzulkZ3JBZ9vejtSFJb6mupdiF9XnPKMbM/qyLkV
	n60MBOC+nqBrStuHH0xUtDEDMB6VJdWGBy/LmVvU2Rh/CHF/25kAJO4qdn0QO2s3
	s40Mc02bbSPCoidQUMPiqETtsOWmqWSvXJYITUPr8Tquo7uIFRRTNyV1uQvY839j
	KfAPfj0Vzzy12BRfkcWlLMLtwYNoh9KDIQI0bRQLbksrQWFAzDj4b6Jy10ooUlZf
	8jAx2ViE6vPT72ZRNsSzXy98JqbxBUc+mklQGXhFCFrzj+nSSGRVKDNATqTtx+Od
	8P63Mw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtqqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:34:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12906866eec.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074474; x=1796679274; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=CaXp3kD+Wy4QxhbZDiP0mtu0wEmJcKfOzv2QGrFF9KsdMP9dPi9Eto0wKF1LAVGwYO
         w9BQdjT9BQ/Hu2gqHMrM7WwCzEnZUIfevhhX69IEHqGVm8R/0N8Aod8MqoqmRwWZlI/4
         iJt0cuo4Lsn7/vKLNFCQYm+x/qx0GuNeaxl4vkTfMI4glOvg03N1+tuP/4n+x10bTKMj
         XK8ofc2APO2EBKZ2WJY/MiGPfuOQbrK1u0P1Jrh+6KkBHUsq/vURLIG7HNvA1+MXeu8T
         Yq7RIxM5bHHpSgNNiLjXwBndGDw5wIW2xyJgdzHRYFCczB09xsKgmum/Jf16xmBiV5xp
         pmyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074475; x=1796679275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N1CS7dQEQ1nXJPldDP8CGgRWu7mKN/k0tkqKyzIGSEs=;
        b=PhzhhCN9jaofbgcG7y3zRKrqfxi385mFaAimQGLQ6K5PHXgVsmg3ex4uG5UA5eDl+m
         UdamUM/a8P/QMvubCIEepK7pd6K0iRTUmHMWIwmyPCwtJf05oBmg5yrFW/dphPwkdHnl
         wztFkLjzyrBAa+zXvYJxcH2chmDfDndsr1fUe/wxHOLlFPuJ3Q5Vke1RQ+Nix/TH/MhL
         l/bsFlqkPKUgSwvYnYzdgqc5k/1s54cwe4a7BHMXCnSSrGp4e1kJiC/kgBZFTE3PYdsL
         jgRk8jKOFNBsSzYpbEQVT+ZJo7BVoHGbp7P5b7vyr0husODRi7fvzZZkAg8lE1HcEsZs
         LnoQ==
X-Forwarded-Encrypted: i=1; AL+hErF36UyxdBXmpE3Og6nr/tzHvugoFrl8L8wOQgatguZCHDcE0A64i5gLfY8kUINjinzm7VZ8/4Tc7mMCxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+w1sozBbOMs1Y7Um4H52H5GwEFHNaIIQkXjHkBp5vgPVdXmtVt
	S+GI/LcB9JMV3gApjAQQ4ahtUNGayb0xenObDXO35BoW7sF9WFtWYu+u43Ewgwu6eM3OqOo+Lbe
	RBlGFiNH6Yri9XsfAUrZVZg9AwNfgVtrKvDPOleA+Z24nayCTAvGWjx5e3njG+gmlfw==
X-Gm-Gg: AZFdTZcu6lbo/UfZ0dZJaY4ymFe2y3GaF+5mO+jQE4NP6ZGA+QEbh0Ey6YAcX7yFXK4
	IYnIfMZ6m8gwgSYXZPp+R9MleKX/8k27sHkN7FbgfNNAdZ5qwC6BNNX62J74Q4INmDj5oL2JFH9
	iBMDhaihls5JbvPlrs2684limkQfBdPWMEiKLk7mwAZakn9rr3XZhErl3WHPSr5bYqgdA3wdbLr
	oUyyfrf1PJRRJCuByGX6U/SwatIW9uV2oRbe+KH7wWPqlUSIEb/sbDQkdZjW1SYDu+Ro29ejtqU
	Ju/AxMNvRlemfz//Q8/Nh5zFg2vZALnSHfoBKyEaMs+uIN3XO0PSm4r3HrAF8hQKpqQs5UhVfx1
	gWO2C+Y1vB8/YfD4bbw3USsK6fE/xyxZ8diMl7AqUSaw1NoDdfWbYFNLYjtunJsraV1VLdRrP3S
	41bjJ1PU2f5A==
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202908eec.5.1796074474493;
        Mon, 30 Nov 2026 13:34:34 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr23202886eec.5.1796074473988;
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm26852218eec.12.2026.11.30.13.34.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:34:33 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:03:57 +0530
Subject: [PATCH v8 2/9] ASoC: qcom: lpass-macro-common: Add missing v2.9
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
Message-Id: <20261201-add_shikra_support-v8-2-5e56d0ad3810@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
In-Reply-To: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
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
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074455; l=1112;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=SZb8f4y+c8VKXAmObSVzyBxPR3uylj62lbyHSZIa09Q=;
 b=Pr2xK4DPYvrLC++QyBsKE9SL+xPn61YJaXGae0xOJLbFmMdBMBtrwxNFD2CvsElgTePZ8bPHQ
 DFE6Xystdd3BktvGnMIb+Y88dTKzvcKRUfPPD8iKPoyp9JDznek6UVK
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: FIB1yP8M6Kv0YXk_McaGgO4eqjArVsx2
X-Proofpoint-GUID: FIB1yP8M6Kv0YXk_McaGgO4eqjArVsx2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6YZsdXH9hzNC
 j8v/vCAmwF5lDWyNMo8GOE7hPM6DsbWtVctyttb64bH7U5cvcV17QgYXuAfd/T3wqHklNx3f4WR
 9y76QRZZ7Mjn2r65cFbL89M686FsQ9QQ/l4QQbnVLjmd1dnA+0lroQOZlPgB+dkmpROik3peMUG
 wBW8GG/FlCp45JrL8jR+i01J+9t1t7k+c0MaRsGUP2xqH3T/Fjew3NDDGwDlURPh4aoMCP1skZ7
 6ddZGx24Wq1jhLub8XUNqO/bbYo+5GoDZTzBesLKJmdn2autLLNSuxGiOnTFibNegnTYArbZ8S+
 ODCaBmsdJuYLbViXGe5J2LBdFSExugK8hJUM77niBMdKiAIMTroReWAum8yIUtQLldV2R7XA9YX
 UmuUX/F/aJpVBNdBfxSKjkXJUb2VbdBHodKB+xr+uIgzSmqkwcOYjvEVMgwqUx5+hmMWtijsGtz
 dWfn7f+Wl4BSeVn/SFg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8l4NRQbYn7uF
 tdoTurb2mKvhFBn4WhdkSJYvyAu7oA4oPCO+27bzujuuY8i+HVBgTszbRxDVcykDOWoK4NbzxNp
 v9CWb9fTIhb4D9R+nA2k32rQteYTHYU=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0debeb cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nrwinYagBEXx2xsFsuYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

LPASS_CODEC_VERSION_2_9 is detected by lpass-va-macro.c and consumed by
lpass-wsa-macro.c, but lpass_macro_get_codec_version_string() never
learned about it, so the probe log reports "LPASS Codec Version NA" on
those parts.

Add the missing case.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Fixes: c73e2c5672da ("ASoC: codecs: lpass-macro: add Codec version 2.9")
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

