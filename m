Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919307;
	b=SgZSt0lXsPTORDT4MyZ9JhKov/0pgS/Eli62SbtKCvJLDDNNE0kI45uVd/Jkc5ex/9lY
	 Wes3188NkNlIuh57YY5djqvZvmqdSKxa1Myl1c2UpTP2a7ogE73p7KyyzmPqg12EAds4U
	 uSbhOqP6kCHlgSFLyQlhFhM9daD4GPLIqzSLX05dLZarUftl2hDUcNDRz8fbNenYKp9AO
	 Q/zRkGWQIRVWtbitTFuEAZKlyW5Y37BBKFLf2+x3rGxRizAV4ES38ne+DuPMiQ+4BG/4a
	 9/K7guiOkKNfdBUZLe5Nds9ncKc+paayPJI6N6sci31BxLbE9I+khoyvcYlCuoBH5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
	b=QzVuYTETo5CU+xO8UdYHdey5nFwVfFooXWuuvLRuCG16TPQ3A+aCduGcOhKepfYETHUQ
	 FiRlbpAp16yM8iz9hGn8hsaXtDRI4HT+meX2JAOy+eq8/8mxx7TXO/cPeBIH4mdDq0gbk
	 DTnKRA9p0foBrTcLGzyIGt4QFI9EUNRRugXU4wA0QFHjU2imRIQOT+8y4ZJf7NlpSw8wN
	 aEL8Wwqn3G9uRaONNvpj3/o3D7SbJT0Nc93GTkPJMa1CKtwDRNk9z2fqtSuaJ4PX7sC4i
	 Wg6jjEjtl0vklEd53Vym8+AjQ+DAwKBXWIlT/PIw9Fc9x5nqYTx+2c4N/wRIpTkPt2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1B2606A687
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1B2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1349997f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919305; x=1797524105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=VzxIg7wSF0Hvwkd4euOZjz9NxDP19AavAprzfHDcKDAgq+pD0iPpOUEZ0AYCHr/Yd8
         jqyFPPsxKEhzpirWrMaV0tNOAGF80iH8CxHQGZc/ghP3gG9M4Y5cUdGi55r/OwWkAx7y
         bgq/m29VR3Qkf0piqQUCioau7YemmdKp27f9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919305; x=1797524105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=maytL4YgLRm5ie7rp5xp3YdC0HsmVmMKZwHCjJzEs+oikQAa2xYAtgmrbk2ucSMaSZ
         Ajidra9ppsUVM6CtKfCpeDumOj/CUVBFrLJDjKO+XND/kOAY4bGfc9BG8J3w5nFwHwmM
         cleyqavBtOfcNl8HbSX9p7Gao/53T8xuZDS+FuKmVyNq3SXzERbZWzhbeAJKWCs0VgHL
         3Ri1b8/O8ZjV1n2GxP7Dwmp3JIV4oIxrVFiDojSVOf4JyMjtmktT1jNZ77zGOFD0tJvP
         fNGbYef59RoLzgENikiNlxC2yzAyu3QjPVQdPYUYb77IDqf6V7RCaRPYauG1YNUh8/5X
         oV6Q==
X-Forwarded-Encrypted: i=1; AL+hErE+S8Iv8my8wDL/HnCR50g5bIOXG8+A3u6JqQJwboorSbqAviZ0tdSwVn184kvThNjg2Hf1hMFDC/Y8UQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/iwYy2IbOM8zKTVJixmxBk4Z4i3fj9v0uamUed9W/VbUPx6exv
	WjBnH5OhxDSXgM+22qxLK7fuXW9wA1x3hjtULnDyHBsj7tAS02FQojh+RZ7YBT/PjKc=
