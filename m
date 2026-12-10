Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919953;
	b=ZLA6SjJSyCjunzk9voB9teJ7h4uDtwTLXpp3z1vmKWZHujlL+aoLDruzTMybfFbeapfe
	 1/5TIwSKx6epGxXMkEEt16wNBlQlX70OJTjBaH//AHW0X7bO86IhCUDt8ZnNoDlzSlYy6
	 ahoqjQL+qXZ67n2m47fbL3qvtRE+2Moobd5zFfxYza2CIHjqWx+woQyYm6VyuMWU0fPCw
	 pmbiXDJBVa2U8yiFlqunggbvOl2xrbxQrVDKy0w9RokCUd72MDbgLAVKOPEVYhNo4yH69
	 0JpKn7amNj4Jsz/60smSuJQqNLpg5xVRqVjjhvLxeGKj86z2eOMS6xy5/0aAcl90Tkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xjOLscGCkTuysapbSf0RmSh+EgnTX4hA/9BvnpHRMco=;
	b=EenHUU97aAcdc+m2KeMYazhLOhPssLwYU5o9zS/D8C1fvnUF7bRquF+kMqoh7IuK9II/
	 hNsypvk+3vWMMPCt1lxRJ/s0VEnxnAUStw4qg8LGow1b+NskFN7JABKYv1azQnazV5O8k
	 uLLm0zUwd1KiVXjLU3ua7/h1ZUD2zf8j/DSjpfkhQsHvGAL1m8QUTJex6Rnt0qgMQkDr+
	 lJ/OqBSRUcVY9+LeOX07ZwSKToz9FZsknzdamuSsmbTJ6qSg2rr9woiGhVwjUSynwI5uT
	 FSCDVtcdJ7wQloFRmqTuS/FNFDpPI9Pr9fWNFI6A5IRzD1w23kVv5F1LH7Ie1XjK+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpYf6uqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0F2606A329;
	Thu, 10 Dec 2026 16:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpYf6uqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F7B1F0092B;
	Thu, 10 Dec 2026 16:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919952;
	bh=xjOLscGCkTuysapbSf0RmSh+EgnTX4hA/9BvnpHRMco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FpYf6uqWcnbkjab26Rw+jptC2nqFTeLRxJ3jRyXtkbA2e/JxN9Dckcp1xqCykZZaH
	 B7IkdXBEM+WzR8suq9VPnOkmEa09b9mFiDAh6srwbbST5HP02rcQkkQ9atn68DrD8A
	 D1UP8OYFSRotzlmLuGJWVslRHJRnYXGKoWGiKCSh66r8gxXKQ4+3Uy+XRz6HgVVC5e
	 hI8y/Zi76gtBskERyb0MTDr09vxqfdyRiGl8aHwbc09b88TxNb4aPjgAO0eZEZFt3N
	 LWtSdyhjEGYdqHhhTPN/cx6f1LRBllGlm3FUZlvY1tYb7+L731Q5sa33WGo0vPy6+w
	 MrR+xgY2AUyNQ==
Message-ID: <sashiko-outbox-261600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: qrb2210-arduino-imola: add DP
 audio playback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Riccardo Mereu" <r.mereu.kernel@arduino.cc>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:25:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: decimal unit address dai@18 mismatches
  SECONDARY_MI2S_RX
--

commit 952908ef9b4327fe57437c9caebf4241e140bbbc
Author: Riccardo Mereu <r.mereu@arduino.cc>

arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback

This commit adds DisplayPort audio playback over the ANX7625 bridge on the
Arduino UNO Q by configuring the Secondary MI2S interface, LPI I2S2 pins,
and a MultiMedia4 frontend link, and enables DTB symbols for overlays.

> diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/ar=
m64/boot/dts/qcom/qrb2210-arduino-imola.dts
> index cc0afb63bb6dd..518e21323e1dd 100644
> --- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
> +++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts

[ ... ]

> @@ -340,6 +368,21 @@ &pm4125_vbus {
>  	status =3D "okay";
>  };
> =20
> +/* Secondary MI2S uses SD0 for audio on the ANX7625 DP bridge */
> +&q6afedai {
> +	dai@18 {
> +		reg =3D <SECONDARY_MI2S_RX>;
> +		qcom,sd-lines =3D <0>;
> +	};
> +};

[Severity: Low]
Should this node be named dai@12 instead of dai@18?

SECONDARY_MI2S_RX is decimal 18 (0x12) in
include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h, while Devicetree unit
addresses are lowercase hexadecimal.  Using dai@18 (0x18, decimal 24)
mismatches the reg value and would collide if PRIMARY_TDM_RX_0 were also
added under &q6afedai.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210161459.6420=
00-1-r.mereu.kernel@arduino.cc?part=3D3
