Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073831;
	b=RR8pIHF/H8mPRWOqZQ/wOJ0yR/MBWomsSA9eKx9PUXgTL5QK9SC0Q5TE4GiKNjC2j2Um
	 bd6bc5wb944krQHa4bFLbO8bU3ezhoag73vSC5hwWSsC1M+DbdIJbdvCMclfQp7AkRu/B
	 DxHNZzHP3oyvxILyNVjWfmoEt9HhlJIxgXpOOAKCOrhQ7P1YwhhhjonTofaeYqVTk/OVo
	 2BblNChQvFmF+T8TRrEX+qpN8TgdMhLaYlxIxjpfJo3b6gghYmBDhB5S/npJ3SBQPNyZE
	 bYhwWiZb871gkf7OsMtA4UMsIx1rFT1tw4HnZzuWykDC5sWiIYuomuJO3TeypO+sgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
	b=XhfYdcCmfuHPgLmmFUYxgtSAnlZ0+sQeFjDpVpreT7h2StNVRCfbs8pY8cPZ6KQ/HDKF
	 pqyx+pg1jYCpRe84mDWyptlET421ojl9978LpMzh9BD/KbdhyiRAaEXBYU2lf1V6TfQx7
	 enR1lapOlt1eqzIgDk1m2CHmWFJr87srw3JVDqrn7pAWq4DmroGmuXR2DRnmTn1fcACq1
	 y6589r5cE+KBYkWHLxcSi24Zqk2CCweDEV/Aqk2HKwfuNy5bxj0nEdEKdmC0qNdZol6wr
	 iQdGzk5r2FIf+VDtz6dpwfdLGIw7K8J1rvDUuj2g9E/GETD/WFApjpZ+2bkQP1nwYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IL9KtU/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erE+OyKp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4452560A2622
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4452560A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL9KtU/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erE+OyKp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwb6c3812151
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BPVuQqCEwTK
	kNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=; b=IL9KtU/eAJsDlYLND2xaTFKswxE
	rZx0iZZkMeL6icJ8ppWIvaE8Bpqyzl33eX7OnXKp6JQ2ITOBfRkmilX4Vo7TN5PG
	+IxL6zj2gddWaOrK+ZKHGv5wbwRQcHs8dYwpvM5W3Cl0/lr3NfLN4xK74HrQhqag
	A9SX9olehQvY36qpjP292Lm9uh3vitP3NyxWPFJfUJzIwn2PRQqugI+krXcuguti
	subTToBVb/PtPmg7Cq9cBgmomVQhhjTp7kjrs1bTyHEzoZtudryaADQSsQ5rXVCy
	ydSEvS0GrGLELl0fvjR9WUoCyi5QuSG1Ocr6o/IBdBGMVUweuKHl6zOhwUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2nt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so1064900185a.0
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073830; x=1796678630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=erE+OyKpPpS8Gpmf8HW3d32GK02aGL+ho4AXTOjMWja7QtUj0a+GvwvsWXT+K3F7Zz
         +2APoMRg+l3mG5akByA4jbSaDTJg54TAhjkHaJluusqNUU25glkp1zHvgk3PEWTLCzFu
         dBNL/aJDWefD64iFoqZ2EkOWL1/Eb4VGiAuEvEMtJsQTqRh/3yGfJh8GTewzH0i4eTJf
         NVhVvnISwKWa6XgV45/RhqieL4+1vdoBmn7TJfy8w1jC+wjjGfdZ+BeeWUbPytA+Hc5l
         tf6nxXWwp6tMeRswiAh1ncUtuKF9nK4Xsq/93GnhtCR9A11nB7Sew1wQE/qzTWdT5kBt
         AXpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073830; x=1796678630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=zvQJnfuNcdjFWbpbfIqOvEWcLHHGGXnRhrV0NdXRzGH5p2C60I9UMMOqRJ0GNN+Lhk
         flHc4M9Coy0EmBadlGRykv/eq9AIv0tq6qcTRvWIJVoiS+cH16bw6mYD8FLe2fa5ht0K
         87ulVKEQ3/yVxdftBma7+qWejtZhOzb3DbFFpIV7Whewb/2pUBi+85q8zvFjrXiWPsT2
         g1eB3Irk7DltDivGc7V02Z5CMjLhs2S+VazmbDp/Po7dkU+7NJUE055Mz87I/h7S0Sfk
         PfQBSmheo0ZKHhAAdMD6tlaZsbMBF//13fQUXuWiTUI1XDRcyCrjNNay5V+K7mvH9v8g
         ytYg==
