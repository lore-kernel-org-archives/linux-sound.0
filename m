Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649532;
	b=a7+mVfa5NdGYOapjtVNoCNmSETCsqscnrT19BQ3nLzmC/fHLQY0RdC6KfTKW0Rb+FFp7
	 VgyaRnabGBdptYXySLIe+ezLdRo3NdHudIfOd3Uxa9GREOguiIfqM035xpaLQlTYE7zIM
	 ld18+ooCvv5htZInbWEQ35xHbswbrt8rSUOJp2rOt5UCrAQ/p1QQegWB7KV3E1apwZAjc
	 C6WDDF3dastJXtZUWYhSMdyb76tuDblSfqZATzQpHgzRF/BC25vqLeHoUQtceuI7pZN+A
	 U7b7DcgrRfKHTG16/WsP4ecYEe6IrcSdLAJm06079ludcsw+VTTcN+Zf/UbAZSaCnaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649532;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XWFJzyRR2Q7+XyvZaAdtG08dACxe+/gA2DOY1Vi2LT4=;
	b=wg66GUDP4eGXu66SINNMMmKvfFUNHc2mebMAbO+BXUdGe0A6yZuEMpPyk8eolPO4hPwT
	 l4nd24cJJEIr/91XCGNd1n0wXGWIbGBGCNik/ggH4Im2jY98na1eP12ge36eYWQX90lXI
	 SwHr3svr2rdcb/1Xw3DMZUcOp1kPiXdoTiIKTf6A26o1rBZ715uqpAM5/J5S1EbBCebQ3
	 yEsyuaS9EKt5meGyGRFWbA8U1oDdKp9voss01LTstHT6yCYegVz4gYlvbjWV21LxrxoU1
	 EQgsF+c11HbdAyHIgaVevkL1AuMinnhQujyLcmSmz7pU7FYa4wKZHUkzNVN5izf0Dgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpXxq9Na;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889FC606A31D;
	Mon,  7 Dec 2026 13:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpXxq9Na
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796649532;
	b=wqCpUzFmiFLIMBdpNoxKlWlBaiN9GmusuwTbQGgGr0nbtkLcSNofIAX++lqXDGuIckEp
	 Yg+67ioIZxdThMsRI5Nb7XcR5AN5YJbUK1jO+TcxU0DZVkATLef+G+VgAoa6AhI7t3jTO
	 oef7UfnEs/ZqxfjwGSWdxL8lbPSYp81i7Je2St2oWHyDLMyAsY2NTNS3VCghK4RaMgwd/
	 hDupYVmrUZ6eAxonwAo5R4se5Ml40XScsXk1buZAl7qmnjV4eIiXwJcMC6Saz5hhLrAeL
	 ATLq8dF+JLPtDKgXiy0eNlJS1loQlDtkweysKowjPahstVHUyMLCitISYJMF9Sw3x2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649532;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XWFJzyRR2Q7+XyvZaAdtG08dACxe+/gA2DOY1Vi2LT4=;
	b=krN7eVp2Mut16iF9QpglUO4bHDU/tjrv2xxQRyu9J35vm/enS9XeyjGgHgZlDGLWClvj
	 jNF2PIZEryPcsfGh+UfJGsT6X2PaRwLkrNT0J1mkOKGKos6ABLGM2Y9KLFwV2Y2mHNTSm
	 P7rdrOW4CbN5AcRdEIKh9j3rvecqNNT0efPATobgitlZXtd/OGtJ+RKKtDRC284JJhRU6
	 C8T2AMKDegZzL27D6Ud3Y3zIy5WDVVgbAgBSeiDEj7Xsr3AgLcSuKhZoutC815gQKgMso
	 NL1FYvMOrk14TfE38zBEhByExcpd6fdzX0rXAu8bhoRV/CKH1Qn7dhDUhS2u3qSZwpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 902AF1F00936;
	Mon,  7 Dec 2026 13:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649532;
	bh=XWFJzyRR2Q7+XyvZaAdtG08dACxe+/gA2DOY1Vi2LT4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hpXxq9Na12bUiJDCS1ej4REpIygUe1Ht4L+z2Te/fsWkdYjGypBaelSvpmsWfTKlF
	 xhtGJv63pYbheaI+rAVmhoudmTjz3gtZrAKiIuMzqCbyJpJn1stTtq1arPcJmErGql
	 h4zVI23mNxLdhm2rkepcUFo6QQU2u/sFwgLeyDxIUiues12us1GE51H+uQ4+CTFfVS
	 hhgYwsFsfQMrngyXhRkvtkeYY4lb0ZviNVWJYsi3Gf4WeX7dwbeCPnt6h9eY6me+sQ
	 AYgoGT2t/uA8exwYa8SkeHIGYD3FNHSsyxuIJhymbJB3hL3A/zFmWOsRzksZBMv7Ga
	 Lz+SH3jen9jIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2203950D1F;
	Mon,  7 Dec 2026 13:18:51 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: add SLIMbus and ADSP APR
 audio support
Date: Mon, 07 Dec 2026 14:18:48 +0100
Message-Id: <20261207-sc8180x-audio-dts-v2-0-76fa3de4de5c@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6DIBAFf8VwLg0QUeyp/9F4UFh0myoNq8bG+
 O9Fe+9xknnzNkYQEYjdso1FWJAwjAnUJWO2b8YOOLrETAlVSCVKTtZII1bezA4DdxPxwpVt5Y3
 WlcxZ2r0jeFzP5qP+Mc3tE+x0hA6jR5pC/Jynizy8f/1FcsGtd15oYwvQ+b0bGnxdbRhYve/7F
 3DWG3TEAAAA
X-Change-ID: 20261207-sc8180x-audio-dts-6d7b9f855914
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-sound@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796649530; l=1414;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=72B9Tuh7bcotBfXeIILov7HqlzneWTtSkTe/B8WpjNw=;
 b=m1BUEC9KQnCxiZe/ku7dDZ85MnPNtbej8iUr8Ybmre1RL0ZkK6bzTkJRZVSccbGghMT2wHW6H
 Y7mJC52hg8bDA1EThPL7WDDBItRuDPbSLJYe9M3kyNINFttRgJC845H
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

Add the missing SoC-level audio nodes to sc8180x.dtsi:

1. The LPASS SLIMbus NGD v2.1.0 controller (0x171c0000) and its
   remotely controlled BAM DMA controller (0x17184000), disabled by
   default for board-level opt-in.
2. The APR v2 audio service hierarchy (q6core, q6afe, q6asm, and q6adm)
   under the ADSP GLINK edge, including the SC8180X Q6ASM SMMU stream ID
   (0x1b21) and audio_pd protection domain.

Verified on a Microsoft Surface Pro X SQ2 (SC8180X) with WCD9341 over
SLIMbus and stereo WSA8815 amplifiers over SoundWire.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v2:
- Use SMMU SID mask 0x8 on slimbam and slim (Konrad Dybcio).
- Set slimbam num-channels to 23 (reg size 0x2a000, qcom,num-ees = 4)
  matching the SC8180X ADSP bam_sec_config pipe allocation
  (0x0003ffe7 | 0x007c0018 = 0x007fffff).
- Link to v1: https://patch.msgid.link/20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com

---
Robert Ijtsma (2):
      arm64: dts: qcom: sc8180x: add SLIMbus controller and BAM DMA nodes
      arm64: dts: qcom: sc8180x: add ADSP APR audio services

 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 87 +++++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
---
base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
change-id: 20261207-sc8180x-audio-dts-6d7b9f855914

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


