Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506666;
	b=SY2vud0EaeSpoB14vV2EWxmzFlmArUdZhkPvoxO2x4NzlkAfCp/G9ILEKJ1vKrl/XCBN
	 DYV26PPEY1SymO7WnsADlCj5Snvox+z6GRA8fIHXqW8SujbjcrJifjhH0zloDEzhjmkuY
	 LpXvvco/VGk7Hi3/LDBsS+NGCd+4SsKvNu3GiV0AmSX/lOI07d2/eV9+5t1p25PNCCHby
	 Uq/taxStUnOo19BnU5pRPiWkvfgmnZsDtaxKYiZLrEolTrjo3aZXE+66fXq/Zw33CT1NT
	 F4EGFqu0syAA3xasdZRHwZwuzpx54EpqAFeftutEmerHdqZbSF3zZYspPyb5fEB7BDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gGn/+T/p6Sc8FW3SyjxlII7O5r/oENe0jcJbNPOimRM=;
	b=pO1OmGXQHliZNGsf8eqouiQqSnnTgz7YK9yF/aRFzpaqoFg2WdwDtwgDukCpid4kCsNH
	 lXWDdcQrJ4O2Wz7zut3xOKWhlMHTuPEYCmi14c2UTBWZjipjGGILaHB6Y7sdNKxQr2GoX
	 uWI7WCUMPHaLo+wNJlDzdYhTUPBv0O9ov7WOa+VqYCHAIkj3Vn/rVCZg6ejDzv29nQo0f
	 X3KzajEOGcZnBMQv/OJ09JRF7rqduN+znXRCUCjNVh2osBRNBnfYhgoD/L6bgGX0j+6jD
	 DQ8Yc2ebrOcHdnbsZ3XWpyouCcqyySnqo2THmwDMqHqCo0tZGOvjstBFujhvlLQ2uPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4X0Hxy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8226F606A32C
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 11:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4X0Hxy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070A41F01564;
	Thu, 17 Dec 2026 11:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506666;
	bh=gGn/+T/p6Sc8FW3SyjxlII7O5r/oENe0jcJbNPOimRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fu4X0HxyJPOAAwcVn53wwYE/Jm6k844gNw7qrQLVol7liGOgLGA8eDbnPtpulV8nm
	 ezfzGjadiGyJVNneYb9py+/3txcx9Mjn5sECQXgyqE5eHltyYekp3Ex7F6tDXsiqB/
	 A6APxBdMEpyvk+zyER9lp9IJAAaejSckvFBysY98ObuNV1CqdqWqKEIExn/S4kCp4W
	 ZNI13cIYE2zML+mAjlQJplviayGHF7HIRLXeQy+4nojbtAS/sV2BxXrDSFxExLanbr
	 4XT00dvCStWm302dZFKlxv+MtamXW2ckvRgGgC6J+cLApWXjNKl1P8lBnqY0BQnPDw
	 yUXLrpj5PX5vg==
Message-ID: <sashiko-outbox-275130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 17/23] soundwire: amd: propagate
 amd_init_sdw_manager() error on resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vijendar Mukunda" <Vijendar.Mukunda@amd.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261217110108.3531886-18-Vijendar.Mukunda@amd.com>
References: <20261217110108.3531886-1-Vijendar.Mukunda@amd.com>
 <20261217110108.3531886-18-Vijendar.Mukunda@amd.com>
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
Date: Thu, 17 Dec 2026 11:24:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soundwire: amd: missing unwind on amd_init_sdw_manager()
  failure in resume
--

commit 45738bbdc1727e3977c6bea616a5eda2b57ad56b
Author: Vijendar Mukunda <Vijendar.Mukunda@amd.com>

soundwire: amd: propagate amd_init_sdw_manager() error on resume

This commit checks the return value of amd_init_sdw_manager() in
amd_resume_runtime() and returns early on failure instead of proceeding to
enable interrupts and the manager.

> diff --git a/drivers/soundwire/amd_manager.c b/drivers/soundwire/amd_mana=
ger.c
> index f2f5eb440c0d0..4cba7a27585ed 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -1616,7 +1616,9 @@ static int __maybe_unused amd_resume_runtime(struct=
 device *dev)
>  		ret =3D amd_sdw_clk_init_ctrl(amd_manager);
>  		if (ret)
>  			return ret;
> -		amd_init_sdw_manager(amd_manager);
> +		ret =3D amd_init_sdw_manager(amd_manager);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Does this early return leave ACP_SW_EN enabled, bus reset asserted, and the
pads actively driven when amd_init_sdw_manager() times out?

Earlier in AMD_SDW_POWER_OFF_MODE resume, amd_sdw_pad_ctrl() or
amd_sdw_oe_ctrl() enables the pads.  amd_init_sdw_manager() then enables
ACP_SW_EN before requesting a bus reset, so a timeout on
ACP_SW_BUS_RESET_CTRL returns -ETIMEDOUT with both still active.

Unlike startup failures, runtime resume has no caller-side teardown, so the
hardware stays enabled and in reset while the PM core keeps the device
suspended in D3.  Clearing reset, disabling ACP_SW_EN, and unwinding the pa=
ds
before returning would leave the manager in a clean suspended state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217110108.3531=
886-1-Vijendar.Mukunda@amd.com?part=3D17
