Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942194;
	b=XS5Q849l5F3vTxjHZkDptcNf1eK4VvAXIbujTrPKXrcFJFqfjtoSRHpdBkr//yxiz9tb
	 tVyTwhE6maL/tK/GtIOlCWPx1EmufKgZKhh3Up3T+iRMT8hLtMJ0RZZvI5W7YKFA66h8P
	 WypY/6gy1oiNehb9Z7kMlxY97m7IHmvQzu28tgUajg7LZgzzYUPqHo4G34LHcuar7u1DM
	 ZOxxKQgC7amijHw/vY54IvAuCzwA8CY9HvDxYv/uBym5Oo3g66S/PHtl3X5Dp1Kf9R/4d
	 4KbV+CYlmVQmyyA7IUtJ4F9l2eezEym/Dvyj9RubI2l4NTJYwy1UVJrh+a8Fi139x/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=niBvPFoaaqsZV6x7l3A0pdNz2HiGPmqysPqAoyOtcmk=;
	b=ke6ubcsHTDIaVmD6IqoEjf9/3vxpAdaQ7NBvehfn5v0UBWZP7bI7uAyZdHpbXxMSIGBp
	 JHeKXDfd2w+p2cyKCXqHMMdluGhaUtZA4MKWzp6QPpaxWCy5TXgJpvfbI87/dVk4VaKEr
	 hLpJWKjfmqaGWDbwh6WN3kDgbkQh0lySK7SN3pvMhtlqImIzD2bUSkBDsQZEhjhnrnsCh
	 NKVCsTooHCWF9EWY6jfHDVIeoCWt0p9X/N5HW3in92J7LBdtIzfjeFcYgsGQdNQHvlshW
	 vQUUlyT7dbUHotvCXUMAAnB5VfjhgEgBTRamU/3xLKP6K62ODBpAMC9e8kJ9WwOpEUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cBQ/GaCV";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5D4606A31A;
	Tue, 22 Dec 2026 12:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBQ/GaCV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMB8rTF2236979;
	Tue, 22 Dec 2026 12:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=niBvPFoaaqs
	ZV6x7l3A0pdNz2HiGPmqysPqAoyOtcmk=; b=cBQ/GaCVh9zJca0jpAug8XCroHB
	daanbKduXqdAyJCQ5l7tHBLnRhyEBpuk0E2VysAfJNdZexmxXbgxLZ9BY6N57att
	wa4JwifjdrDIIe1pHTTXMvKCJ4VSz9fx/0y+8ccLAf43ZxWslx70kH0sPWpl2IUD
	WBd0NE493DjT9e7h7hJ5FnbEog3RDlt8Su57brC/Xs76KLn1qHhZ/H6vfcGIIOTV
	tHOIyO2MhR6bSpmJ5OAdfJ+xZ/44Uqf/hO/sIKhYUiVZlapeG787+JZemxptaTd9
	6PmbEZGQ63Q370c/QeRWswlA/BaAdY3fM9TyStQ33Gt+bPXWQ6vmxm2Jnuw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr3086w2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:04 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCN1dT907782;
	Tue, 22 Dec 2026 12:23:01 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-ks5-hyd.qualcomm.com [10.147.255.18])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BMCN1qR907693
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:23:01 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4763723)
	id 796A5680; Tue, 22 Dec 2026 17:53:01 +0530 (+0530)
From: Karthik S <karthik.s@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Karthik S <karthik.s@oss.qualcomm.com>
Subject: [PATCH v2 2/5] arm64: dts: qcom: shikra-iqs: Add LT9611UXD HDMI audio overlay
Date: Tue, 22 Dec 2026 17:52:53 +0530
Message-Id: <20261222122256.2708126-3-karthik.s@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
References: <20261222122256.2708126-1-karthik.s@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: -RXDAA0VLjIaKCG6Rsg6K8YS0WE7dJZY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX6AQwgkTOJ92b
 bDhPJBYttfAjAW9rKyhEBqdwxZkMQGWXmXotBPVXL6Lua2QL+pJTiGNrzuoYvo5ey/AO2GVYUcN
 1kxRavgFtp4Edqi+fYC8Sqd1/Sq2vOw=