X-Forwarded-Encrypted: i=1; AL+hErHvjYEnVGppO+W3Xq1l0b3+w6q9v2+totzaNSSGzk324gJChYMcXmi2rO+V2DKKSx5bg3+kFHO8SOwuYw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dndKxU3mCKl4viFcjKZ/UxwUgfXrj/PC+EUt5jmQxK1vHRu5o
	waC67sjDivCAlm9QtV95OQ8Zl0jD4JvBccu7Qmn/ovWp49EDey/0msUCPOUIbcMxItIiQCrAHIx
	fksAIzqTA6paIe07mTfC65AdmNYGmZOLt9kfagNMW2jsXzYUmxKQK7G3rP2hCxp01Dw==
X-Gm-Gg: AZFdTZcuIMsYfZAzXhbaE1ESCZDHShdoBorQKtXW1LWtUdbp0zPkHJh34Qm4h4r6j/B
	elbTJMynvUZPPfsS36juo0hN/oQ7yGh1oSlGhgvxv7fvqM1z7MZdRgQXURKM9iMCYDpt3GcjSft
	4gR/tcptFscJOvUvShuOUaNDbDCvn8BlJ7ct+OXRR6NMBLUi5sGv697oQAGJi9v5O9UVSphnRUt
	57thm8CRoC8UAEQomlF5jvETMViWgq5Zf/h0Jbi6pnIz08cYYGw9J/dhk6FmRMkQEw+37aTooc2
	4QYy3XjHq5jRIhndrh07z/eEA8CJYlBHClJz6dwQoxPSIR/ktyVSyS+5LHL5RYGT3vOG6VQTxIS
	eoHm10lhRmZ6tc72HAGB+ZqaA/43BJ33/wVet/ZzjxaHDvZaeZkqnOs5tuPKqPVed
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972244385a.24.1796073829612;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972238985a.24.1796073829137;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:56 +0000
Message-ID: <20261130212258.7376-23-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de966 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6hSXj1p/A/W2
 eQE21Gn9X0vDC7GrIxUABWd+D36VnQ2289mSgwv/7uSW8DCuLXMkp1fDWBHtXfOfEGghSNsVfbF
 /ZbpReVPHUom6ygWzFM63yyjkZUF2Uk=
X-Proofpoint-GUID: gbwtBRclzWd6Rn_dPZAjyqs4buk8m8k0
X-Proofpoint-ORIG-GUID: gbwtBRclzWd6Rn_dPZAjyqs4buk8m8k0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6ZaPX4wph1WP
 +WeR+gSPb5F5Jfqj8BMlL7YoJF0kOa7bo7st/dCe2T0IYuipoq16fuJAmhy33/DGVyXQxC/87We
 ue9vSC2KOrrPKm+3BeYyJsu6MetQP0f4/UUN8gHeFasc82azWAXEREdGxiQojTdcX+32cB4JFs7
 8m3BKpv0bzSl1nw2Ion9wIYBOw2//bzSg/i0l6c+dOZQgJt/BiObQCOCgNsXompxi9/GCMgshpm
 tRRMrm3FYZZDHUGiJKSUNi5oHk8kHwZe9M69641wTDMPUShvorFhUQsG06dEODTnnOEtXchvdnr
 +Wl/5gNAsmzTbBUss62i7z8YLKyQgJDikCLpjZwlqMJ8oGi5WIUvMuoyUk+lknx+Tu+QORyrCf9
 rnkL/R0xaLy7svNUUmsgg2OGP3h8ykiD0eoNAyg2mbM10F0zgrFMfI74keL+qxeUSNs1l6GFubR
 ecfYlBzf3nh80jZv8NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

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
index cdc24b273877..8da2d51127c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -255,10 +255,16 @@ cpu {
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
@@ -810,7 +816,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -822,7 +828,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -838,7 +844,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -850,7 +856,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0

