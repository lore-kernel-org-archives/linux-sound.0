Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349674;
	b=5hF1hZlHq7hKcXW2t+DlAH6SQ4vmla4SYyw6aZ9QmgfIs9+KcGYaKo69TTb3qS3tQdjF
	 NHG4w96NCpshKarI/bZeGFvtDngbb16Pq4igVRhKOs+RmPRl2pXFWfHcKCthRyfxSxzoM
	 /JBs6r/n4hx+MIqBUVyo7trm1Yy1q2WPqLgd/fet7klqkzeMptkr9Z55On6keRjP8PeG5
	 cnRCjZUBVyiPhT0dog2WfERqajj1ocDIxF5JhcrwFGa0BJrXjajl4SftDZ2dJx8KuJI1h
	 BMgDcTpXvhQTZqMhU24wKnV5Yft+/WMKCqQPvbWREwAKDYbV2pkQ2WgDUfngiS4vfIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349674;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RqXn8/fJRhXKEUiP8Tin70BIpsHEhh//1WVP+Xl7s5s=;
	b=GAgqYTr++73n+TLFyNtpKGhVK/JHzNJNp6AY7q6SpdYueSGwh5dXCsKtfEl8gCOrfIU4
	 5YpYH/i65uW+qA0WDeyhT4jBTUymm757kFFFnp+AefKi2q2xX5KJcC7686An/EDAeHRcn
	 3qKCLCdIrGcuenektVZe4d8uXnGuO1053zZCmPcbN1nBubzgx/9JAtaikDMHM7SiX3qZA
	 rRFkYNtmj4UfNhEMi1YgjYQklnLhxmR6z7wzIWVSDaFPm1hrBz9rD5S059Js0faLl0Ydw
	 c/iN0ZJ8Oi12iexUmSuUqtQOidbq1H9YeESOXli7iVEewiCmWsbWody7Gl9PyjImOIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg1jIeWV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6902B606A332;
	Fri,  4 Dec 2026 02:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hg1jIeWV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796349674;
	b=YCG6tADIHgMeuONggN127GxN80n50Dka+DoVNx2yYNqnf4iQ85pbwd6tWckhbYV+OWLa
	 NI8ycbBSkGlo7M2Z+1tCZ49+gk6Xe2kQtPA2wrx6RDuxtIfM7utrQjeF4l4jS0vsSNm5I
	 PCtxoz3JExWTsTk6dVbrAUqQEBIwABz4tTPoljNuWPqE1rEo/e+S69lUkX4PzURmU9yJf
	 FZS93P8TWMCTtkPw2BeJP3M9IkCtAHc9kOdIszI0J5SAVo0p5XQgbqdPs+x4IFJJ1ALO4
	 SciyKF+fekS3IvrcupfGvbhyP/+VBLv69jAQPLHRK/7ZKJeimX9z6SJTqZ0moFrRitw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796349674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RqXn8/fJRhXKEUiP8Tin70BIpsHEhh//1WVP+Xl7s5s=;
	b=Q1ic8u6FDB8VVR/ujq/uF1ccd15+j8BV3mlrZGDw91LkcbshQEnxOPDb5AqZ9PJPLbLt
	 8rABn7ObTUHJK6nD3tZaGfi384XQ+Uc/nzrEy/d4H5c9daKIQmVwUcamPRiMAdR/41Bvr
	 vWaDy6mBeq+ImYo3FQVv+6I/MCvz5QA6sH1z2HviyvXH31odCeQFPHCfCMt0ouXuC+J7l
	 H5Qormm+QJ4MSR7ip6iXsfpMbKixaCgTLBi9Hm+kGRUW2HamRImghgtQDZPwyDLgDXP/3
	 5dJeOs7zy59sz/3ex+xO5bAbDzPDvZjhwpt1opnBzhcMSD3IZPO7EWhkh+qXjw/sxsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83E2E1F00897;
	Fri,  4 Dec 2026 02:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349674;
	bh=RqXn8/fJRhXKEUiP8Tin70BIpsHEhh//1WVP+Xl7s5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hg1jIeWVbhi7jJB2ZyjiuIZPxSef/g5pv9+Og9mkTT41rWWwBWk3ExLbov0uh8bZt
	 OMEeqb0kf5y8lE82JWNG3kXDWyepaB3sm0BG+iXZmutkguDee89C2AMQ76cj1b3X8F
	 Q9yoqhmhdhwK7fhkhIMO+JJ85Y4ncP6scK6F8jHsbmKVsASqVNMcOPEhqxu+ohQ8Iq
	 G4V44lzNXgDajLAy+Uw5b5j1lTXhhAGKBd789+zHOAHuTaXCo0ET51kldvc9YZqeeh
	 iT/LUW/fJ0iBa+45mX92pS8Px+iU+7m/uN1x31mGG/v2wGhiTn85Pjje/hVTXLiC0n
	 exBho3sYZNzWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11F9D42204;
	Fri,  4 Dec 2026 02:01:13 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 23:01:12 -0300
Subject: [PATCH 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus controller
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
Message-Id: <20261203-sdm630-slimbus-v1-2-deea19192b3e@gmail.com>
References: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
In-Reply-To: <20261203-sdm630-slimbus-v1-0-deea19192b3e@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796349672; l=1389;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=F1aVs3BvxqGstVAfkv2xGb+qHynkQ3sf7V1SdutJCjQ=;
 b=am8UBdhYI+YNRq2fwVAuWRneKWEfRSzqoK2Jen40+udT/YPdI9ZfqnMfwpiiRp2wfOVTVkbD7
 rFMgtjmsAxSADU8rIAGPgN6bTaxkPI17ZHc651aCVxznJcV0vDH05iR
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

Describe the SLIMbus controller of the audio subsystem, managed by the
ADSP, and the BAM that carries its messages, both disabled.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 20225732e4a8..14b1e63ec667 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2397,6 +2397,32 @@ dmic2-data-pins {
 			};
 		};
 
+		slimbam: dma-controller@15184000 {
+			compatible = "qcom,bam-v1.7.0";
+			reg = <0x15184000 0x2a000>;
+			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
+			#dma-cells = <1>;
+			num-channels = <23>;
+			qcom,controlled-remotely;
+			qcom,ee = <1>;
+			qcom,num-ees = <4>;
+
+			status = "disabled";
+		};
+
+		slim_ngd: slim-ngd@151c0000 {
+			compatible = "qcom,slim-ngd-v2.0.0",
+				     "qcom,slim-ngd-v2.1.0";
+			reg = <0x151c0000 0x2c000>;
+			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
+			dmas = <&slimbam 3>, <&slimbam 4>;
+			dma-names = "rx", "tx";
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
 		adsp_pil: remoteproc@15700000 {
 			compatible = "qcom,sdm660-adsp-pas";
 			reg = <0x15700000 0x4040>;

-- 
2.56.1


