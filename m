Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073797;
	b=WQSe99eR9Z4yM2qFhikdby9ZdmPww463oOC1dYCEA/0oGXIOPUvVFUPi8hxkDrGNjL9e
	 fJ4TBPALqVNv+iy1dUUEAm9fLKnsvfjaPqmm0TKzhJRDENpS/MCgvrNhGkEbaGuwNEjao
	 SB8UyxYYu9XfYYsqzj1sd/VmCHo0wfSMXPeN3x0XtF1xAbwyIBOldo+ypCBHg1xArx5Uv
	 zkt9ATXyoyfI5f7NeCytbR1W2HQNzr98KVTWt2bswqz1wT1kEhp6eok8m54o55ZQMJ5JD
	 jMZLYM8DQ/zm1DunBILjEjRitXWSlB14uZ83zTdGJF0nZ5Jc2K2lrRiXoqaaTasrrbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=mX8stCS79SiqQl+zNfvTJoReWQhi72cI4Lr3/8R/97QOYKqfQGnLwbVdNc4xb6ZpGXo8
	 B3irkqCb/q3W0X0BPSK9GiiVp9/H+ncK+5uPrOoAd1Lup92NzP4F5EG82atNNhnzcvMjX
	 m12SQ3LUupzbvOFEAeW4VVV+c3EJTQYmavinvsURAbBA39ViQOBBjUs1modhA13PaY0na
	 CAdK8452qBbldUFGs4M6QxHoUWuMAeXaelQ7hV7ULCd5l9Kjd8Wr7cT6Qz4nSklNPT1pv
	 Pa1uEmDrxc0k938IA3Qx65gNmC+YCge1y4yCNZVU6NOrO6tKm89VfOEC5u0U9xen/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eGTWGaU/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oiux41BT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119EA606A32F
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGTWGaU/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oiux41BT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQCaA2032717
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=eGTWGaU/d3Jn2uVUXu71YxLwI5E
	WuoAa5w9eLnK0YcCVJVyu4kamJKBb5MOGO0cq2cVgOeGLlDRptPU34HPVCPXD5KK
	JoluqFFsxWrVG71qCVCp7VJRvKApgrqz8Jmql0KMl8CVzQTkCFh/EBoQk6Htw834
	0YhVKxx8gjQvWhgWM0NvyDI02tBQ++Hx1omqUNmjQ7saGaXI64NfG+0LETZioeIF
	C8G6TwgNmuvMx3hqAeE75sMR2/XtPshL5hxrd71REUU7vcx9KhMSQa96gHM97tqV
	YPa7nuZXaWXcWwa2GLEiNp2r7M+WcihYzjXTqICffqqZN/kq2nZz1KASTLA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hgq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso1467326185a.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073795; x=1796678595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=Oiux41BTNGIfB6Bxmb0//VNS8xr5Uw5u2nXIrlOg/rkueGRwCkooEfkigG2JU8invi
         +HOXSmee6k5LgAaykpf9T+rx7uQUg8vNPQ+zWFa46D00zB8mm/E4wVpnrTyGb0lo/ZZr
         yCIzXf28r5Wb/jiHMulacnk2gxnzOXZHBvTweXmO0AWa1PdECIIX5QwzsapwUFKWM6Ec
         /vYscKh4q3T3Q/B6OGEjBPL8AI89RDmL3xg/O0wMHFV6xopJ+QS6Aqhy6hnr5Vu/Rdwg
         adg2DwiT28uNujD7IL1+IwRXuHaN3srLcVPTIvMzz/sfvE9AOTGgyGwtvL70JIDsN6T7
         iQXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073795; x=1796678595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=ZW94PF+gjmRd5bz21dLN/zDO/LsWX5eDM2TU5ty5HkGl/EqNlEPw1+ZtVK0dLJMfub
         VDxLCsoLabb1C2BBO7Ppbx8+GmZM6TxtViQofX82g2nqWzWacPIMWvs1ToZ4NCPqpSl6
         q6gTfzkIphvzoscYxCYrPYrqhMOLCv1JZaHPyzoan959pCL/5njwUPU8uycWcL4Z4OGH
         9py07QW7IV+rO9BUR3iZzB2Dg1F1BoVTyl8f1XM7xXm3oDU6B+wXUVTdpv7NIW/xD6jF
         GV1xb3fFfJxnO3d+FVYTtgvj+kdUXDG2LZfofRIrnyfeP9J5w96eZ92FvijVTzxLQbwc
         ae/g==
