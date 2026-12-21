Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797832002;
	b=LDjSkodrUQEHU5yfEOTIPTjKRbvhTYdlpx8fVnFsb2PS9U5AI+Bon2DG5IZdufRXQGXI
	 BXyIMkDRCZYvXmi0Osbg+V1o1lhphFmPlSFl6/CX44Eq0hBSrzLa/09pk++nilHEUu4Rr
	 mdpbEmVHlP0ZSlUDyiIuuJadt5FyV/2dRHMPEj7JTbXrBUA27ZyaSZpwQ1PZZYQtj+Blz
	 6FezTUQZ5BS+QuO79jf2xqT8o8tOKWLUdZmO+EoJHKiz+UV4of1m/2/IY9WehybPpdb8T
	 v8tZDgXbop4G5rMT4dDTpOSEBEGMD4ynmJ/DcmmBf6EYjKvwZwUM3CAiMuu13ECPZgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
	b=FmqiVGPOv6USN7AJzUOE9jVrVcxJ2T3S2eWelOZqqIHMUZztdP4I/JLUW7/StUbtaIGR
	 oDsCU+XYk6P7sQ7RrugvoP9rCbnK20bY0c6WEXWO6smERQNRStwRUKwMNgOfeKMUKFVc/
	 G6IYaqW28RPko8dAfCIk7RNFhTyI799JFnN2Zelvu64h6I5krmoh7oJ7wVq7je2uLsZvw
	 K1zBZl+IRaT8JeE3Mcq9Wt0ke3bKArbe5msMj0nf/B7uel9qkey/YPGodq+M7qi1lqpkV
	 lUUVhZNa2+P55Sm12DLoXwsqqyIyPe7j1mI6KJUvJR7XuWnn27QN+acjsG6ePMDX2Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MZtFrLv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BE5606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 05:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MZtFrLv
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f720af013eso4148285ad.2
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 21:46:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832001; cv=none;
        d=google.com; s=arc-20260327;
        b=rPCE0NEUPw3UzaxnCoUxGmSnhEVSziHuY9l+/mGH1yFzF6mxlK3J2p1DU9qkOsRbRj
         CCFXyFCZMbUCA9nOARtJXUVdHRmW/Q6V3gxTn1ysZcJ0Ylz9i0+jjOjb3IaflNKBwQHy
         fa6iD7Y6OHrEOPfXTW0iq9Z9K5DTYl76HfQKxpkAA10eD+CBxG+7wNr44PzxPIF1cuQp
         qORp6B9JnP5kkvH0es0scn2R13yjrPwOLB8MLFDZdvd14TebDZeq7IBfiz/oRhn1VsYz
         QBFuT0yvvQ8PHqcIsBzztoNALG35T8EcjK3T8XZK8GgpNe8VESPwoO+3tfEmv/A8giUg
         ksaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
        fh=rGb80E41DqiNIRSfYsYTtKDbsL+vWs4ADMa2Q4PMVPY=;
        b=LFOEL37T+R96l5mG3nLwo24pw2jvCIgEVMP8MGIR+qsNeYmRfUZcriZQFEIBzDD8/n
         24vvRpXraCKj5b/JV7j39hQkSmqpH8djH+BKCJBbvZPirCukNiW79NjCV2jA0BHNpYrW
         aClzqZHWRZWSE8MzFPODebmL6xiyzhfbCJj4Y9jmqIsWpH1WqjnKSZOKpFEsnrAvc3Sd
         beDrInCWn9xQH59XaOd8Yq6NTWZk+WTuXoll+J0zULtyzCJD2zGxXjSZpyHfI6YOoSSi
         ZOo+bJGSEQwQYjRvqu0QnCppHwkl+A/gM2ho624OFT7Hnkwzhn9/MqI8A2hbQTBbtloA
         9aCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832001; x=1798436801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
        b=0MZtFrLvU3/VgYCZAKHOvuAAGwkb+tDzC7lbGbyKMmHVDIBm7rKjtxyZhuc8SP5I/z
         ist3Ig1weHDKxXUCLlbBvhADPyP8mS+fsauNqdHm/Rm5KzN5V0/KUwhvq0leE/pwS69f
         OZERXXadQXF/PocliG8bkFPbam8O67JwfECRqqzsODKOBUl0VSOeKr9+rBCvLxOIBOSk
         XQYME0a6ZxN1g9uYtAQMY7CRuthMFdY1cePKrd7NEJ39I0XgMIKKC/qrnFdcdvoP+Sfw
         9uHgUoy1etjfz66bKkfNECJwni02iaFN8+jKsxuS47n2qksXZjgnxam5m5bDNtvufQLM
         7z+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832001; x=1798436801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5P76ZWR2DR2CoJw8ScFkxQgMXGSzwKcsN+xqVnV65Pg=;
        b=H96nw5w7dzOoFriDYJrEZhkMfJv3VWmBE9FO9Z98T4lKuCZEmneG6thMpl7NqehKtT
         mS73Ll14c/+Ss2YugqE+GYF3twaseAGdTzYtU1A0/jT35HsmXkKP6NYa+55KWyQyrrhk
         OyXzPeAjyTskszLVv6/mP4fqbzCZK4OT0HDraKf6ZF+dE4CKQoRtHySrApoM6TNSvbx0
         0pnBxGE+OMfFbjDITctz827Eymq95EiHX8l5mPQjTMvg2VJ7Oc7nvsRQoodDhPQSe0dY
         /0qhfOuTzC3BjXuGh4H1LqxSsy5yhzHnTZMWx+4ll66SbcZcuf5KXxuPptgtFzCbXnTD
         0q5Q==
