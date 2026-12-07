Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796632044;
	b=Mlln+TE8SSOUMje0RBIJ+tZJ4771zs2yXC/95m9BGqPS6Dj3EHdKY75LHKWQolXPwBi6
	 X1Fs5kdVuIxuDxFbqqvIa99hSbr3Xq/TP9597NK2SX9zVJRnc99wrwS9TPqjYdTR9GYQr
	 GKhq+eXGOoVb5T5Hlg14hqA3LIc/lKpmR+2kOMWdPV770CegFUiRG7EDh2xEzhfkqVCVw
	 j4q3mV5le1f6s+sCqsfQiP1Mqd1s+AfzTeqmjOS3uVkCbxIDGLgsmRAeNTwKmSzwqJcTJ
	 nEVe+kwp/nANeFLcwIbAqJozIJzSi7geId+mbn1NgYCa4aqo4DWSfrxJQLpvWAmsFSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632044;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fJfa218HVzefizajxZoZjGy9uqUbB0nIKUkS1ZBOkrI=;
	b=Qm5AXeYrfOMXNuyzAOHXgp2zlTtaXmxR2a94apcmCaGGrE9xNKEiKkAgbuHyKv9gwH1M
	 MFmDGUBNBJ/UWFKXHKs4icste0GjXSAtUUVsFX3yM1m98nZIfLzX5i3B6bYIjCmI/MB15
	 PWoq8XdoMoIfHJP0DYDg7rxJVbP8RxHIOuER91p77UAbcR7DjJQumVIqoREMLndwht43X
	 fKbUqxANETmHT8NMJwmjAMStGT1rqD3Cz8afWQE1Y7N78a0QqKwN7DWhZHoycRTkwdNsW
	 xTTxKTC3yD7OK7h14qlfYPx2qPjoDeNltAAOOfLSZYadMv0bAOCkKNmSyoo+hXaJuCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsKwejIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6EE606A31F;
	Mon,  7 Dec 2026 08:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KsKwejIE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796632043;
	b=hoYtJ49VvQ9tGtkBTMeMl+cLQ7t5xsVBlUkycriOYCNGnSDbqTdu1yXdnLkjTlp2Pq4n
	 IX1Jo7c/5+3TH/XgeRqlZf7bEXhqsX7SUABWEotI5K/rVXlmpCwgInhv4z2u1TnDPMJE2
	 biV4EqdVV8OOzhXSjPH4hLUk3y0l0J1wHMUHh9yyNRrkcyZNJWnq3ryF1yYBBkmxGFDZp
	 +FgbMBxPHK7JuuRIs5BhMLMWVxwUkPrx0ZFWI+o//abGCEyGe7OuG/Z2Q5ZoozmQacsE4
	 /tOeqxuOaDNCx6YDgXt0umyowxtf1Z3bCmkI1ZhCqptQPxqHFzGemo68q0BxkScSmag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796632043;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fJfa218HVzefizajxZoZjGy9uqUbB0nIKUkS1ZBOkrI=;
	b=HRXLvwQ56Bmcc3ToFHWbD7W3uZwl6IBUIzY2M75nyuiD2UtNfYYczFCuQvqMK9PkFLQ7
	 y/Qjm/FDJhMkubixt2IeDfl9O5g2B5b4+cLVi6mML+9z2upGgeN6qpRCmnrz1yJGYbswX
	 bYZdrqCRpAghq853CIaoHBTbhsZm1BRszmDXYQvsREh/24MQFubgEsgi5JQneAYcuBmNe
	 ByR3FuVzor/ruwa/pFZXOcCkYCAB8ugghpJVHNDrGqTW+syDEzcPViXa9imORRFmPCrlX
	 p9ymnoxT0wyA1LcNASaANvjSLJ9ZeyCOEmnvNY2lcdILhSh2a87t+zvTb7gLYcC+cBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23E201F00A10;
	Mon,  7 Dec 2026 08:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632043;
	bh=fJfa218HVzefizajxZoZjGy9uqUbB0nIKUkS1ZBOkrI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KsKwejIERhT90jAz3GCxvrsnayQdlQ6CQy0eyYKAq76CS0R6xvdvDFUT/0Wzivxlb
	 vPo+7b+N8dOcplNy8d9kmjo+VA60ew2mnr/iCYyck+MI3LDAqNOuZQY+XfzHzlsdMm
	 YBU0fQ+ZWExbSRBHgUH887SEYjORhPtg3Gi6U7L7NFOXPt3qVPOItwy6XG8xTr2jXH
	 t4Re9ZHJHWX337z4NqUZGDuJDC0EV9XEDWKRiGtZMSJ71QocZdmsqQ7AqdRXF54pC0
	 zW9zEig3xWaLzTQW93SIkWn0WEW3ZSbO+cdraDWrGXJFdbQ8I1GXvuAIFrPc98pMln
	 A0xr36i8aaYpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A342050BC6;
	Mon,  7 Dec 2026 08:27:22 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sc8180x: add SLIMbus and ADSP APR
 audio support
Date: Mon, 07 Dec 2026 09:27:19 +0100
Message-Id: <20261207-sc8180x-audio-dts-v1-0-cfdf058c6e54@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6DIBBA4auYWXcSIP5gr9K4EBjtdKENI8aEe
 HdpXX6L9zIIRSaBZ5Uh0s7C61KgHxX497jMhByKwSjTaqM6FG+1VQeOKfCKYRNsQ+f6yTZNr2s
 o3TfSxMf/+RpuS3If8ttvBOd5AaHmLhp1AAAA
X-Change-ID: 20261207-sc8180x-audio-dts-6d7b9f855914
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-sound@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796632041; l=1060;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=qzikAF5Yt6HE8ADD9cTpu7dhERozBmJj3gvlerAXvcE=;
 b=afLXUjRuxs0PbpaSUssUJrRtXpg5ZT6cp5diUbLBOR0QBFd5d+/QQ6tknjEdF+z0QfAlAc9Dk
 zCbujFUXXWqDXWffNIbx7pWNTr3qxvNZhYLrZZei3cvcs00SvAsAtns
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


