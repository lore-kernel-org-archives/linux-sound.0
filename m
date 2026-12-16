Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408263;
	b=CNWNx5M1m0q07GIRc9o74r4n9r7iYMnm1BXe8oRX50Q29ViZiTYnY5ZbBSHauvIRUQ6Q
	 MVnYRVU6USRbiJ0XmCa8meswtfQAqw/1nN12Jd1GvVerDRgTcZFECynOBLM16Eux1Nzet
	 7brumCXsBJ389Vba80D6Of+ACPJDGEtA1qyG6FrYAw6eCnQkkn/oF8ci0Xywkm5I19N3i
	 z3JHWrQfzRAlDv99oI5PCperRSNQN3ISdBb/NdP+j44L9ygT5sjBoQo38nVmYkgBU42GV
	 ImfrXfu6qx7wfJESNTZ4R9dS7FPc8LEI64JkEmF7HGLxPBYt7wLKqnUhdjS8HhiZP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
	b=OUrJWNNaCarVIKSTrUnR8tIzEdaHPasWbGVvfRf+LHxpcXcYhY8FPrW9++K242x6DWxQ
	 wU+lQfcgJ0IpD9yKpAIiIMZBLyIagqDLpGSdF28hMEqsFIYMWat42qxsIitnoLIW0SA3H
	 ZZICCmBdKGDpcm9fejIRH/T1CVbCecT+MgyQZo0Ny+yCRgBZMUF7XtQQj6dvOHsrUZk3n
	 YiPpvx6ufvySUhBC40zAA8m9Tx1OzL1S7jr7+gPJzGjE/LTitoKH5qfJ2BSBFh+V7yQnw
	 zsEikPfLzqY37vV7vzr5xub1xBI7Wd6BU/gU5zDjKD06WVNWyVGn94LuNdH1W7BUzQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51745606A6B8
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51745606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j2xaxioi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkbtuPBe
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7oP2p2027392
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JuorYAq5Coo
	e7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=; b=j2xaxioiWjMWmGEekMMEPmBNOyy
	ifWGNjUTX4JP3uS1PXshp2mDcYlq2Q665weYy8sGOplz4mSCPVdPp1h92vi0/vVD
	uTvn0XuGx1kr5UQrn5f/YcOYdX2FLliWjuFLBDUWQQ9paaKVKPQTM/wS4Zb73fgI
	4D3kcanD1dlCWJe4085tk9BWNmFy1/UY0sl/zG7IGerYMSC2Fba6tLB2tZTDzoSw
	qQXQGawXTsgFCnsIPH8tqifEpV07kmZ2svFjUujyUCkADgltaStBftGcgJdpGxzT
	12Bv5oMfJP+gPz/Ybv4JtO50dtQZvnnKXMldBPyTHeOCWKSMwSRnsJVKqmA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:04:22 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so352351241.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408262; x=1798013062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=PkbtuPBerCPbLd0Vz5qco+8gUA65gWS26myQTbv+hutcTc/XanNagv0ND5Wc/ugESE
         nb+74Zkb+Jb/W+1cGt30aYvGN7CA4zWfI2kORkc6U6nsaeO9cmR6dpeKQ9Hdxfi25Fwz
         FJHU8E48yYcwaGtPovlI21Ig5b5FN/IKDvdxiCEZvLQf+FtMNhbJ92sjiUgfeMry2Vvm
         65zvkYOs6pLOevYxzzj87dmfnFIPtqyHVxZjCDrsMqhWZ9z4F9pi7MUKtiHUa0qN+tJ5
         Vwq6PX8u3hkNVMjaJNs7+RTTVC7wzJprehBSf/+89t85B5wXKqBwoNAu3jASOC5zCQHi
         8TQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408262; x=1798013062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuorYAq5Cooe7BrDzYyJrmC2EQRE+HnNeQ2wsjZf3UM=;
        b=UNyEnNKBOFoCPx/L7VpQzkaoJo8yf5ezJfq+Bu3HOZgJiXLeEeQO4Z4L171o+XoePx
         VQl3IX+cXN4x6xWKpEKA509NpQ2HYHiKRdMXiKcsayH4/T0QGREpw7nLsWxCKRaOMXwF
         fOkl91GKiLy9Y6lp5cFu6D2LlnYXeEr6AguQ9GkrmFyX2EI3P5jFiEjhPd54zQpN7V3G
         BpESddpIEdi8YszHqo+qHl/ZSY05Ce/oXarND3tyNcve7o3bxZrXs+5zHaIAyjwroE2G
         Yhy5/x30bu7IDiytr9tpg5yZ2kEHiNinJ8ah+lwodvp4GtOJcDi+EJyY+Lk2Et4Hu1So
         bw+w==
