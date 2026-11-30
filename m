Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073835;
	b=eLfLvenLV6Py7NB6A2luFcF++C7/rypEpTNGIBo49NkgVTP9jcg0/j0HUEkaO6Roz76S
	 ufwO552Ym8xkFCS+3OUv6NL8GrBL82HpWd38pPUQY/lR97WLOamlXv3TQ6oEWYnHp7YMt
	 09dfamxeVLMHF38v0C/Z3JQf0MSGiqRBvDbf+vwn4Smj/pU67j98mIt+YQtnmQ6tB+8mD
	 mQoaSsO94kx62JasPlM0RvBAQ8Mr0L/+6I01FqYtJi4H8YfsBvdQsU6DIYOc84H0b5ODC
	 Eyr3VqwiCuuGhWEUpZwm+oLsJPpk/qrqr1mo6x98cpnIAfHHl9gJ0PyzbExPJDmIZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
	b=B7r2XN7zmzjTabYQrEgPJy3A+7LByMnuV7z7D2xstimemGlbi+Ic5UJgezLxD5hpOBrA
	 FNXmbOt/ntGV+7+SXBbRVDNPtYvflH5BfkgD845yTRlLiKKTzGNHY12eZfphGjFJl06cs
	 ajANRir+HPj1Ul6gCshc4uE76F/+lN/mM8l0MClvIIaXt6ekQYxmB+rlWrHckGphl14A4
	 QGuybuSwrRP4yUdJyshtMvTCSQewDu589mJNufUmJUrbQT6oViewsKK+TVdaGmqC9N+Kk
	 zL2G6fMnHbzATY3rNBDp6OdkMeo6NJgcdtBhgxcmb9+NEfhCj8b4CIC7Vq0DUl18Cyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MMsdKONr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8fLTCs8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B449606A686
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B449606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MMsdKONr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8fLTCs8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQI4b1826595
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rKCI5Ok+ZKJ
	pAOxqGauVLesIbv0sFpRIB7mWggRGEMI=; b=MMsdKONrhvIeNjZWnfEry0tvCf1
	ctmP2VBF8MUNFvE5y0nzbAXa5YpC7iShDJTxMTHT8E4jO192DJKiNPq4ZtHchtqm
	sSBmP7WzdzAqr52q7h6rKjZtsyZDYnCoxCGL9mpzIep44ZWsP219NDzcVLrpFf4s
	LV7l6n/wuQUPdrB8PxA4RPuG/XXnFjJ9OMQ7LxoUh/lArBEebPgSUEQn6HyrcaL/
	i8mJPBylI+3ZCcbzSwnqJhfS7yCkf2yCtPuXK23tjU/eYyN9ZdkNicI9v9s1GvM9
	sxrsYeAybboWlcyrGrcuPNPWXRp0aAIXw7RLM84LdQzUOjaIheFSdDzlPbg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3h8g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-948d83322f6so1081770185a.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073833; x=1796678633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
        b=C8fLTCs8Iwd/Q1JvQno/uich/RiGtaO5rxMZuLXPQ4eOHt81oaXCst99HFdxWH2ik9
         4BuHNSzMjwS/gqxdqVxA2m0JGu1NLh+b8z5pnNy6tT6wdZ4diUs0NA6b4NmhWQKUHUGj
         w2wsO9/votN/NtExF+zQXllM6hjKO7X5LsqsdPELaLXqRVgaruenvR/7Hh20NxI+TJxJ
         iJP0YX87BMtU645Z4yNrgf1VUJkARAXQxRAnF10i8C+eYK8BtrpUa0ykxAvKgxxwz5MS
         YqJ4NEsrNviWZ93pjgvdcWWw9JWqYd1IxcFfWzFklB5JyjcG6lIlKY73P3n0QwW7wEUD
         XTpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073833; x=1796678633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKCI5Ok+ZKJpAOxqGauVLesIbv0sFpRIB7mWggRGEMI=;
        b=vA8RGauAEEl65Sbfhj01+/gZmaWkZ4pAZdxxRDAA3gduahP9iR5aiPoRwsq3dehc80
         rAvRKvNMjz6Y1g0PzyER/aH/uEKio6rw1q73W7dSLX2xQ3Nm8DzdotYWWtbsj8XGNNvd
         wJ+it2RW/ck3b/HvoKwri4I5Wiwmjng0dcBG8sWIkMTIoWAnvy89wn9tkpuNrdOSx8Pk
         d3z8XIbzwiZGpfSlEiqTYxugdz2AMxG3WuNu58R3cejDqCSVob9ZPQgsg85oN14j6O3i
         FE/yI1UOPO737pMT9r9RIKvaoN2N6ZXlOfNZ1Q0u/KsgiW4upCmzq8mU2QJukkRyO/ZG
         Jerw==
