Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096116;
	b=IdxcrFQwHdbD7j7Dev62mavVkH7tdZZmNI9qujHI1npPBtR7IFXsIESRU0PHrYhSia7j
	 rVg5AYBninDWg4SNsp9D7sZJUpPw2prt7Mq813n/HsqLE0iO8AcH3uBouTB/D6iXARDRZ
	 bytxREhyzSWXaaAn9VuV4o40DK+r79QdMoxCmAyot6ffRArfhnA2yIutHZKKFLUbvGaeS
	 RwvlnUb1GZ2ms3bV+T/mqRfYmBquwE/vmBkGhda8DWw0PxYe+eiel9wFTqEXnq4nt3qZ/
	 r8nrNjZRD6IYDknJHhUwYXcrtxEnkp1Q2+STFZz1UHwhkxXBdntYBhzEYGuO7Bwvb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tEoZ5e3teMeQsWo7B4a6qHAfVsGXEfF/B3+vBAyOS8M=;
	b=umcaDH07Jbjpyup+myy+MfD6s0bDtzW7GuiPgjn8AwYhbktrBolELsdNwIYpjcxnpD+v
	 VHck8d+jP+B3X9cqRnAqXAbM/FDPtvnqjo+dHceekRyeaAiEZimOGv4uL41CntkB9+I54
	 zFtW51K832EbNDSpj3GirkSIubwyA/V6Tjl9PPt+6yLHGyVJm22YmoC3D6snMxPvAwjy9
	 /yWy+pvhAY6qZYleKsi1g8wahppPYWN4eOsDez+imoACdlbXaTNq9naxQGkgssUSbRZ7k
	 2cB1VBu53C9vTStzcalyL7qWQivRzM58uV2psiBIbSQI6ZqqmgIf/VE7/PZubb7uROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikwqKd0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D20606A31F;
	Thu, 24 Dec 2026 07:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikwqKd0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF911F000D9;
	Thu, 24 Dec 2026 07:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798096115;
	bh=tEoZ5e3teMeQsWo7B4a6qHAfVsGXEfF/B3+vBAyOS8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ikwqKd0JqSnEXedQQhFuqpcx+jOlCkh8RScDJjCKXftrXuoXD5KqTIh/cjrKozeXI
	 BII2Uh1jGlY6MRzz1k4oqp/tZlbfJyZLXdA8XEek040IRP/WCn6ZUMFr/2Qc0n8pIY
	 teWh+ic5pUNHqKplbB7/5PC/oDIHnKcKnAJUj7fFxa3n21wkFjnKjpoB+FXxVGCq+P
	 LCOdM1Xhs9G/tCTjmJHInp2ijNRNWJjwi9Va1IDUfQ/Ro5BpmYawEc2I+WYTduGZxU
	 Jg30ohr0Gg5py9iGlIfJ2NifzfWuWQcjZxS2js/VE8Gi0H0EQzC8iHRiHQtzpQFETZ
	 EY2odXbb7HU/w==
Message-ID: <sashiko-outbox-286971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: qcom,sm8250: Add Seca sound card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Hothi" <ravi.hothi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-seca-sndcard-v1-1-5591d3c2f757@oss.qualcomm.com>
References: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
 <20261224-seca-sndcard-v1-1-5591d3c2f757@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 07:08:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: sound: qcom,sm8250: missing qcom,nord-sndcard
  fallback for Seca
--

commit e117ae8fea36b054942f5edf2bb6a6328eba9898
Author: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

ASoC: dt-bindings: qcom,sm8250: Add Seca sound card

This commit adds the qcom,seca-sndcard compatible string to the Qualcomm
SM8250 sound card binding.

> diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/D=
ocumentation/devicetree/bindings/sound/qcom,sm8250.yaml
> index 2b8ee6220d232..e7dee87daf5fc 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> @@ -60,6 +60,7 @@ properties:
>            - qcom,sc8280xp-sndcard
>            - qcom,sdm660-sndcard
>            - qcom,sdm845-sndcard
> +          - qcom,seca-sndcard
>            - qcom,shikra-cqm-sndcard
>            - qcom,shikra-cqs-sndcard
>            - qcom,shikra-iqs-sndcard

[Severity: Low]
Should qcom,seca-sndcard declare qcom,nord-sndcard as a fallback compatible
under properties.compatible.oneOf instead of being added to the standalone
enum?

The commit message notes that Seca is a derivative of Nord with the same
audio configuration, and commit "ASoC: qcom: sc8280xp: Add Seca sound card
support" matches nord_priv_data apart from driver_name, just like the
qcom,sm8450-sndcard variants that use a two-element fallback entry here.

Keeping qcom,seca-sndcard standalone prevents devicetrees from declaring a
qcom,nord-sndcard fallback without failing dtbs_check and stops them from
binding via qcom,nord-sndcard on older kernels.  If qcom,nord-sndcard cannot
serve as a fallback, the commit message should explain why.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-seca-sndca=
rd-v1-0-5591d3c2f757@oss.qualcomm.com?part=3D1
