Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649532;
	b=vZ4fbVX6JcmcjssGgdviSI66JNDrRmZ3j0j+lKvORdHKDpY5uobrxWf/oRSraG/LqEFX
	 DHHiWZmSQCLaHuFeD+uZHhoTmpsdAOl5lgYHvN+/IRkpbP/0rj0acZ8oiTz7ZnBnsfJdg
	 H8YTpiV0dcai5ldeA+GqDlDQ8WSmKURAYiQN6eok0L25/Ftkyy79IrHcHAfMJ+jk+IFcS
	 KRLub7gDs6POXFkKWotor29YENGJa54n4YqIWMBqtiwesze4OZFCVHXF1yHlrVTky21tD
	 zhJbn2iEzLcdLsZgvcN8iFVIHMALZuSbYVjBfbF1uZGkLgINLmqCF4TuT+MticuPM/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ua/N8RgxdTsbvk1TUSDzlhmZeaJ1jbpDiG9YxnHcOAI=;
	b=rrUgin5RBC0qgij/xN6lQRpLdUi5Ge1aqSrskXn/7MfeWmhe6qWYWx9d5YqXCcfFYAdJ
	 rrqPiBSPzTSjoh5zv6zxEw6aIIGUbd51hGsdm1hx+dIlvC9YqVmIvzsgG39Fnf93SVArh
	 p6OLenH3aB5lJ0ncHMJLvA1oSUAu3TlKeRNO5vBQcltG8P/p26CCaWN5uIiF7GjE5YZLi
	 K60VeEygvLmhuRPpkUgxDAiciUBXDxjySD/nTFU14sc4yQgEokIK0Bo6yrJ6JapbYIV+S
	 /Mo1sjjqVJdm1kiJnYoiVZkXY2aE7qO1vg4z5I8VNGM52pNQ9vMiaMj60Kt+BSyLWVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR+HoNCv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A49606A322;
	Mon,  7 Dec 2026 13:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VR+HoNCv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649532;
	b=snPkNQ8TnWRICvc0agAi4fi7Tp7vOTl7fwcavGT9MGgcxir9zbRKgiVkUbxBoDsZzE9t
	 AeKhd2gf5dB/WmOb+8H0c4pD4RaTQzA6RJzVcBITj6BhbN+neQJo/k/S5zgIRLPuOw9Xs
	 OBjb6QJSjFbSGrCBCY4SnKip3QdOXwzPe1WWqDJ3T4vc6t24NeoYKPwb5JbDLuXrZSI1T
	 QONEaTvOsyO/uhjEZbeU6fcAKMMSC77mOxt7FdebKugoaD9FDv4Ng/dhRCUlZk2BuJ1i1
	 A+g7Zpz6Zg4tSz4jBKbjpxEM6LU1++yDTYKdKfA+anueiTBXIos1xqbupGqNJk8XGkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ua/N8RgxdTsbvk1TUSDzlhmZeaJ1jbpDiG9YxnHcOAI=;
	b=vx2zx3iQY10BRmIkcqxSskv3H4CWmF2noyxGPMfNflXd7Hqyudw7nBGSr41m1gy+Ji6E
	 2Jv4/ess/84DY2fgl+RiFxWK9bwa7Acwbo1BPGxZRqK7hYlBJlLmDjTUvOQG7cAaHkEgm
	 M+vb2GFxMIRTyDZdHK8H7vsD24WnkNkBKC0CyEYP3JYTXJYIR890+rRGYZCqq52Gyht3r
	 Rua3Nzgvg+fn/4pI+H0yhQLvMJ8IUC/95vT5/NHDNLW7mgGxc2ZUbT/CzkLWyIrr2IJsf
	 4c2AwwyJez2gI1FAaZM45gaThbnEG9tl5GX2OvWFkvJR25U6YQ28/EqDbFIzfIauGHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBB161F0093B;
	Mon,  7 Dec 2026 13:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649532;
	bh=Ua/N8RgxdTsbvk1TUSDzlhmZeaJ1jbpDiG9YxnHcOAI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VR+HoNCv37VfyndF6Q9QLxWU18e0fn+JilFcer+7Xqr5exfi05FHqo/XpWXNXhTKD
	 Is5TsrPcWsKbBDWCojNQxNTNCCUQOkpLbb7md6NQgmIBAxoogJZysmqcjV1Px9of5I
	 PjV/nCaNmLekv+uAVrSpVJpCTot7XLiaOMP+bXAJDLr9bX04CV2bZKWd4rFiuTQa4o
	 1LMeT0MVc316205g5Q2s6BXInGiQPm8h88bY/Y8LFzw2qTptSTXXmytf0FETRKEZFe
	 tKeFrcLcu9w/RUbxj+SdFTqNZHLORrFK6tt8aACXnuGHuR5GfARxBi19IPc5U0rxDo
	 ifteYTcI4NBOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D56E50D39;
	Mon,  7 Dec 2026 13:18:51 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:18:49 +0100
Subject: [PATCH v2 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller
 and BAM DMA nodes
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
Message-Id: <20261207-sc8180x-audio-dts-v2-1-76fa3de4de5c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649530; l=2012;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=XV1aWroweFCp2xillGmzfYxIqPBzSP3s1f7VcjWQ8Jk=;
 b=fG2jmzfoXJRQITMMJtqecC1heH/hIGvXpopX9L09J0S+Y/7CNor1ChhLHjy9YmuF1qjGDixzF
 EU7HT+GgPy1ACMY1mI8zMeoqkGBFYmvIIt3JtudLdau0jHBxyZSlNis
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

The 23 BAM channels (0x2a000 MMIO window) and 4 execution environments
match the SC8180X ADSP bam_sec_config pipe allocation (0x0003ffe7 for
ADSP EE0 and 0x007c0018 for APSS EE1) and are required in DT because the
LPASS BAM clock is managed remotely by the ADSP.

On SC8180X boards such as the Microsoft Surface Pro X, SLIMbus connects
the WCD934x audio codec (and downstream SoundWire WSA881x speaker
amplifiers) to the ADSP.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..64ae10254477 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
 			dma-coherent;
 		};
 
+		slimbam: dma-controller@17184000 {
+			compatible = "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
+			reg = <0x0 0x17184000 0x0 0x2a000>;
+			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
+			#dma-cells = <1>;
+			qcom,controlled-remotely;
+			num-channels = <23>;
+			qcom,ee = <1>;
+			qcom,num-ees = <4>;
+			iommus = <&apps_smmu 0x1b46 0x8>;
+			status = "disabled";
+		};
+
+		slim: slim-ngd@171c0000 {
+			compatible = "qcom,slim-ngd-v2.1.0";
+			reg = <0x0 0x171c0000 0x0 0x2c000>;
+			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
+			dmas = <&slimbam 3>, <&slimbam 4>;
+			dma-names = "rx", "tx";
+			iommus = <&apps_smmu 0x1b46 0x8>;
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


