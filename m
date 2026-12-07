Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632044;
	b=rAFE7zwKT8dUrm6UEahIjtqkQhthrGgDEgc04SZAUhOfneZO6Ei/9zdrkGbLUeB5bzG8
	 NCwXU7ao7xfQ2GEaSkPbGGUNVh1fRR7Nj3s4jVPv/0TN4Hh56QC9hOuYzlI7GtlY+LrwW
	 f7kIDSExth0lO9kUKKbIdYQRZp1YqU4hOfALsIl7nUhAUagtFbgy0CzzIL73KzV4xfGcw
	 2C3RDlLom0VJ39quWRh6nZHMMIrjyrxdlUsXZp+dItk4cJth7TDlbw4yxcRrxFoshTVfu
	 k+Hpv9nSYYtEEkMsA6mbAm3llDc9JblZJ3k+pKckAicASiKq1RwNfT7lgZn6VPImprg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632044;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ysrot3EKrFcBS7QFijvmeELAO9m9niD4aUm70YdtVC0=;
	b=DDsOLv2EixZFdmSi3G1mKHnn8c4ImSOAMHKmRQijcxdyKtxx6gPAT0nQ348cHhozo2Rv
	 ZhW63hEbvuDghYRFvYk11QQXK9qC2rVTzTkAIIkM7EKhc+XvEXeur+XlQcPXlc0YzMEtZ
	 F7cjzPIvukQhB+8p+K7gIQq4aRzHdqcmLe+SH6xv/PNRb+8cm8ZRNb4gtsIAwyqoky0YR
	 ATHuPbumqfrzeBd/AQBieGybimkF5xYFFBOFf3k7Vfw5RU8ehD100Jhm4eWNRmvOrda4m
	 sqGTn/mhmAzoaq0gh/xsrz3Qly9H0on8ZAk5F6Tn9fGFVZRaXD5bqSKv0qFmQ62rqog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKtb8FXn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541B0606A332;
	Mon,  7 Dec 2026 08:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKtb8FXn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796632044;
	b=tz1bZ0AiF6bI/r06WW5MUOOXjTDCeQj5EQZZgDxPS5/yUM5OZWdw8p3xO4WZQ+M3GEhg
	 gQXRMJ4NGqDCCCPDarA1OoUBXusz79uq/vkIF86WocgcAE8AsKXmRkaUD+JFMRxMoe84j
	 AyquYamQGnkDIoWW8N11nHMvQ4x8DVf3VFVYIyeXXFwv85YpVtKKrQHLWiwzsnoHhWcRj
	 2LRnnnOwR951IPOIbCY4FG5KL5LVOML56dZi7wfszRBsf84kZoufO5TNL3akVuEmq+ZF3
	 437HSBimqSWhMp7lHM/faGmyRvH3GNYw6aIBvadxBo6HRaUZ11lRmg47ctniUFc3jcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796632044;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ysrot3EKrFcBS7QFijvmeELAO9m9niD4aUm70YdtVC0=;
	b=az5g5EfPNG7N1of3owvEuAc8wxDMZ2Ym/cT9kmqm8BtXjFrdx3Fl/0Yl8M7CyWT206Cp
	 DQUh9nPSYYliYm4njDh4eVrKr34yTHd0X6ntW/H/ZKvQ4Ak10GMH19YvhMxIpn74qYJ6y
	 X7+sZOf4KBaxc+aAjxRN7tfh+Rx5owVJZD077XkJVYGQSr/VOVJ1Cxj0DMacldGBH2CTC
	 vZhtnBJm3DeGqa/vgjBsG5Eh3s7v7/derrzol4dM9/sAfppclqunmV318lbG7tC2kv1q5
	 K4X51TVbaF9Tj+shZJrV/+e4lFmMSRVYhaqa0kBx0J4AQPNkkSboOgq9QOGb1ePdiiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 800F91F00A12;
	Mon,  7 Dec 2026 08:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632044;
	bh=ysrot3EKrFcBS7QFijvmeELAO9m9niD4aUm70YdtVC0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PKtb8FXnnJSlQSlFqTDCjYyyy/W2wwaCifO9RSGWboUWB8czZK4INjHfskSutJ20y
	 0EuL8SnCOrFjZ6o9tVEk36l6BhGb+bd1sr61xX42ZPvzbeITCsvp0CkLPtaxKt4tzc
	 SJfQsfxDuyPbgULi4fQtZX+zzJjBt5+vTD53mVE13WthGcwEyXyffY9mKeLCPOY9r8
	 PoDat77vz1zhcvqt4Ik+nz2uZiOZs7O9O9dnh+3gW8R5wZYM8zxCpwEFDVhR0e7vPS
	 IO0Hxo9+LiET9jF2WhyIvLMhsUWGiF/PDs99YTWfL3zn5/aARdwblvcOlGoIrHxb0n
	 4Dh/hGUhQblAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 084C650BCF;
	Mon,  7 Dec 2026 08:27:23 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 09:27:21 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: add ADSP APR audio services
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
Message-Id: <20261207-sc8180x-audio-dts-v1-2-cfdf058c6e54@gmail.com>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-sound@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796632042; l=2801;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=t1vu3Of26HYIUfSj3wIjmmjf7bKagCbU11auiv3IB1c=;
 b=VGek2YA6rTUuyTavEEtwF9P7Y4kCHxYQDBvEpGCee/ENVUBDJqgvF7z3MCoKvOPcnVWYaFW7E
 c84xaie8nqvA5+fI8lModWTMyciIfZF3vpsaZCd+4COIKtOK7XArlhv
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Populate the APR v2 node and its static Q6DSP audio services (q6core,
q6afe, q6asm, and q6adm) under the ADSP GLINK edge in sc8180x.dtsi.

