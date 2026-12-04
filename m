Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383892;
	b=kyH/sewSMsLoa1+mdvbcCts9Wd+U0Aftj9ZEI75n7ItxiKHnoBBol7A3TqHAAIkU/3JM
	 ad/+gEp+fWFN+ByngW+k9KONrcfWpTSBqr4fBRCJiRraZ1Tf+o6jebKGZPFQxpUero3kj
	 cATrm+kwZ2IzMAT6xI0nnjc5sGrRQHPlSHH687BPi0UjV9T8yENpsHnMwJi39l2os7GxX
	 V5zqZVjpdFIenFwbZjfVUPpim6pWRgpvir25No8GXZhB0tRHcUZwYNd6dYpAdxTf5jk/6
	 1F03/Y9UwoTffw6tehXlpvdlZiaxmWQsxab9puVZiruMf/S9kmtGNE3IH+dPbnapSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=CmBPDa+vfBSJmzkudf/NIB5JCbgNAa37K86PhFWHLdex4IeH32zknQmdRme6X+RCQgvU
	 Jggt+/xptPOPAUszwMAxuML/O3GCkqcxgSpofxeyjCvF+/qeEQZfICCVbKcbMVBqD/HxD
	 gwhBr0Gp1eoe04OpegSD8i8JM/0yNAZFTqWuXLmqcRKs+YsGR/7RMRIdVSQdmg9j+0DAx
	 aeEW3mMTeB2f1utv2yYNGN2Q52tLS99/iUl7SnqUZtsu9W6zQ9cvIZPG2dOi0Wu8pMYEt
	 mE6vQncitBccQIS4TiTIeDPGufGrrle8HEvLDV2hgz8y6PAU535k8acIy+bjGqhPVlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OJXD/nsR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5873606A681
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5873606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJXD/nsR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BILqd839935
	for <linux-sound@vger.kernel.org>; Fri, 4 Dec 2026 11:31:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=B7keVwQeBQ6DmPKpDIOc2r8HzMN
	qrjdwK0y0F5zBUHnH4qrHg6gA0yID1PXIxu8ne3GG1p5mS2OWra2dlkciX+kq51Q
	MPInGCU4/Q3n77E0fOlUdQVs1q4eAH0Z25LIGJkoUQ0e+LAunxi9WhFxSPwYK+O0
	B+xgXczE4Vm14fRsz4QaAL/+4JHqkLX7nXBJ0gPTR59K39W2KSlMWUhapak5Sd/X
	O47fQ/A0XSYVZvNjq5PlsjFq04gCrTySB56lyquAztjt621WaqMrbffLKLADCl6X
	dzBbTpWiMfdta95IzzQ01Z8ePy02toE0dYlIEgQml2jUmP9AnULkx5q2jBw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps49g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so90072885a.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383890; x=1796988690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=OJXD/nsRcGdb/vmCprThfey6zzlZ3KXaeX1FAFYDjOWtph3jG1t7tyl5qV9tJFFrq4
         H1SlkYlhSoZEAv+uHI5HV4+nuoilteYDpNr5pUOYzwU95BCTT0iHvsaYG0g8tEKu2o+h
         VdqZTZFgU5IZEgYgS4wnDkxY0KT0/bCbmZXnWPpWNXTf/UcnCB+wkQ7yuoYBmwshIfvM
         w36UhdH/Dgi/DZt+Ba1M2iMc3qdVpWAHzCkHWLXsJctuxI5cdX2igJsW1aatiAf2pQXh
         PqhImfJvPYUxF7FNcVrgmKTwI8tBQLEDQtlGNEoGznvqSKE+8p4pR8VgLtXqzu7Ed0XY
         OopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383890; x=1796988690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=YBCGnLq7i+V3VU8hJyxfw9I7VGHx89KWdEYwm+Ktkf8bJsKeevgqaeuXPNW1tagJ2c
         sb4UbyDIhBXSetBcR5eswlzh5hnpV91NKZmKnRQgfR6LHbu05jO/zwQnOaXupCAywV+T
         4/oh4cqLxR+lHtLpqdc3W9LPCMJjKxaBtKYset0c2Vx4XrDrCvtMbofG8YlXtSiAbaH2
         8CTM6vSWvPU+2aN7bKB+fFyzXRwF/MlO6uf0JRDyaDHU5FwLm7bvzp0eC9Kn3tGEZ1Nm
         PzfRPFKGNJkSA42kyKB9EOW4yq8xeP0EPqvnyut/9TX3BkkrgJL1Za4QXyr9TQw5+PXP
         lY/Q==
