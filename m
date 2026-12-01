Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129321;
	b=hyaIIBPSAzA+5D25vL8RtLpGIWZAG9FwGfCi/hTm0mE10lDdK4NvICkxR81pFujJ67WR
	 Q+vw5PuoCW6h1eAOdvOfZjdEBVKVM7PymgECeAOYa/81tP9QiLndImNwHSGiokDQjJg44
	 lMWdXyoOz6dcGei7zF0mUlz+WdZeLpe294TSzRogT6aX1WfMTIqVkjtidWjI8db9CDoZV
	 gLppLBk5Gp/iERS6w1mNye8lTaabLDerCrypUSc4HBxL8U85PPiGhGS6OxIyI0/aqchFR
	 Z4S22Y4IuJhct9BPTkH3KUqofhAFIXf3m/pYCv3fx/6VFOdaKb3DWxit5NckQkZlsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
	b=ykApsA1dYnvEROTAoOn6DK7vITssFzohKdz/AB5brKcEAcEx9y4OhmPLRjvL0C2qUvWT
	 TKEdOFiPfERpChIMf1caLdbzTom8mgNd73kYNgD1O5W16c1MUotj1PCedoM2OejeE53zD
	 F+Tzr15B1K85jWNpJFG2zS8MvYXjxzmhBhrI4FZTMc65NEn0SvkS3ejTi7Ecg2jaQWw7l
	 9QC0rIO3k0w4ulKP9Do1sEdtiIEwNCr43kZ8zlZTa80jTnCwS5oIft046BI3CzmggS1jo
	 DhNz3ErVuY8EISK40rQ9RirahQQZvCJyqe8cTW8xOyIleb+bjI6vvadg0f5ssoYBjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD2bGYn7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAC7606AFDF
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAC7606AFDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNWVWVyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aD2bGYn7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAie1722806
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 12:48:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JE6OeoeYruh
	y5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=; b=VNWVWVyvpFZWBNw0ljGL1Sb3g03
	0V5oF7mdiZWmfyJXRN7PAgRam3T4heEbhHdWNCCwXdDrhb/nE71JX7ONy1xrGEx1
	321btTnZoyZz07kFglJiYtaQ3KliTJ/v5RbEZ4PSUhsqUyHbm846h02vzAezyJs/
	/1ImoHDQiCGM9e4PU84Hlyv8HfnWXWU0pAufl9Xvrn/FjW3wPz/M8QcppenjO5+v
	CDKOu4dnX7qSpQJIwpJVYjVOqWTvNiRyGVnq5Uj05Q8gGK9C13O3vOmps/8MGYBJ
	iAvbnMQfSDFjx0UrXxM0hL+4cJ/oPiq5DAW7zRJIE5wr6J0Si9KyZDoc/XA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfsa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 12:48:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f6f4fe531so1779748685a.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129319; x=1796734119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=aD2bGYn7AJL0E/LdcjKBaajg5OvBOvn0sEVVA4yXqyYTwUr3hYST0890WDcq0nQ5bO
         ZBoIeXMN4MrYH9CboWy/jGP5LMT32HBChSgu2oDg78kLQirOg98492DkpL3J1icvBf8c
         rITc2TXsK3mtELcthihCTJHi26H6JA/LqQkqTjz14W0GcBCfliFZYi9QlNTWjtRtF5ce
         MDs6kwO/RIp2DdniZneRrPVL9tV4cTtP18x0S2WFqZv8VEkwpc8qHQp7xypYnbdQUnw9
         SqWkWStPZd/l7laa1MacBAU5DrHxM2nUF9H9vrCgmHNyUtzKvm1S0KNsJRggm1cOMQdt
         uVhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129319; x=1796734119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE6OeoeYruhy5HlihlT7qeBVa0nBRbfX3nv/YicHrHk=;
        b=Ky14VU2cW9XOV0rQm9wEI9DMkJmLX44JUYIKMZ1aBmHFIFI0g2H5e8UOhBFVexpJGl
         UqJP8GIpFJ3yhChc1gMjlFTG+tQ83HwXfB/GaAiF09eBpu+NKF9IqLuV6NQoaWwebdtR
         gsjpUj3w6Xh2vw9t2sfbZGkDiRRlzmfXB012DIqOO8X6/5g37LM1e5veH5rLiA10hb7d
         iPXcz6KuRM+y3HSWGpBlYYCBuTILaFTzdh+FI4ya5aL8mZ33tcK0s6stxoevKKpoRTi4
         7Mq/kDQbD5x+KQssdd/+A6MYgj8LdrX/ORX50Z32CgqGQ5u33ZOrqhxfMVJ7cMWbvDSc
         UXtg==
