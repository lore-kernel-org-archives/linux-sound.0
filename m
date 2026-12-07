Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632044;
	b=Jc+ztkwvzO+oiAWKxDgnxEvedmNSQY6LOh1RCwUArjmNg4tW/PftYen4R+fo86u9wghv
	 TRcMtTgVETju+qBhw8tn/KsAjLQhejiZ8ekrZk/HN+AfHcDryR6EFQ0SAO2PYulmvwJqh
	 uqWgOi0FnTE7PGGqLL8wviTVbRs29uGJ3vMbA3/P10JQ/bWXoTQB2qNwszWW9J9INIn8U
	 mQqF0US+uaw0F61bjqmvnSGp5peoJT81MdDXGEfhNqVxuSvGwpIjXGXgvGa6l0i1sXK1B
	 D5ZOA7nHnCo6Yp9f2hGQWmHT+anjUHmEFwD6BWHEWQ6ou9tlrJie//a/v0D2Fc5/1qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632044;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VQbYuRQC6IPQkr9dKnO12wYDV2wwOMZ20HD26fWISO8=;
	b=iwt4TgAaCc29HtZGSjYHEc+TWkvDxqqLdPNj66ebtlk/AW4XP8WR3eLtqdmXgvd2EV1J
	 d+G7KQyp+CoDGoOEYwauyvTMoK1kDzWOb9xq5d6JV2VFS5KyOXOI3dBNElOT05CS8i6/x
	 Gri/k+AEM0Tq/I16/aNDtJQ8NR6a9bwbzqSQ0mFh/bjOV8OYiDlhy6krjRHMP6wZCdLye
	 pk8zuUvzH4WgZDlp7nwY7NhdvxLmZjK9ZCuxS9tLgDw6fzDeaDzBqbxu5CsUkeiL0wAzu
	 5Mi+pVAYiIdkqWIiC1sUvW1tKBeWzF5KuKBjs22pjFXXbRZAeoQ3cWJpY9CtaRNqK9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0ObWT6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E70B606A326;
	Mon,  7 Dec 2026 08:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0ObWT6o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796632043;
	b=Ntz8/48U1NT3C7UwMmKKBv4jMpCY8UYiV/AtpwfyY0jgL9oaGmEFz85FHMvGuU2cIjwQ
	 7PlHUK6ohPvv6GbYzWavIqvxZuArLwZmt/j5rlTNzplzK+kmSH6m7TCLmFsrMdUctNZfA
	 5432rC3DsdUFFeNuiV8Obopndt8P3lul1mBSzIn+dp1VdqX+FqjFLaSE9hpajPFHDVV77
	 6/zCZdzfpLIeJ7aduy9eieJoyQp8exQFAUGG6vxxnN1uaUSqyS8OBEqKxi3aOL5/Qe25E
	 jsae0rtU0+A/y6AR3aOyB+x7E92FpKjRUXq+P/7l8I6ateHPS4aAzQvXcRX+iuLDLRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796632043;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VQbYuRQC6IPQkr9dKnO12wYDV2wwOMZ20HD26fWISO8=;
	b=lcqT0oVLFRb8bO2/xCShZzGhlSGB+tckkqYlY2zfHwOwwQzNq8YMpjHmkhnCiujbnBbk
	 r9nJSCdIQHTmsGfNkz57FWYkUypO/oK4peJIZennFzUrwB463tvwcb+htwxLtEgzdVMMF
	 J1xSyHN1UL72RgoSmlOr4I1F65B735y8x4UMsHb/wPAtw4wI4b2+2gDlVmg34yipbCthY
	 fF/FnwTr8rTx52S6bs4oDbB6OKUk6438q34Xz1EUWLamNvr2h1aD8dsXwbbQDkGK8e34P
	 2nb+Xh37QQjL5dbo+TNccdPAlQE3VtYS3DM/JMBpXSKpLNkfVwkhY6Asfk2FojKAoDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 555FA1F00A11;
	Mon,  7 Dec 2026 08:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632043;
	bh=VQbYuRQC6IPQkr9dKnO12wYDV2wwOMZ20HD26fWISO8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q0ObWT6oWos7qmMM5rrezdgJnCYYWWe8m4uVFXqq/oufV0nm/EHp76cs3vV4L+NKj
	 Ku1j27m6H1Rwx6ozSrIpvwbDSapsAj7ydGsLmnhAS+zr4o7VBRKfWmiTPAXaz/9rHK
	 Hu8ivAd6mkBUoR1BBT2zqwPlTI7fBsJxKPdOzVIe9nJU5oBs5FAzTe3Ig0cylWgOky
	 8+qSkIwx4pJsgUCRqU4b5xWGALtUC+cU2gehxil1sC5cpYOH5qzpEsNT4wuaIPQbAx
	 qRhHjzRtxXu0+j8yMIVzDgxNiJbrR/kLct9qfsE2zX2Rbj2yrhVKYORG7GmTomLBgS
	 qHS+038TnR9YQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D296750BCB;
	Mon,  7 Dec 2026 08:27:22 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 09:27:20 +0100
Subject: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller and
 BAM DMA nodes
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
Message-Id: <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796632041; l=1743;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=fdLdvaBTIAIZMym6Yw76VNy9+eAqEIrU8/W4moQ43m4=;
 b=0qAPk9iKObbdn21cxCFZzbJeA5SF068mh1nCE3D4ZklpBw22SfQ5kpYG+aEAJsZVvBHWYlUyq
 bxiwp6E9W1UBYG3NQCaoRsLTeu8us31l+kHAA1GMHyohNJEa58DYFCa
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add the LPASS SLIMbus NGD v2.1.0 controller (slim at 0x171c0000) and its
companion remotely controlled BAM DMA controller (slimbam at 0x17184000)
to sc8180x.dtsi, disabled by default for board-level opt-in.

On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
the WCD934x audio codec (and downstream SoundWire WSA881x speaker
amplifiers) to the ADSP.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..aa991b026f08 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
 			dma-coherent;
 		};
 
+		slimbam: dma-controller@17184000 {
+			compatible = "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
+			reg = <0x0 0x17184000 0x0 0x2c000>;
+			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
+			#dma-cells = <1>;
+			qcom,controlled-remotely;
+			num-channels = <31>;
+			qcom,ee = <1>;
+			qcom,num-ees = <2>;
+			iommus = <&apps_smmu 0x1b46 0x0>;
+			status = "disabled";
+		};
+
+		slim: slim-ngd@171c0000 {
+			compatible = "qcom,slim-ngd-v2.1.0";
+			reg = <0x0 0x171c0000 0x0 0x2c000>;
+			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
+			dmas = <&slimbam 3>, <&slimbam 4>;
+			dma-names = "rx", "tx";
+			iommus = <&apps_smmu 0x1b46 0x0>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		remoteproc_adsp: remoteproc@17300000 {
 			compatible = "qcom,sc8180x-adsp-pas";
 			reg = <0x0 0x17300000 0x0 0x4040>;

-- 
2.56.1


