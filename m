Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751080;
	b=peYsNydk6bf+XZpxVrNFrG9mbSgcidmtqo+hpbw0WoS99XqVgYQLpbsK9FZ7TusC3leJ
	 q7NMm+AwtjeiW5Rbal8mxMDqr7HDpitJigvIvkYsKTogy9wXHJN7vDfhqNqkfX+PFCqBk
	 pYIQd/Tigs4+1bVqUD04hbxQ/ge0sHlcTI+LX0WsXV1jUJBAKTuaDWR6LXVwHuEnqm0NG
	 nr6PMo9D01QLB0POzJlHSMag/UvBNXainAkogiwsdMAppWJyfMns2+14ryLkrknN+ytFs
	 r4tvfLIFbwxcUdLWeB+EndDvf1M5Ns1MMRkLFHwm0Fed3+egTFXD+EFN7i8QwZJiXIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p/Fk8hmixjzr5YD9aQ15pmsMEr1Fw5G4LMQPj3TGzhk=;
	b=w4nUR8u7ws6mxXmwOSM0qz8eL8dFAJpCxsBaH/FbgYzewPyVND6bofT/hg+v0katQGey
	 Qd1l4LpqhyIXlHEe8zyNrawPpiXPFAKzSBaIxlVoDNIZ+jydV859M2TMIFotHUeqZQ3PP
	 OHV7dM+fdzBdfBz/LoT9boa1R2O17xvpwIjOGSSzqSpQrAHB5MMiZHdJynooDtqDp54EP
	 TchxSz09IzZFsfS9/Zsjd5HAsxsU+8KoAs9Zy5qqHq+P0Dg9VQ4dxycg5FtOlTw2hYlHs
	 m/7LW6iwxNcr7nuaDnsVS+pVQ8biWZgAAhiZr8lTEOhjO7bf/kNl771NIY0O4wg/Lug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoqdVvXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A2F606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 17:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoqdVvXB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206D01F00936;
	Tue,  8 Dec 2026 17:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751080;
	bh=p/Fk8hmixjzr5YD9aQ15pmsMEr1Fw5G4LMQPj3TGzhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YoqdVvXBpUFbGFVsPHVc08CgbAfaLjcc1Bv7MdVAfc1L58CSEYRj1cVeqoB9VI8el
	 6CU0jFDP/DTzS33z6BtVfdqttIbHpdECwYRQDQRztWLcqZ6Tmd2n49HjcsjvGF4nHx
	 dIHiz0x8tF8BotopC7wxwPRhuCTaRgeBmcXjsZpKUqTmG+EfjVc4RsXFnXhU3sA7c/
	 9tLWXDGAryoPcZEddp9xRm8tDrZMBVhwSAt91TikMpH3bCus5wiX4VMV1i1+1nP1tU
	 whEoBbslHNwDPSm7h0WJIxsxZgOxz7R8gQT38iZ/MDgM1GmJ+Pueofg6++9sCu0p1Q
	 nBiRY59cDyyiQ==
Message-ID: <sashiko-outbox-257179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: codecs: nau8310: remove unused variable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manuel Ebner" <manuelebnerli@mailbox.org>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261208172350.2308855-2-manuelebnerli@mailbox.org>
References: <20261208172350.2308855-2-manuelebnerli@mailbox.org>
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
Date: Tue, 08 Dec 2026 17:31:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: nau8310: bare return in int nau8310_dsp_fw_load() breaks
  build
--

commit b664c2f2a8489af9fe55ebe21248814d2559a0df
Author: Manuel Ebner <manuelebnerli@mailbox.org>

ASoC: codecs: nau8310: remove unused variable

This commit removes the unused local variable ret from
nau8310_dsp_fw_load() and replaces "return ret;" with "return;".

> diff --git a/sound/soc/codecs/nau8310.c b/sound/soc/codecs/nau8310.c
> index 257b538f6b145..3351522dcf307 100644
> --- a/sound/soc/codecs/nau8310.c
> +++ b/sound/soc/codecs/nau8310.c
> @@ -1311,7 +1311,6 @@ void nau8310_software_reset(struct regmap *regmap)
> =20
>  static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
>  {
> -	int ret =3D 0;
>  	struct snd_soc_component *cp =3D snd_soc_dapm_to_component(nau8310->dap=
m);
> =20
>  	snd_soc_component_set_sysclk(cp, NAU8310_CLK_ID_INT, 0, 0,
> @@ -1323,7 +1322,7 @@ static int nau8310_dsp_fw_load(struct nau8310 *nau8=
310)
>  	nau8310->load_fw_done =3D false;
>  	schedule_work(&nau8310->load_fw_work);
> =20
> -	return ret;
> +	return;
>  }

[Severity: High]
Does this bare return break the build?  nau8310_dsp_fw_load() returns
int, so returning without a value fails compilation under
-Werror=3Dreturn-type.  Since nau8310_codec_probe() and nau8310_resume()
both check the return value, this should return 0 instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208172350.2308=
855-2-manuelebnerli@mailbox.org?part=3D1