X-Proofpoint-GUID: -RXDAA0VLjIaKCG6Rsg6K8YS0WE7dJZY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX4T/8KiVzYgQM
 6NSBlaIlYFIDpyfuTLRCTpgynI4PPVrEUjG1Uj/lRdpjHVqNwBGd9S3AdVkarHIbpfR2ADdwg/D
 K9S6UiGC+J5IZsxisI6Fl2zdTTFv1jObtM3WZFmEBqVTZpRt6fKdJSo+tURobqlBndhPS4bqGVc
 +ODBWIN/nbylhVEwS/4BeHfR4js7W+2U6QpVoyZj6CoJmXu4GUHRdA61yeas7RzKLU4vX5AmCAQ
 ySGKteA+XaPjUEcjrNRL6L7m8e1uYwsirKD8Tb4LQIVQLXOzsge3F687Zn6RTfGhU9HxF3A5EFo
 SmhlT0Nqd1tHEmwlxIkqhcfG3Za5c1wapyPTO8+ozwSLxLDSgI6u2gK7tHn6PDME2Ik1YXpAp5e
 1OcIzYjq5T7IN+ZzRdFBTVFL//n5mvvDYN+LPkU7QPqQYg1V3PXZL+m9XUAVo6pGvFIDVZ53b4r
 DBkxs2H7Hor0+Rs9IIQ==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a6ba8 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=bHTXg8xPyiE7mTmxcQoA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220033

Add a device tree overlay for Shikra IQS EVK boards that use the
LT9611UXD HDMI bridge as an I2S audio codec instead of the MAX98091.

The overlay reconfigures the sound card compatible to
qcom,shikra-iqs-lt9611uxd-sndcard, overrides the primary I2S playback
codec to LT9611UXD, disables the capture DAI link, and disables the
MAX98091 codec node.

Add a node label to the sound node in shikra-iqs-evk.dts to allow the
overlay to reference it, and wire up the new composite DTB in the
Makefile.

Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  4 +++
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts   |  6 +++-
 .../dts/qcom/shikra-iqs-lt9611uxd-evk.dtso    | 30 +++++++++++++++++++
 3 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 88230c4e00ea..ff60881bc923 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -376,6 +376,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
 
+shikra-iqs-lt9611uxd-evk-dtbs		:= shikra-iqs-evk.dtb shikra-iqs-lt9611uxd-evk.dtbo
+
+dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-lt9611uxd-evk.dtb
+
 shikra-cqm-evk-imx577-camera-dtbs	:= shikra-cqm-evk.dtb shikra-cqm-cqs-evk-imx577-camera.dtbo
 shikra-cqs-evk-imx577-camera-dtbs	:= shikra-cqs-evk.dtb shikra-cqm-cqs-evk-imx577-camera.dtbo
 shikra-iqs-evk-imx577-camera-dtbs	:= shikra-iqs-evk.dtb shikra-iqs-evk-imx577-camera.dtbo
diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
index 368d56452701..3a6e654a622c 100644
--- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts
@@ -24,7 +24,7 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
-	sound {
+	sound: sound {
 		compatible = "qcom,shikra-iqs-sndcard";
 		model = "shikra-iqs-evk";
 
@@ -113,6 +113,10 @@ max98091: audio-codec@10 {
 	};
 };
 
+&lt9611uxd {
+	#sound-dai-cells = <1>;
+};
+
 &q6apmbedai {
 	#address-cells = <1>;
 	#size-cells = <0>;
diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
new file mode 100644
index 000000000000..d06fe86db9ff
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/shikra-iqs-lt9611uxd-evk.dtso
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&max98091 {
+	status = "disabled";
+};
+
+&sound {
+	compatible = "qcom,shikra-iqs-lt9611uxd-sndcard";
+	model = "shikra-iqs-lt9611uxd-evk";
+	audio-routing = "VA DMIC0", "vdd-micb",
+		"VA DMIC1", "vdd-micb",
+		"VA DMIC2", "vdd-micb",
+		"VA DMIC3", "vdd-micb";
+
+	pri-i2s-playback-dai-link {
+		codec {
+			sound-dai = <&lt9611uxd 0>;
+		};
+	};
+
+	pri-i2s-capture-dai-link {
+		status = "disabled";
+	};
+};
-- 
2.34.1

