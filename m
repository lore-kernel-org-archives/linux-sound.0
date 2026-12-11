Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007286;
	b=ISbHOcMFmt8PZiPAqpgiApgJjvOgOnos+75BedowPhSBXL/Qo0H2BAPcDYDxluehEsoI
	 wmqbEeDuMyiTvHCBmiIMzlfX/qgiVw+Tre1Dk/ftjrpsE3ad3x1dBzai6zhYdI+UrP73L
	 NvHU78sgFEUjV6XSM6v8WYCiBkaDzO9liQhJcTc7Pz8yq+B8587UKxh7St1r2kthwKLOK
	 LwXJW940icKwNdNtBVdhJoZRia5+FF9H8CV9rtqgvYEEkDzNHV6Lzf2dwToU6gWatzwIh
	 5+Va6rtduXV0I4jHumifbS9FEdlqos5g7Zrt1LHvV4SD0SWWXeTK7xqleqor54cLwoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RPxlToDZ5PWnktDeoCtdgEqSoY6ulxl8gXTka55PAPo=;
	b=LcPFRCsNZmLzu0XtoG3xJHjMbqdajefM98ogtJE8aADx4F2F2tbXjV76FqxH69+KZc4+
	 SXtkXOiP9Mk0YPgU4AZIq6VjIGci8D9CzKhfSb9WSjcUV8frB4+VVJuRML+ZbNNlNCg0I
	 eaak5MY0KibXfED9WqMi55sLpwmJsTwqz1KHGju5wxPhE5mkesJ3L4+DNkfI1zEEB4zaC
	 dm+X+/xkhL5uSTDy0e3HTPVC7orS2+ZTRsx2z2QTanDmfEHwANTThKaIyE+4XB5v8IwRF
	 MMcD+p12lm5njV9VZaJVKYL5RuSfAx0mfm9H3oqOldZx36UeDOVY+dekQuUh1VHB0+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdU+x4ZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE300606A329
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 16:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdU+x4ZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784581F01566;
	Fri, 11 Dec 2026 16:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007286;
	bh=RPxlToDZ5PWnktDeoCtdgEqSoY6ulxl8gXTka55PAPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MdU+x4ZYZSaMV3uOBU5uVIrJmnv1JCdNjME/BvzwPSkt6aUbC/RyiJ0aSfNkb11xC
	 3bchw1VbAOkokKfKHrfvQDa4v8y5MyZJvH8KaNGXwfmrNEwdPEqzWtVUoksYbhhvqP
	 QOW+so9D5qUleEF1s9i9IrCfm7PY9WBKc2tENvDN9b4SOpZ5YlI/hNjWSLpRFZkcIV
	 6pyUdMP7qt1XC2sZKiUKyltOaF89WmcMElVf/FhO9N4kR87QC2UJWzB/iRxwG0HSzB
	 BsBQHyZu10kLixXPVaD3C1w1dcG3otOr4pS1YsyzrvfZ3V4BcV7bc8lbJQ0vOX5IfI
	 JiJUSUSf/FNqw==
Message-ID: <sashiko-outbox-263990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add fixed input gain range for Audient
 iD14 MkII
Reply-To: sashiko-reviews@lists.linux.dev
To: "Etienne Robert" <etiennerobert33@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261211-id14-input-gain-v1-1-88049e593f6c@gmail.com>
References: <20261211-id14-input-gain-v1-1-88049e593f6c@gmail.com>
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
Date: Fri, 11 Dec 2026 16:41:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: usb-audio: missing mandatory Signed-off-by trailer in
  commit message
--

commit e86346470a49bf5dcc15713fb18917afaaa7b7d4
Author: Etienne Robert <etiennerobert33@gmail.com>

> ALSA: usb-audio: Add fixed input gain range for Audient iD14 MkII
>
> The Audient iD14 MkII (2708:0008) declares a UAC2 Input Gain control on
> feature unit 11 for its 10 input channels, but stalls every RANGE
> request for it, whatever the channel or wLength. The driver then logs
> "cannot get RANGE values for control 11 (id 11)" at probe and on
> every later mixer access ("cannot get min/max values" on 6.18), and
> leaves the control with the failsafe 0..1 range, which makes it
> useless.
>
> The control itself works: GET_CUR and SET_CUR are answered, the value
> survives re-enumeration, and it applies a digital gain to the input.
> Measured on the noise floor of an unused input, settings from -10 dB
> to +12 dB change the level by the set amount within 0.5 dB; above
> +12 dB the gain no longer tracks. Audient documents this as a digital
> boost of up to +10 dB in its own software.
>
> Add a quirk that supplies the range 0..+10 dB in 1 dB steps for this
> control instead of querying the device.
>
> Tested on 6.18.66 with an iD14 MkII: the error is gone, and setting the
> control to 5 and 10 with amixer raises the input level by 5.1 and
> 10.1 dB. On for-next the change is only compile-tested.
>
> The investigation, the raw USB measurements, the patch and this
> changelog were produced with Claude Code (Claude Opus 5.5), driven and
> reviewed by the submitter.

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by
Documentation/process/submitting-patches.rst to certify the Developer's
Certificate of Origin before a patch can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-id14-input=
-gain-v1-1-88049e593f6c@gmail.com?part=3D1