X-Forwarded-Encrypted: i=1; AL+hErE3FpzKAgnSZoLCU22dUyDvQ9bNLrLMKhHnHz1vuu8hzGekL4Vm/Vy6Z/RuLBjwh7k9VgqXqBcMm3otaA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/M6q092k/mE/tbnHRvycNLVKNwQIOQlRPqutcccD3u2y7Cx3ij
	/A0orQRhMxSI3j8NonvAtOuWTXV1mxpWM9qQt209e2cIMBkTqj5i+yAKjlsa0YSatRWxaeruSwZ
	kPux9P29mZMnhv31pvyjzjXQVX1EZxv6p+yqTDFx05ON3U/f78hzSVDwP9SuMfVTFXQ==
X-Gm-Gg: AZFdTZfXcszbdQ2FxEe5htKvtObvypbiTTEUps/rQ004+n+xmFhNlwrTHKiJonT/lgB
	Elntwr41Yex3Rojjif1NrRmO67rQ0zOpsZlZoJtyukLYf92/ysCs/smMb2BjJfTD6mCc9prf1Ff
	KcDSPNsGDsRwZ1hZKUKDOdI27ZsCE3DazpNECf5c16CRewFoUF87XhFFpDIN/qMF8P9dxbd7ewE
	2/ueYRZ9DUJk6jYI3yg5zwjgQbhGKwbW2NarMhbZDtHrwM03oYQ5H6JZUMm4wnN4096YCxjmQGJ
	Nm2/BSccOJPHN5VzzLUiuP2nV8XeVAxFCWPtrNd1SAjMoFKfw6D0W/ZAEyvk2v73m2ZnfBgKmP4
	6QQg4BYLUgD6FOaQ5CH6iwr6NmbU9A8PZWG6ihnQ+6y2li0CpZhvZzs6juNMkfGVF
X-Received: by 2002:a05:620a:27c1:b0:93f:1ed3:a9cc with SMTP id af79cd13be357-949ba9b3a47mr5871639585a.17.1796073832759;
        Mon, 30 Nov 2026 13:23:52 -0800 (PST)
X-Received: by 2002:a05:620a:27c1:b0:93f:1ed3:a9cc with SMTP id af79cd13be357-949ba9b3a47mr5871633985a.17.1796073832306;
        Mon, 30 Nov 2026 13:23:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:51 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:58 +0000
Message-ID: <20261130212258.7376-25-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: G-_qPXo9hILvJuR4fONIvheXz5549MXS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9fwALZlIKH95
 3EjwuocxVbJ2Aiz0LKYz225ecQWo3aK+XxDQ07gIY0l2MKVZRU5EQUGXN5omxopAmQ3PJfgxQyy
 Y/vgxxr2nz3gwaR84V1jcrjj566ZrOzWHVlV3GSCZOLrWuLzwPKrxi2pXFMrmL9svsDK8dNghrA
 kLxhgBK5REfgnurynBjItGSU1H2rpAuMrcYWXZ0MJ7E/++qHsprNZVwPKSekI1cwfxbT1FDpACi
 vT+z+a+Bu3h4eFBDE1FygJNpb2ZUuSbYfxiul/2NsnRm+lteoVV8U70pOKahj8DthZgWwzzGLw0
 NXAPZH1zwLQWNg/yHwch1OnpPvpJPk57x4otLe6KhaMfxMaDjo400lF9lKdta1SMaK8Skp2tT3W
 /K+dSDDpW3F4LDMYdJ1yQB/AkTACYbOxDWKmd+Q/WPJmpAlNOooB1yoCWbrRS19FM2DPSwgZiJd
 CX9Az/cfQKphFVXEM9A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6U+PeIjIgebB
 auMLlKOBUoOP9gVzN7aGRskPqwrNrnKe0r/OOU4uDdsv8OD0ZJs4y5tVO1RD4sB6bt9elZ7C0Ba
 rCtUJFgtibHgmrxvULJFxrocsXJXeyc=
X-Proofpoint-GUID: G-_qPXo9hILvJuR4fONIvheXz5549MXS
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0de969 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=07M9w8tHMIt6-5hUJIIA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAI to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The VI sense master ports (10 and 11) are picked up from the VISENSE
slot of the per-speaker qcom,port-mapping, which differs from the
mahua-t14s Gen 7 layout (12/13).

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 1536ad8d4793..2c7166e15097 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -477,8 +477,20 @@ cpu {
 				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
 			};
 
+			/*
+			 * WSA SPKR playback-side codec DAIs plus the WSA
+			 * speaker-protection VI capture-side DAIs. One MM1
+			 * playback open brings up both chains via the
+			 * machine driver's multi_direction_codecs flag;
+			 * the SP<->SP_VI control link in the tplg handles
+			 * the DSP-side pairing.
+			 */
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1452,7 +1464,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1464,7 +1476,7 @@ right_spkr: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrRight";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
-- 
2.53.0