X-Forwarded-Encrypted: i=1; AL+hErEeXBpWWXImfcUf4f2gfDrywAzTLehBwnheyW51N93RBinmvVOZm0PgURiBl2oZtJMUgL6vV7h4zJkhHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+LCMwWfLPwgQUVxdfHdB4euwGndLp0Tbk1N7yPoOHY9SgPcFkN
	PwDHoRimXTRxVEkJFIN9OLjRl0r/vTjfzMPnYR4AutEEgMX6TkdagKCz6FmPE7bso5e689JlyIv
	5mKNDrOnwpaEdu0xMWRaRGG0d3vnTj9krlEQfwc/4BLOhbseDJkUqYgY3shoiEtCo7A==
X-Gm-Gg: AZFdTZcYMX3PkOSNj++zESRaTmfF3LDtqagPkxFU1L201JQp7ENM7w0K3BaeXA2Vawl
	loQXzlxFrUknsOTir5ZAnTKSJxG5T3L0YLY5nM+rXl5j+3sP8XCR1Qbr36frRTuHIyCEvryJ0Ug
	63324aCkxSvTVqkPnsSAFLEt+AyhoUtnBR3TnWmskmCWw8lz8kwqYTLIuG+wIOF0VNZvK5nbnqU
	phA+9X3AGg8H0aKP1nVp6ibtSAbNShZny+pvMpJJQZvV88DvyKqdGjcw5vfdsVYqDsmeiOphUV3
	MTS9V+fKWF9772u6HioowcZnxBjBl0ASMTa+6zOfDRisFVftQp1HWtmTXdvv8k16fGmyNKZGVR1
	m2eFgBM5EHBolwfL/Xe6gcsJkTeIU9WaT+Us1itJPnOFu90xA9QIaY8L19uIJ3r4r
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236280985a.7.1796383890098;
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236275885a.7.1796383889588;
        Fri, 04 Dec 2026 03:31:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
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
Subject: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Fri,  4 Dec 2026 11:30:41 +0000
Message-ID: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9+fwLg6S7A/T
 KfbYckqAxYYKxem0ioUkbMkgIO6EH5dnwOuDguKvE4U52G+ayoEiu9QSZRZFToe7FkQu25n5cW7
 uw1QBK1CpErvhcZtBlXVwLfmUG/fMEIgFiPLT2+XRq6I6FTq16qo9v6RK4Rr086ejn/yrCy3yw6
 OSAp5gOy6aUlvYTD/mQ4Z+n/CCAfLgPQGRi45XEFCmy3DBL/xH9SZPvHR6xegeOyy17LlHPKyR3
 sLk/V4shkoTkAUXayNoQXuSey5S1dtHGCGCrh3NanniL+OMrG+7L/76YT2DdWv4/4Uq1XriKFYT
 np13zogHiwPdIH17f9A1NQka/mN3lBQi5cisNTf1DABOEyraC0ZRd1xXmxmLjqSWpZIpR2P9czJ
 uCe6NM//BOBPdFH96bmSfbBtORSPbb4cnGMBeBupdpwVz6KJW8+xydSggL5PWKRrWx2Gb9t2/Ef
 xeb/tQdawfwGd1XG7Qg==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a492 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+dRyfmwv1Ema
 Eb4pT95TfFbGkEgDNK8i8ng0/Ue3sb1xvE7YEYXIICNPaR6n3c3vT6IpeLuIUO+l/CVsPkBQddy
 JsTOhltbSXC53LNw27V5KY5TmqCrCPA=
X-Proofpoint-ORIG-GUID: C0PXhqMIUaW34xT14qCwiTwfy4QE98fL
X-Proofpoint-GUID: C0PXhqMIUaW34xT14qCwiTwfy4QE98fL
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

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

