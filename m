Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649532;
	b=1dNF0RKCXHssENo+cHf3RjN7Et3FNdNdBJS2xYQdXqfXgPG2bA/W9+kLjZc2S4/RmWGS
	 Bou+nQZXxgarMHNBRQvrL4cbsU8DwxZ2bE9GkYbjJBD6IfPSUldee0KfMGz35F69x6YJT
	 rayfAKKQCn9fBF+XAiisOLWINJhOc+M2HYNmx6onARbLlhiN4JgilVqFZ0P9Jw1TVbTlP
	 8JPhy4aORB18v7CahUSQKebmyVEotPxhbYgCjVefMisaPZABm+gXCkUQ8ocWDDRImAkeM
	 zdAoXmUDYkFgTwmMb8L01zjaxAM93uHoTva3HgwfYsxfq3+LFvbZRuVOtq6fjMygy0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u+tjgR7zO7EKjYXDixAl3GhmZX0mZr8m0iDWQcJqfeo=;
	b=cB1Fpa369Mre5q7WdZA6VW0LMfzvlwZKpx+OZ6wb0jPKGjM93P/o7r5sTNEm83kGtXnY
	 XVC8wlpkzE4bQy8/UjhDYsnTUw06I0wiYMO3rmNVC004DSFku4d1MrqoDK9qLexDTGL+F
	 5ERS6DwKP9a4K3yeHyEpqQ6kJ02+1rKvzA6EJ0D4JRnQ+xzkGOjpzlzxwVO3b8yZRPQV+
	 aVG57mO4ttLmq6a7TaGtuNTTqsJnco1yrqe2CNQG5tj8Eicgy6oY9dyziPq65HiLkhkUq
	 a0c/6n/olNCCqDXwDSa9pZbFYyrnC6BIZQrb5+JtMHXdQCcReSNMt6ZXNeXy9cBeIkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQA3FBsa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87C5606A326;
	Mon,  7 Dec 2026 13:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQA3FBsa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649532;
	b=na9up9EvKDHXlDUGKUa1mVdWno8DGR4glqlBLsjmC0RSmXznwt+BzTKWHQlnHw2GWeDD
	 H1hyX1oi5UJCAVxdxTCMVw4iUDWUOzMTj/5YqRJ+kYR10VnJexa1KmDnrgIkbHlwWpA50
	 TPwuHE+kFlFaU9Yg8fh0ngXIiRZ04lwAe4vKvXCASm/x62qpLp41Sj2eG92bONFNKqAt3
	 2C2C/FiSmNttxQkg2v4+KNyD+57kwdA3sS4JuOtcgwJlB4XfvQEgghh8/pIjEk555caEo
	 eMoByNbiMTfQEOz8MoWu1iw+fwadlBSJDUf4vWDYfZ0fLPD7TadpxjbseomuTwgdKoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u+tjgR7zO7EKjYXDixAl3GhmZX0mZr8m0iDWQcJqfeo=;
	b=XxKGJDVTLg0yVXRPp7zprtsNQBHoELX6mGkJlRPCaTY2AEVtJyl/Y2KgC0bnOBUuEZN7
	 FP0tDt941pebdVXvZlEwgDucwxk7E0WTzWiIeR+6m7EgdLbUBUmLJCHygNZDWxE0DTHki
	 MOZ4zUT8ExYvJxQczGlKTR9lVGCP/xjVDosF2U3ci+F1IlcMryGWeHbxoEAz7/yvSNhMY
	 2ysVWolm3kI8NEuBoLjke7M6qXZrgJPzIj3pJTT9khWwV8pLeG+rHcrJwxTe6a36J+leL
	 le8aRWYQcewN2pfSB+z624R5gqh6SLXXVwOGYVlaShojKAoJZnMVrU2gMO9tdYhGRzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E623A1F00A11;
	Mon,  7 Dec 2026 13:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649532;
	bh=u+tjgR7zO7EKjYXDixAl3GhmZX0mZr8m0iDWQcJqfeo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TQA3FBsaLNkpSADSoyYmS7+++gdZ/W7fGR0+NHcQR7uxPVpqeMOEu68Zx7/mg8A0N
	 rFoG8/6AbFzyeqoBx2IPhFteBL+Fjmmva0UwZ8WiiNS3sQvHGLcSHkpr4fCJY0pUfu
	 rthQKhiQWNim8yqyOgKyJ13M2qms6K0AZelepUyK3CWNM75zrgJLzT57hGGMbju/RJ
	 8BwM9vV2ZP3kH7vk7lFUkOEMT4aSqWen3IOvexfngadR6B5YUc7X1YF9ZkvNjUJHX1
	 XD0udQu3U6C02qhGCKg7qa2lj1c0WeELnDrU2uhS4qcHavwqiPCmkDTNOTN5lkmszU
	 Jwh+MCKme5jeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77E4B50D3A;
	Mon,  7 Dec 2026 13:18:51 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:18:50 +0100
Subject: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add ADSP APR audio
 services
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
Message-Id: <20261207-sc8180x-audio-dts-v2-2-76fa3de4de5c@gmail.com>
References: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
In-Reply-To: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-sound@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649530; l=2801;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=zguebU9UxqhucfDmvredEfikLSuwstY1idQvMEfxp/I=;
 b=VxI/PRHAdmxT1naeR5wkGEykElXPz7UyVcdaot4ub+D//koDEHknwncLavq3DIF6rsJ6zShEc
 mGRglptJpXzCprT3oQNz97D3sEmi32hy0Tx2fklbAOXp6N2RTlIZIut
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
index 64ae10254477..d0e35117083d 100644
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