The protection-domain path ("avs/audio", "msm/adsp/audio_pd") and Q6ASM
SMMU stream ID (0x1b21) match the SC8180X ADSP firmware (adspua.jsn) and
have been verified with WCD934x/WSA881x audio playback and capture on a
Microsoft Surface Pro X SQ2.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 62 +++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index aa991b026f08..c67dd47d73f6 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -17,6 +17,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
+#include <dt-bindings/soc/qcom,apr.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
 #include <dt-bindings/thermal/thermal.h>
 
@@ -3785,6 +3786,67 @@ glink-edge {
 				label = "lpass";
 				qcom,remote-pid = <2>;
 				mboxes = <&apss_shared 8>;
+
+				apr {
+					compatible = "qcom,apr-v2";
+					qcom,glink-channels = "apr_audio_svc";
+					qcom,domain = <APR_DOMAIN_ADSP>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					service@3 {
+						compatible = "qcom,q6core";
+						reg = <APR_SVC_ADSP_CORE>;
+						qcom,protection-domain = "avs/audio",
+									 "msm/adsp/audio_pd";
+					};
+
+					q6afe: service@4 {
+						compatible = "qcom,q6afe";
+						reg = <APR_SVC_AFE>;
+						qcom,protection-domain = "avs/audio",
+									 "msm/adsp/audio_pd";
+
+						q6afecc: clock-controller {
+							compatible = "qcom,q6afe-clocks";
+							#clock-cells = <2>;
+						};
+
+						q6afedai: dais {
+							compatible = "qcom,q6afe-dais";
+							#address-cells = <1>;
+							#size-cells = <0>;
+							#sound-dai-cells = <1>;
+						};
+					};
+
+					q6asm: service@7 {
+						compatible = "qcom,q6asm";
+						reg = <APR_SVC_ASM>;
+						qcom,protection-domain = "avs/audio",
+									 "msm/adsp/audio_pd";
+
+						q6asmdai: dais {
+							compatible = "qcom,q6asm-dais";
+							#address-cells = <1>;
+							#size-cells = <0>;
+							#sound-dai-cells = <1>;
+							iommus = <&apps_smmu 0x1b21 0x0>;
+						};
+					};
+
+					q6adm: service@8 {
+						compatible = "qcom,q6adm";
+						reg = <APR_SVC_ADM>;
+						qcom,protection-domain = "avs/audio",
+									 "msm/adsp/audio_pd";
+
+						q6routing: routing {
+							compatible = "qcom,q6adm-routing";
+							#sound-dai-cells = <0>;
+						};
+					};
+				};
 			};
 		};
 

-- 
2.56.1