X-Forwarded-Encrypted: i=1; AL+hErHYixabeR5Q8CTc8OI+JBuCbb+Slsew6ApUNsBpMtQNVSnMnfkDcbdKlEgL6WAV+HNJVbDgTO61KhKSrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CdwIuUv5H4SzEn0zqAh8kT0jasXIV/wH1lLB2Hjk5QbslUT7J
	g/XVIOFefuoF01Wr3apxErkGuc1Ql8GuU2Pp+nVj3Rwr3it6CeJK/wqshnDP+4aPyJ38koOCIVJ
	l3gx/o7C2jdeNgAN5TAnZEFDE4QQvLbG5sRcwrNnzx6JIkFFiQvcJAKPy530Ziv2VwQ==
X-Gm-Gg: AZFdTZdpn++GGszcHYJg3EEoKeUGtBNDLplEJkjjQ9PVXZS+ZM1HngTfk28KjLw/KaE
	UiXdsPSxIDGn/5FVniXco/ZOJ82n5Rk+uBMkmwGINbrHfNQ43gcAXyPdbUjySXSSNhkdLqPUGBC
	2mqNZJzLFlnB+aN61ike2trcdl4Uggs0lxbklmcGBWp8CRJRRJrVkr3EQEEoTLkLQKLkCEIKbnp
	aFm77PPE1t6ezUTkAojB7JyzySS1gofmhmkWlqV1G5BF6jqhEQfGojZkUmdMNP+i+dWvllsROAk
	D6v4K0oIboFXDo+95pwI9vSRHEJE3it7qsMvJV6i79y79WUvHQQKxMnJsBr088qmlWIzgC/ECWM
	q2BdwEJpRrUJ48CbHfOorrvJ/6cW3P9lk3TDCxmHdeMA7CbhThUfWknIjY8HFqMR8
X-Received: by 2002:a05:620a:454f:b0:949:b9db:f736 with SMTP id af79cd13be357-949ba9c69e0mr6200935685a.25.1796073794983;
        Mon, 30 Nov 2026 13:23:14 -0800 (PST)
X-Received: by 2002:a05:620a:454f:b0:949:b9db:f736 with SMTP id af79cd13be357-949ba9c69e0mr6200931785a.25.1796073794537;
        Mon, 30 Nov 2026 13:23:14 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:13 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Mon, 30 Nov 2026 21:22:37 +0000
Message-ID: <20261130212258.7376-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de944 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 3Yt_JutBOxNq8lEXSzLUW_oPyiI7lXNt
X-Proofpoint-GUID: 3Yt_JutBOxNq8lEXSzLUW_oPyiI7lXNt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX7n5aUtHH4XD+
 1m9aln1VBwxEDd8S+YFwIE9QU8EgN4wCHey3HeQF81qFDrW4Jts9hoE8fux2GXopeCL5R6kxBR7
 XTXMh+b/zUg0N0X3RPxAYRCDvOr6X+k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2QqY2Di+fgGS
 scWBhQT0OJ4WYPYl20k1VeLuFncXETvvC5UpSJ/Ww/kK2YHoTivXLuRwH38Bg0Sbh4FG/BTLX1q
 b4YtufL0aDxUaZmjFolXF1K6Z0tCqL5eLjzdqbS1exKLjTzIZx7j6uBCYtY2OYZE82irNd4rNt+
 ydiGTJ/TmAcw3N/gY5N4JdomTGwKDFeE2oVd/bMGK9I66NyjiVVbvJAZxMNq3F8paRbaIEnskvx
 Uknw6MMJ+OMevGXSh0OmkUZDm04eRefMfStUMK3vTK57lnG7nMSahwqvSXmT3LdAhnQuo7fJcP4
 MhFX4RSaMeI4xR/ENMWLuTH2IHqe3wNNJkvkcMPXNGz3j9K4T8k6pDktdXGTUtSEQHTEFqNSkcC
 hf6bgoCSJFT9F+4F7Gp4nTBtUbQj7d/AKZorwTQu8tinRiDLl7gdehG11lGVltfgw8ejXglf673
 PnsY0Y0eTBc9rZkdNog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