X-Gm-Gg: AZFdTZcxDEcaEjutYPkDZM/2tG2tkwET8hQbJE+XgrR+1maKNoVUkK8iYcSRjZEovaa
	+cuz1H0gznqB1vJJPHsAFAvcRjGDgP/iQ4JwSpE+xnDXwNUXAPdh/eINhPsWQ1JxX9N+Sny4Drt
	jKITlb8CCcFXi28ljCyYD5Qn1WwzhKcIuWAsIhilUgAs/789hvCCeWFUD/uokhNsKynKpuzE805
	XgLg0bNTfCxWUA7lCAqK9zypzmVkzuCAI+eustYg7zuFv8kr+8NOdN9Keh81k0J9pfNILD0prnk
	NCX3beg66BwQM/63k14/HOtBeBA2RBPL4u46UfjFK0+tujxcRKeXfstMyDG+u2RtqoxCyuLHmZH
	9R3dpln1pMQANGKSHCmHY0CeyCO/z3LvZIHq9hXN5jR9bHYPfzfKaDOkXVk4yl6ZZJ5erIda4Sy
	+DYcFtH+KGZ8x0mcpncIfiWdbj/FC80TAlDTB4neL7U+TRNwG8ycGhPb6dKWxnUjZJMznjCw80T
	ZS/Muqu6FOsg6bYxnpfqpQau/ke8cq138UkUo3RpFevbXTM3qF+40cq3pPN1/+3A21C0tMcHVRA
	VrGWUTVxrc/Y7la8zQRpPEI9rdbmd3DYvOnmTPbBbiiM29Lfucq+W/N15Ps+VA==
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc0ed35848mr119276565e9.34.1796919305176;
        Thu, 10 Dec 2026 08:15:05 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:04 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback
Date: Thu, 10 Dec 2026 17:14:57 +0100
Message-ID: <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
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

From: Riccardo Mereu <r.mereu@arduino.cc>

The UNO Q drives DisplayPort over its USB-C port through an ANX7625
bridge. The bridge takes audio on an I2S input wired to the LPASS
Secondary MI2S interface, data on SD0.

Describe that path: make the ANX7625 a DAI provider, give Secondary
MI2S its data line, select the LPI I2S2 pins, and add a DP playback
link to the sound card.

The ANX7625 takes standard I2S with its channel length fixed to 32
bits, so the link sets a 32-bit cpu slot width. The link name matches
the one used on RB1, and a MultiMedia4 frontend is added because the
qcm2290 UCM configuration plays HDMI/DP audio on it.

The DSI lanes also go to a panel connector. A panel there takes DSI0
away from the ANX7625, which then does not register its DAI, and the
whole sound card fails to probe. Label the DP link and build the DTB
with symbols, so that a panel overlay can disable the link.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..201b77e58a35 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -289,6 +289,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 
 qrb2210-arduino-imola-el2-dtbs	:= qrb2210-arduino-imola.dtb agatti-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index cc0afb63bb6d..518e21323e1d 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -111,6 +111,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -132,6 +134,23 @@ platform {
 			};
 		};
 
+		dp_audio_link: hdmi-i2s-dai-link {
+			link-name = "HDMI/I2S Playback";
+
+			codec {
+				sound-dai = <&anx7625 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6afedai SECONDARY_MI2S_RX>;
+				dai-tdm-slot-width = <32>;
+			};
+
+			platform {
+				sound-dai = <&q6routing>;
+			};
+		};
+
 		hph-capture-dai-link {
 			link-name = "Headphones Capture";
 
@@ -203,6 +222,14 @@ cpu {
 				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA3>;
 			};
 		};
+
+		mm4-dai-link {
+			link-name = "MultiMedia4";
+
+			cpu {
+				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA4>;
+			};
+		};
 	};
 
 	vreg_anx_30: regulator-anx-30 {
@@ -259,6 +286,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -340,6 +368,21 @@ &pm4125_vbus {
 	status = "okay";
 };
 
+/* Secondary MI2S uses SD0 for audio on the ANX7625 DP bridge */
+&q6afedai {
+	dai@18 {
+		reg = <SECONDARY_MI2S_RX>;
+		qcom,sd-lines = <0>;
+	};
+};
+
+/* The qcm2290 UCM plays DP audio on MultiMedia4 */
+&q6asmdai {
+	dai@3 {
+		reg = <MSM_FRONTEND_DAI_MULTIMEDIA4>;
+	};
+};
+
 &qupv3_id_0 {
 	firmware-name = "qcom/qcm2290/qupv3fw.elf";
 
-- 
2.56.1