X-Forwarded-Encrypted: i=1; AL+hErGnH1fQ5g2QlJ72Y8hRP/kNelM9v/MLwRgDlq4QkvUOJW/s781SAaYwqilhUPfqmJ2d/A1vX9KMB+lgPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtoD15uiZ6ACVxf2FvCyYcXaddcPFejpnCXw9N2z7pzQhMlQq7
	CVRDYReljMt0/DmLeOXzwWWm78xukCIDJA6AaA1WCw18b/RorpHfH1QHq/LZxcZO1dT7QHgMjhc
	SfPRD/IFZWNQawsfIQ78/0r1BuLL2wxyDev1S4w1Pt1hUqEiq6oExzSjKvJ9azlnu1Q==
X-Gm-Gg: AZFdTZcUeCCW6sE9XY0MMYkOKXXUh0Zp2EuAF9UnyL9L6M/W3TJxXOQtLciLK1s3lhj
	ClBL3zgb0dH2ru1KWQNJt3hQDdw3/hpax77DHdw4H8oxn54fK8ilQb/lyA8YXgXIG+XwJcVDjUM
	8H34OtHjMlZElOrcvDkMWt277Ti45X7lYwGnD+b8cyMJclPh1e8bH+cIFBfr5w5a+v3IB/7OOnU
	YWJNqlynWGrpHB4Uk2dEAhhxA8tv8J1Rad3UQLIxPlUzxlkOtEq0q/TGPPpUTvIR4bTFDV9uECh
	/TH+Y/a2AOIAb94XB7TtOSs/ttEmdtO3H7XlQcPw0Omgo9rzoIE4MXQ0AtgCiRSt7r8IfJf408u
	zuy5W9hcud4mOE7TqH1BOV0DgeuV+7+T0NzKZwPTbYe4Oc6MF47S8/mFj8ndZiGd4PgnqSdKjx4
	k=
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521713137.10.1797408261726;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id ada2fe7eead31-7dbd2521ca5mr521708137.10.1797408261286;
        Wed, 16 Dec 2026 00:04:21 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:20 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v6 25/25] arm64: dts: qcom: x1e78100-t14s: add WSA speaker protection VI feedback
Date: Wed, 16 Dec 2026 08:03:23 +0000
Message-ID: <20261216080323.19893-26-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX734MbCmYk1Sf
 x2G15HssVOYrBCSFTQYwcAOmrqEhRnv0/AeaaZnrtjDwxOFK2S7fZdpNt1+0wrhu15Wo8Ifq90Y
 0a14BpQr4A+YbSje70aYZWI9uznDUWI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7PO2IyJPDH1v
 D0OdYhkcldFPwzLMLSV2FGj69ybj6OW7yhKoxMCZ7ru45X87Logvai8vnsyCV8mKaezyCmFdoqj
 j6QlJpUOdkVY4KTYXL3r0XrpqCLR0p04zs55lq+b9Xpl81T4pVyZuHAKngQLii6noWV3lu2g5M/
 BE79ogAeCdQAIURqlwmXu6s2PiGz9uR3S+5CMX17kES+jZ5wKkFzcrE4Zd1O5X/vw+h57mc8v1N
 5V0HQhi21ykzdVByw21QwpkYuzaxnsTGGsjZnj1rnO42ZkumkhtiqBzRFpxOPTlKQqqVwMirZok
 Gn/R98KyT/bSAQrcnVZfGv9gx9RvmH8CxYK2KZ5U/yfERosZq1qqsaa84zq6YK9erFOpHtskPbB
 9leNGP2Nj0L3PhYSuN7rqxhUgB4O9bbpBmCqDcDyXwXCG3UNs0L3LyxcvlIlXKW+2SQusGfcrLo
 rHDhPiGL8uV9QIPR8Dw==
X-Proofpoint-ORIG-GUID: A9Q925p01ju9vTluqXE6hEVV5oBjWr1F
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b224606 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=1BEd9In6Z6Z53C4sQqAA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: A9Q925p01ju9vTluqXE6hEVV5oBjWr1F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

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
 .../boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
index 93c7e3a02041..2242bbe59d94 100644
--- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
@@ -478,7 +478,11 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_spkr>, <&right_spkr>, <&swr0 0>, <&lpass_wsamacro 0>;
+				sound-dai = <&left_spkr 0>, <&right_spkr 0>,
+					    <&swr0 0>, <&lpass_wsamacro 0>,
+					    <&left_spkr 1>, <&right_spkr 1>,
+					    <&swr0 10>, <&swr0 11>,
+					    <&lpass_wsamacro 2>;
 			};
 
 			platform {
@@ -1340,7 +1344,7 @@ left_spkr: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "SpkrLeft";
 		vdd-1p8-supply = <&vreg_l15b_1p8>;
 		vdd-io-supply = <&vreg_l12b_1p2>;
@@ -1352,7 +1356,7 @@ right_spkr: speaker@0,1 {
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

