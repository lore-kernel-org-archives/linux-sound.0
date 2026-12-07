Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632777;
	b=1juRlXUzi3xCTv1IfT3h/SEMK8lFpSihjk6nSdnpb9Ue7bVNvRdTQsYEeiEJCizENEiT
	 P67LiyJW5YQpRx8nFzK61alDeXi8JJLSIgcEJVb+wFuZlqeU0btfWiSASn71+jV7Rqs78
	 4gr7jKGgqUCnGvHRz13PKa6FDZg9kl6FfKRUwH3O2odOx9D9kOsxz8zHrEOYm6Dqzwlk8
	 Ilp9Ri2TxZKk5LUPMdYcDzIKU7I3tiqZVzSTBuFeYO3Y1PJXjQ5bzuOFMg9+D+I23kVSo
	 cuyJjfTMpMUpVfI6Npaa4QKGxXtVfL5LHFg8uIMCrpHmhM197bzn01ix5+bGU4Lbo8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sdLp9hPDCIIdJPl7Sn4w2DooyZwKOUV8XNlYHI51XOE=;
	b=AAFJl0YMt6kJxU+rrwIMvXAN4OPov32O00oGHqK05tiUGtpGzoDZxh935pHIi5e9nDcf
	 gEnRN+e8p35drR/4WE8BDkTTqQHpwAUE3cqzz7elQCfuetQBbAoA5fVXJIthCsWrbW8pw
	 7EZLR2ILLw55NSLUC3LNS2IRvETPN8BkqpOtwf2a/ydOY5ZfzOUB1uMivoUmAUpxmixJ/
	 IRlpy04RDBfXlnrJd/felZjj6V7nfsRoTxv+jEueVRGU09BI0dVqHBRm3gsp3b/fI9nff
	 KUF9w64AwdEhAdunrwZNrd1i8CKSVzUn5ssSq6Mgl4kn49f1NRqMQPblDijOlt1FGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdNla9IJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362B8606A31D;
	Mon,  7 Dec 2026 08:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdNla9IJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB861F00936;
	Mon,  7 Dec 2026 08:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632776;
	bh=sdLp9hPDCIIdJPl7Sn4w2DooyZwKOUV8XNlYHI51XOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdNla9IJG5NdAQOJd7TH+jBQYsN7yS6G1zWXYuk/IkoanBm4kxM3d28sHiOp2Q1O8
	 zPLY5WlPmDMbxPYDXZ2l6BuTPjd/Hu8tc0qAXK6ANcW5OJY+z2AusoivFjpWMbGq+R
	 z2a3Lp2BOdNv4CdoRo94i7mIEcF0Clx/75mlKbLVRchwqdTkUt4hJ6dbWheD7Czd2q
	 k9+VS0S5mpONLun67b9GXXsBhUvoWZLxxZGai+aa4E47sX/c38j12O8XPlweNViqNR
	 MDsNMsIGEQpWFy2vtuPH/yR7uFTibhouA98xIETdga6XHKSXzO7hzifRZCC4hvSfw7
	 pgY5hwbJv5p+g==
Message-ID: <sashiko-outbox-253590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sc8180x: add SLIMbus controller
 and BAM DMA nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
References: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
 <20261207-sc8180x-audio-dts-v1-1-cfdf058c6e54@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:39:36 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sc8180x: slimbam reg size too small for 31
  channels
--

commit 744ef3d0b82d4f722f7f7af4a24143eeaf55a46c
Author: Robert Ijtsma <robertijtsma@gmail.com>

arm64: dts: qcom: sc8180x: add SLIMbus controller and BAM DMA nodes

This commit adds the LPASS SLIMbus NGD v2.1.0 controller and its
companion remotely controlled BAM DMA controller to sc8180x.dtsi,
disabled by default.

> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/=
qcom/sc8180x.dtsi
> index a85e3211958d1..aa991b026f082 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -3730,6 +3730,31 @@ apps_smmu: iommu@15000000 {
>  			dma-coherent;
>  		};
> =20
> +		slimbam: dma-controller@17184000 {
> +			compatible =3D "qcom,bam-v1.7.4", "qcom,bam-v1.7.0";
> +			reg =3D <0x0 0x17184000 0x0 0x2c000>;
> +			interrupts =3D <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
> +			#dma-cells =3D <1>;
> +			qcom,controlled-remotely;
> +			num-channels =3D <31>;
> +			qcom,ee =3D <1>;
> +			qcom,num-ees =3D <2>;
> +			iommus =3D <&apps_smmu 0x1b46 0x0>;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Is the 0x2c000 reg size on slimbam too small for num-channels =3D <31>?

In drivers/dma/qcom/bam_dma.c, bam_v1_7_reg_info places per-pipe registers
at base offset 0x13000 with a 0x1000 stride per pipe.  A 0x2c000-byte
window covers only pipes 0..24 (0x13000 + 25 * 0x1000), while 31 channels
extend through 0x3182c and require 0x32000 bytes.

Once a board enables slimbam, process_channel_irqs() iterates over all 31
channels and calls bam_addr() for any set bit in BAM_IRQ_SRCS_EE.  A set
bit in 25..30 triggers an out-of-bounds MMIO access past the ioremapped
window, risking a kernel data abort.

Should the reg size be increased to 0x32000, or should num-channels be
reduced to match the hardware pipe count?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-sc8180x-au=
dio-dts-v1-0-cfdf058c6e54@gmail.com?part=3D1