X-Forwarded-Encrypted: i=1; AL+hErFVi9s+zEBduW/9MR+rxOng8Wx9y0qSMYCbPGE3jTYIPgUjPrwa1WXA32VkTw8WCs1B9Bd97EU8xXzd+w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/58XLPlalFRVsK4myDez+0nJdafjWIed+b9M3WGlyYxTGJB93z
	+AjebOIOeDoI1aJf73fJGHP/wF5wvyq1UeOsSY/CiSk7ABvA4MYMYtvCMWkYLuYhW4bPxb7WZcU
	26EqWnS79UVYmuFNn7AsRvxAH9oLxzT3cox9y9gdpZshSmF2HZn+qoDcYHHdDJqfN+Q==
X-Gm-Gg: AZFdTZdXojGZ17rfFrATO2s0UBxWtRT7WXoYj0aPH+ne39GGIsaEPZK0bzHz9hDtw9w
	pRgV1DKKFRnSQdWKVeQNjYCDMuqOzrvTJ6CxWo9cwp28h1QTxO03T2dHMksR0EC1IBUVNkLPJqL
	Q/UKtj5EgsvYXTpfXqc3dfpCT5OkvYVITeH4OJk5Zrk+KqMCrvGZpNEWWfUyYxSX5oAvRfHDFDw
	ahH7MIdh/zNLT63d1mxcmPzFk0JqEuMJL4RRhque4ZOELDRvlIb0Te4YRSiWP/N2DAlyKLvHKFa
	EXYUEujbiutJPuiCviwaFFOJOri+Bhl0QufbnwiFryobF9Q6tc3FtD1TB7U1P/Z2uCn+kxgO008
	68jwjTcF0WzPnPWnkek9+JjBAWJfo+5/T7QqXCoLTa82pyFYp4imktcto9FSv/xYc
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id af79cd13be357-949ba9f7e60mr6448142285a.60.1796129319298;
        Tue, 01 Dec 2026 04:48:39 -0800 (PST)
X-Received: by 2002:a05:620a:4627:b0:949:7759:7faa with SMTP id af79cd13be357-949ba9f7e60mr6448135785a.60.1796129318794;
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:38 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v4 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Tue,  1 Dec 2026 12:47:51 +0000
Message-ID: <20261201124753.196748-23-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: wqI4grwUUGuSrRMRWCMq51n1YxuHhQV0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5m1aiE4/wTIA
 2lGqWFbzVS3GNKY+8PnbCDGbNaZgGRWiOVlGNes/SLbxkNxLMF6C3JybTFd34h/U8K7N6x11z2g
 eynw5sQTsV6xIKQCiazX3OZcqOi0sScUqXS86Ma2NCX2DTqGo24HoH4HnBRqfjvU7VagxK0Sd5p
 IbDRKD6HPyrPOv0RHp/4OF7o5ZWFp1qR92qd80AcO80CKITIXkrbyYVPXJBsmvXZQdCwvK/p91E
 TadSJ3GeFRJ1OMpnFMet3oFpgGgFxeq96pgzqICvYcuNaJ7UMfqgwLELYqUoC9BGbBLPfqhsHiA
 VOStuLat2mXft3BwaMFkS01+4Pb1D3lWpQ/gMd7O42aFeZef/ptUi5wQB1tHsHFdaNhavrSh5o3
 +zV9A12wotaNcXj6Z7ZYt/t3c/dNs+TZ9YpzH+VCZdfJPvle/D9sqBPJ9oMp/EuI5zETVjfvpal
 cd5K2WgYIofhd6ZfFeA==
X-Proofpoint-ORIG-GUID: wqI4grwUUGuSrRMRWCMq51n1YxuHhQV0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5NSbQdLg+4eF
 Maw5G2OJR2zBpAnevz5P2wSxtvjR9ukslzQDceMTluKU4hAz4dOnLLWiQNtYZ6msVJxPnRTLi2A
 8CuTh4PgFvuIl+x5QBuFQj8bGM6X/aI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec228 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..93bee2a97e54 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -257,10 +257,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -923,7 +929,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -935,7 +941,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -951,7 +957,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
@@ -963,7 +969,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b_e0_1p8>;
 		vdd-io-supply = <&vreg_l18b_e0_1p2>;
-- 
2.53.0