X-Forwarded-Encrypted: i=1; AL+hErEHbyXwUFqtZbi2vD50238paeCUCabniHLtooWmxQmamCLneBFfqXosiIHsrl4TBR4DgkYq7KYmI6MRUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uELA6eQQAbaajbrbqIHUk0/Pa34qBYyEUp6PJyHkGITUu+q3sJd
	uLXI5XFUeEbtgX6jVG4y+xlI2Gf30pxyopMicG7u/bCjR/vDi9yA/KkNFMx/v6kcdyE9GdPE9+n
	5PbBing8tR45RBCy/lvlTF/QuOq3+CNI=
X-Gm-Gg: AZFdTZdKAvPbWVFD5f/DTNYT3rsLDrhkixnYv0aXVa/NOTa+Di1kFoQvoKkNSgD/1RZ
	BQJOORTRqMsvnOD9YdHGFtAi8k2GxtfF7LRNY+91hMiHkUJ7/y7er1ARDCHgDO5LgkzEhOAetpc
	a4F5cuyHF0rh4x5gihoOEXckL5FmYtgElzXRNSUk3SUIpaX7oeJE7RS/vpRpHKfjztKnz7XUtQv
	8fICGdMcyTIDA0xSbMDCCT4lzeEWYeAu34/4+DXVNoFrFl8EaAT03hkKsRAfyC9y5H8hmJ5UWr2
	VKlPYW9flYcuRAhz6HWYXdiA+OJcgzR0bFVj5JLL1dEVIId/kYfi08pGwv2S1gn/PELN55tUFpD
	kJZmgFIoLcS+3E2qRsJAjr/JV3qb3K3g+7mmMt9u/Ik9+YquaQoPEwLpf2w==
X-Received: by 2002:a17:903:1b67:b0:2f5:5ae0:e98b with SMTP id
 d9443c01a7336-2f58cfc673bmr42599645ad.58.1797832001487; Sun, 20 Dec 2026
 21:46:41 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
In-Reply-To: <20261218103217.3394647-1-shengjiu.wang@oss.nxp.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Mon, 21 Dec 2026 13:46:19 +0800
X-Gm-Features: Aa3M54q4DxLNdqzQwK7sy7zdq54buXdfGoARDLVFVz9OMbFddrPHPzkZzhqmMUs
Message-ID: <CAA+D8AO5i0GGOLHu+zYHSGxGSACY9Ug51Ko7MUsYyF_+eTzdiQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl-asoc-card: Exclude S20_3LE for S/PDIF
To: shengjiu.wang@oss.nxp.com
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Shengjiu Wang <shengjiu.wang@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:32=E2=80=AFPM <shengjiu.wang@oss.nxp.com> wrote:
>
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
>
> SDMA advertises three-byte transfers because scripts such as
> mcu_2_app and mcu_2_shp support them. The mcu_2_spdif transmit
> script rejects the three-byte descriptor command used for S20_3LE,
> so playback can underrun and trigger cyclic DMA channel restarts.
>
> Exclude S20_3LE during PCM format negotiation for S/PDIF cards.
> This does not affect eDMA-backed S/PDIF, whose CPU DAI already
> limits playback to S24_LE. The eDMA driver does not advertise
> three-byte transfer widths.

I'd like to drop this patch. According to Sashiko's comments the better
place should be in the sdma driver. will send another commit for that.

Best regards
Shengjiu Wang
>
> Fixes: fa7d8ea56c58 ("ASoC: fsl-asoc-card: exclude S20_3LE format for WM8=
960/WM8962 + SAI")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
> ---
>  sound/soc/fsl/fsl-asoc-card.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/sound/soc/fsl/fsl-asoc-card.c b/sound/soc/fsl/fsl-asoc-card.=
c
> index e0153dbc0b17..93f8f7c49688 100644
> --- a/sound/soc/fsl/fsl-asoc-card.c
> +++ b/sound/soc/fsl/fsl-asoc-card.c
> @@ -598,6 +598,8 @@ static int fsl_asoc_card_spdif_init(struct device_nod=
e *codec_np[],
>                 return -EINVAL;
>         }
>
> +       priv->exclude_format =3D priv->pdata->exclude_format;
> +
>         priv->dai_link[0].playback_only =3D true;
>         priv->dai_link[0].capture_only =3D true;
>
> @@ -853,6 +855,7 @@ static const struct fsl_asoc_card_pdata fsl_asoc_wm89=
04_pdata =3D {
>  static const struct fsl_asoc_card_pdata fsl_asoc_spdif_pdata =3D {
>         .codec_dai_name =3D "spdif",
>         .dai_fmt        =3D DAI_FMT_BASE,
> +       .exclude_format =3D SNDRV_PCM_FMTBIT_S20_3LE,
>         .probe_init     =3D fsl_asoc_card_spdif_init,
>  };
>
> --
> 2.34.1
>
