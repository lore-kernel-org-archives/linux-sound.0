Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824979;
	b=kscY9WK6iwiuJ57gVJYr7OfbBSpe+sKXOzNikg24Ptw63y3RgCVUwNUqQ9nOFtOQiYsL
	 kE4crFFOcILNZ2D3PUue0QD+3DH/e5s2Rx8u0tX1qSRk/xOVyMXZBs56KmSfn61wpQjIl
	 XmKDxvHlqaQvpGwhRO+nByG5vJrAbGYd5P3B6fLw4OzvzzZoSr+Iizg16sdSlcWoU73UP
	 3eKiqVvt719LGiNWT7qbr0nOmL4PKM0uCqMhq6dtUzE0ReNa53Znj1u+JMXROxonmm9Cq
	 v/29gH/akSH7hVrhPFBe9BQ1RU4pXQQz6UPcr0fzYgsreb1YgBnkxxQHSAlDSS6e6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UohiBPl72d5kva9aUvCqYfVEONkg1Ab25gkEcztDDPg=;
	b=Cr+3pKTq2Njyn9+qljDSSjeCrMsTsk+EGOhzGm7LXELNSQvUonjLP1fdYqw3SfJQY2O6
	 iMMvhhCrtPi/ncdQjFD8CgE3zVmPVQAIyw4Ct2sKDs3IqNgLAs3gCC6boOrEifftCP1cp
	 u/q9iB645YNP1Qz89yvx5MTtp5TprnDjdtwNLev7BDWptlESsyXikbfidx56NGRv3bEnU
	 vx5RvHBzMLdS4Nn1JJgfv6JmNEYhGJJ3+gkvw+mFXt1iLxqKUebSpyV/9/S6D2tY1Ytp9
	 o0Gu72xCvlF93i4MAW+UfI2Gt7DG1vqID0p38iRAgryuZHqKlZWdoVaT45tz/lNTcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BD/OS8gK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DCB606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 14:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BD/OS8gK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DC01F00A06;
	Wed,  9 Dec 2026 14:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824979;
	bh=UohiBPl72d5kva9aUvCqYfVEONkg1Ab25gkEcztDDPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BD/OS8gKr8ooLiljo6Hqodod0YnWOIzk1AwNxzfONoZJ7NvtkJnk4zgKQ1kXc/+yX
	 Nyc8V/AcvM4mb04uwy5mYhIwuiyjuLZ6jjQFpsTQqszb7W6IRzS56ZE4q2vAwFkOAa
	 iV516e6sH7/0a4Sheps0EEbXzr/wRJOD5kJ41Z3EixB24al1y/sFX16JTN1yR8Ad3y
	 75+ho1QEOW7lqiDiHBB4TCPHDd4l4jCDJTmImwQf4IuY2vOCPPLAYJtGwG8M5KQ5vO
	 o6uRlSKA68o5NQXZqmUhHTjUfcU+hv/wV/SpoyNwh4JBGY05gOrmKLd8UMarumg4hQ
	 vZB0Xq0VZhHqg==
Message-ID: <sashiko-outbox-258872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ASoC: codecs: nau8310: implement return value in
 nau8310_dsp_fw_load()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manuel Ebner" <manuelebnerli@mailbox.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209134109.2381324-2-manuelebnerli@mailbox.org>
References: <20261209134109.2381324-2-manuelebnerli@mailbox.org>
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
Date: Wed, 09 Dec 2026 14:02:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: nau8310: early returns in nau8310_dsp_fw_load() leave
  load_fw_done stale
- [Low] ASoC: nau8310: missing Fixes trailer for nau8310_dsp_fw_load()
  bug fix
--

commit 38f0544d11acfa4c70d16be48b975cf4a7756cae
Author: Manuel Ebner <manuelebnerli@mailbox.org>

> ASoC: codecs: nau8310: implement return value in nau8310_dsp_fw_load()
>
> Relay return value of snd_soc_component_set_sysclk() and
> regmap_update_bits(). Reported by coccicheck.
>
> CC: Neo Chang <YLCHANG2@nuvoton.com>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>

[Severity: Low]
This fixes ignored error returns in nau8310_dsp_fw_load().  Should this
include:

  Fixes: 8aaede9ea8ac ("ASoC: codecs: nau8310: Add support for NAU83G10 amp=
lifier")

> diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
> index 257b538f6b145..1d69a9b3dac9b 100644
> --- a/sound/soc/codecs/nau8310.c
> +++ b/sound/soc/codecs/nau8310.c
> @@ -1314,11 +1314,15 @@ static int nau8310_dsp_fw_load(struct nau8310 *na=
u8310)
>  	int ret =3D 0;
>  	struct snd_soc_component *cp =3D snd_soc_dapm_to_component(nau8310->dap=
m);
> =20
> -	snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
> +	ret =3D snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
>  		SND_SOC_CLOCK_IN);
> +	if (ret)
> +		return ret;
> =20
> -	regmap_update_bits(nau8310->regmap, NAU8310_R68_ANALOG_CONTROL_7,
> +	ret =3D regmap_update_bits(nau8310->regmap, NAU8310_R68_ANALOG_CONTROL_=
7,
>  		NAU8310_MU_HALF_RANGE_EN, NAU8310_MU_HALF_RANGE_EN);
> +	if (ret)
> +		return ret;
> =20
>  	nau8310->load_fw_done =3D false;
>  	schedule_work(&nau8310->load_fw_work);

[Severity: Medium]
Can these early returns leave nau8310->load_fw_done stale as true after a
failed resume?

During resume, nau8310_resume() calls nau8310_dsp_fw_load() while
load_fw_done is still true from before suspend.  If userspace configured a
256x DAC oversampling rate prior to suspend, snd_soc_component_set_sysclk()
fails with -EINVAL in nau8310_clock_config().

snd_soc_component_resume() logs the error from nau8310_resume() and still
clears component->suspended, leaving the codec active with load_fw_done
true.  That bypasses the -EBUSY guards in nau8310_startup() and
nau8310_dsp_snd_soc_dapm_put(), letting audio use an uninitialized DSP.

If regmap_update_bits() fails, the early return also leaves the DSP
unstalled and the internal oscillator selected.  Clearing
nau8310->load_fw_done before these calls and handling DSP stall and
oscillator cleanup on failure would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209134109.2381=
324-2-manuelebnerli@mailbox.org?part=3D1
