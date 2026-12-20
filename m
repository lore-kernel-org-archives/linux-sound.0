Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736473;
	b=LWhqPPPCMBJrco3zqPCi4wpxT7imkm/TsT5pLo7mgIRYQCAqtAOJaE6FzWNuvJeEs1g6
	 P5ly1XRk2ypTC7Hdfd4+V++8xDPvikfjGd2LUWCT2yCnRQrqm9DdgOOJjtskwiXkh3Icg
	 kEfy9jPazOSrzuNTmgmWUYXWr4GDj1vv1QvH3dfnWfOWKZWnkeLw1235bb7GZzqabWgbU
	 mfx9RaGvw+nlISGaHJibyBx1NdvMcra26dQYcr4Bu3XtT9FWYfowZptwn7Lhh6yFhXzO6
	 0SmaDErAbftBAuzxYXkk38H8DBuq/r1N9Sv7VQj2ui45r+2RuXcUB8n6bT5OJAubvDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4zlXzScUvPoJTy9wY+P2/k+yQKfIT10a8EHn4k2AFMU=;
	b=y8JFLhGnj2neZ0Z75u4gF/SIjX3i+KbIDqh1CGvFX55seCngDJutMXEqDpVnQZ9IXISv
	 ZX1teP3IH4/8X/XDpbVNpkqHhg1Z5UahdGxZ9+x6XNrL0iMm6Cl13Jt/KqILn04ykqJG0
	 JiBkAQlNQnDJ86VMqIX5mMZS2DL5jwABxaFNDpT8TPnZx8GVlW6g+0iPQPg1AAwp5AU1M
	 Ck8qjTxh0SmQeg+NnAbqzrFHQN1Vmtu4g5dz32l/V9IhrGAYcd8im2/qVCW4vDzBTSsdT
	 cGbsft2JxIfjygiHtf4h6OJE7SaPlGIAe079CWhliw41FNf2qJ1Hq9pGTwcsZ5xafJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjhaHa3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2701B606A31A;
	Sun, 20 Dec 2026 03:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjhaHa3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21251F000D9;
	Sun, 20 Dec 2026 03:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797736472;
	bh=4zlXzScUvPoJTy9wY+P2/k+yQKfIT10a8EHn4k2AFMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UjhaHa3eHFzMfM5RKwfbXZl1ZJIbP0HpAK/q8lo3PRaHW95gFowaPvJdrDpYSp/XH
	 j79Dk0vQPLNKUOOXrvxMp87YlapazbfAGydseMEMCD/uSYDLbH0CTm3N3Vu6VXjNvS
	 gpCD0U69NR6X9CN+0p/qTs7OMOn7/dJjcZu6i7icti2HeE+VOePTBTEp6d+cnB2InF
	 ZOw2dzBNFx/bGhkH3PB0n3hCjowqfxSMdxlGdxe/KN2kCzL1MXaRaTf202lJxzI/lb
	 z5jb1JdeIu3FhzsTBRekj6y5uYtmEW9airlbcNJhiw/L8CDJ/bM6G8uipvMLUPKqqc
	 ZsJzKwnoWrKfA==
Message-ID: <sashiko-outbox-280074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/11] ASoC: codecs: aw88461: give the volume control
 a TLV and the usual name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220030550.1032198-7-xiaqinghuan@mail.ustc.edu.cn>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261220030550.1032198-7-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Sun, 20 Dec 2026 03:14:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: codecs: aw88461: missing Fixes trailer for volume control
  fix
--

commit c86e23d6c57d5ec277d6e01a23c0ed217df418ce
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> ASoC: codecs: aw88461: give the volume control a TLV and the usual name
>
> The control was an untyped 0-1023 range named "Playback Volume", and the
> written attenuation was the profile level plus the inverse of the control
> value, so every value below the profile level mapped to mute and the dB
> mapping was shifted by that level.  Once the driver is in a release that
> range and name are userspace ABI.
>
> Follow the AW88261: name it "PCM Playback Volume", describe the linear
> 1023-step attenuation of SYSCTRL2.VOL with DECLARE_TLV_DB_MINMAX(-9623, 0)
> and drop the profile offset from the written value.  The control starts at
> the profile level so that the initial level does not change.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

[Severity: Low]
This looks like a bug fix for the AW88461 volume control and its shifted
profile-offset attenuation.  Should this include:

  Fixes: e316e097ee60 ("ASoC: codecs: aw88461: add the Awinic AW88461 speak=
er amplifier driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220030550.1032=
198-1-xiaqinghuan@mail.ustc.edu.cn?part=3D6
