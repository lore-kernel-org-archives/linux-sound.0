Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796799528;
	b=dHGEcLaJt2RwAeXRINpZ2KiKzB61k9zxV0u0jsateckLAa969blevjplnw7T921CxtBM
	 sTktm6BsfQHC+gHfMt33KtjiaA0un4FS7E+UmkPMldUdl44Y2J8d4P5r31Ei0mx4G5Jgm
	 +0A4Ci+qQmjvP6n/04AKKE/Hr2AMg6PFzpzKCZrbT0S+Vtu9g2kLRxq4VNlDNlOgS4w6o
	 iXRm+RYRJMn+ZfxyEDiaPbCCPDECvQGuIQ0qj2eruD5te1XACrtTKzH6SqP98jnTSNAIL
	 06ntAYApofU+pIgs0SCG3RgUCw/iP95Y3KvPc3iv5PAfvITBdTYgo9uUxXG1/Ou7snA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
	b=GU0B2JRIvr7ArlCx1G4ZewKUxWG9H2bONYMc0lvo1nsfu94mzZmEMZQT9zdS09spH2tk
	 0tP+Fac8pQA6sXvXUEzDZ2Tz4XHpGEwIfnZrsExRuuBsU9YeyiGxpUWAwx3g3bwF8xNPe
	 y+R5oB+NKBA4qyRYO2B+9J5j/iuDI2wWzUYsj+J2FDt2OjfyQgSQIRe7ns1HlswIP4c6n
	 S4xCErrqVCCNnG6NGmIjrQcJS7xZ0PdnNIwERdrI44DoJOBimcYoLa/3IsTXAa5xXwopO
	 saAEuA0v6srBHOUCDKHi6sTwNUDAkC8QtvvAYbGt7i3lqJtIibVuAQSCtWivoYvCSTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5EVechl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB0C606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 06:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5EVechl
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so569851a91.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 22:58:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796799527; cv=none;
        d=google.com; s=arc-20260327;
        b=SuUW+kmr9pjTqDQhxgdZMia9gMtt1GppnqV9xsMm33qX6MrhYGbkjWE7/dPgxSq/w5
         W7grSOSSOxaTlqa9Pk5vSg9GiZS3p5w4HknjqZRHOyvR/X0PF3uYWcl9qsn9OOxEcJMq
         RtouUzLca1LhGI9z4BQUMK8bpxY66SVjtOCeQnZ03iVz/icnjlfv02MM/fFtXSxGxmSB
         WZhQnA+rKBlINUSkigKseLATpZDbBhFCwLQrJNHCY04ch6S9nA24N4YsxtPMyrZhe3DC
         NqA7WXq0jbzs2dyqwcmqClnwgJbdZn4d6Pe53m9cMW7UMR5/nv6DOHAkFRjRnvtrxWY1
         mxvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
        fh=IgFNT3OGjmThQ/Vo0GFAO6NSt67oocQBPBcz1QL9ndI=;
        b=TYFXQMlh7KhXW8I9jtpI8OV2eLVToyawDnbfkdKCCnwEoP/62xHbbzRqcwM5gpTHHM
         pzB+eSDJu8smNzvl1azhKD8Sd31xabO1sEh0OESBCWzuvsNeU5d2PnzfkhfBqxHaeCt2
         ZwP6wGn/5fJzZOXYWtQtuaH5RuiAJ9c2o8jVQ7tTKBN0xnVYq4RFJnyF7lXGvFoevL5D
         QEsSDucvVBcuzvjqLf5Cev49D5BIsm4ADiqPznFysSd9YMKvWJDWr7dFYOhuI+IEhZiE
         /QBfaW+OJ7Aj/NRRgHVB4808LAPi56fAn4jMQ2T+2pCLJgeTcwc8x0LRik3NhvqiRuWd
         rwTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799527; x=1797404327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
        b=q5EVechl6DH0Y7SOSICvnP9Hj0oOPCBo46Q6DDCUkU1tuyqKQWK/4sZNYE3ODja4Yu
         OEhyKtSLxcErJpLQAHI0dbSQqANyilCicrTnSV6jGVLqV41Mbog9EH5b0Ib3U01uWzCc
         7ypyc+AJwAL/wjpv53HMy4CDo/lQIbiz7pHfl/xn7Bddk1sMgNyZjwKsyitjk75JFNFR
         45OgT2UXcIGdNx7V76toKS0Sdl1mjz7gsbKdCoybVoGLjUFgyS6AbdBpahtmnynXEM3l
         P+Te9KFro2imf/q38xdyUnSGhPemP7EUsnG9ZvenqXKC/l7rVHqtAO2muZEJSfWcbsaK
         OimQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799527; x=1797404327;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zezHnrGloGKcVq59SPJ5XR2cQsrFPq4axSSF2TtAaow=;
        b=1VjaXK4QQOfbRmZVZNwaXixMM072d7bX39+cMn4erGFpXZJQuXSbKTVxSrkWLBO0eh
         7WulYWP+HSblw5EYPRi7Caq6Afn1K/uf92AqzP/djnf6xNRvIJFXSq9G2L6JtzWysuRq
         MtYY1pxWzSO2f5McQC80WNxu9YW9UwPwV6dxnuWnKZfeoCkVrfYyd1eqKiATvbw6MM+5
         UL6yhJ3ouISgEvi3c1M/D/lYGbdtHVoUNVJoG+tmfa7CnbOirp3kbsbLsAXSqEDWtNWC
         9W2Z1WJo8mC9rwyz87wzo/aH8LYw7L5iJGY4zFuZSKb6Eg1fXxS3N0DRCu9/Er0Esy+m
         XMTg==
X-Forwarded-Encrypted: i=1; AL+hErEoCRjLSRSIeR8Y8WHyJ5BcLOFzKcktPs94VNuGolVQnhna75C7nyU0z7+OGU3lEAeIFamJPxHFSnYMRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHC2oclFtKI8gDdQ9HYMeEX6cPwoiGoL3CJOQKNQI4Qp9p/gotN
	/HSdi1ixBPs6TExXRmbphfmZYvRlzFJQrvzuHVE7RmXkHKj/83cKN9CDGDV7A87HnABJitUyjYJ
	wZgQkqvM5cSYVcD2bA7lAYhTMY5vwX3w=
X-Gm-Gg: AZFdTZcZOSp3huPCu0XMkVAKBK9r+Ok6nbzX1aisNNM0wC0DHve6Ju1p3RV2SJSkV/5
	P774UqOBfZL0/FfQBixwfBzFw9RAJSTiMZd5X33Iqjh89gAVq41ikfxlCzEv0xt1kM04wbgcsrP
	LRwcTYRGmZLdSTcixuCbxpGEgvVveaMPIngSkXwGOYqjWb6PyzIXgaq21vvaZsUgo09DxPeqaA6
	PmvMFZKrQLIHneSongzeJOpfGJJgTAVMpRRPHjADVuWykYC9rKLgV3F7jMgk9KqsiTJAwB+1dUo
	pWK4CG8NE7w6RdNU9qwtIWEsUM/ZT6YZCmdcXUx94PLKmyRq/SwAthiiOUi2K34LcBlqaY4V6sq
	c7jkjqzKxO3BwyqVZ0oczYG1SUo8hFvWIX/1p
X-Received: by 2002:a17:90b:570d:b0:3ae:3e9b:5265 with SMTP id
 98e67ed59e1d1-3b86f371769mr1413143a91.26.1796799527061; Tue, 08 Dec 2026
 22:58:47 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114322.491638-1-phucduc.bui@gmail.com> <20261207114322.491638-2-phucduc.bui@gmail.com>
In-Reply-To: <20261207114322.491638-2-phucduc.bui@gmail.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Wed, 9 Dec 2026 14:58:26 +0800
X-Gm-Features: Aa3M54q8W-BnUPJcq9pafAN2s9ufLdl9S5BNrCnzW3hcsV8tgVatW-Ua451JyPc
Message-ID: <CAA+D8AOA5gk2RhHQ+-S6VQGcxb4HptaOZa=ybwvoVUY4+N9QQA@mail.gmail.com>
Subject: Re: [PATCH 1/2] ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
	Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:43=E2=80=AFPM <phucduc.bui@gmail.com> wrote:
>
> From: bui duc phuc <phucduc.bui@gmail.com>
>
> Replace pm_runtime_enable() with devm_pm_runtime_enable()
> and remove the redundant remove callback.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Shengjiu Wang
> ---
>  sound/soc/fsl/fsl_aud2htx.c | 24 ++++++------------------
>  1 file changed, 6 insertions(+), 18 deletions(-)
>
> diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
> index 06b25ced91bc..fee8da3f3582 100644
> --- a/sound/soc/fsl/fsl_aud2htx.c
> +++ b/sound/soc/fsl/fsl_aud2htx.c
> @@ -228,7 +228,9 @@ static int fsl_aud2htx_probe(struct platform_device *=
pdev)
>         aud2htx->dma_params_tx.addr =3D res->start + AUD2HTX_WR;
>
>         platform_set_drvdata(pdev, aud2htx);
> -       pm_runtime_enable(&pdev->dev);
> +       ret =3D devm_pm_runtime_enable(&pdev->dev);
> +       if (ret)
> +               return ret;
>
>         regcache_cache_only(aud2htx->regmap, true);
>
> @@ -239,25 +241,12 @@ static int fsl_aud2htx_probe(struct platform_device=
 *pdev)
>         ret =3D devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
>         if (ret) {
>                 dev_err(&pdev->dev, "failed to pcm register\n");
> -               pm_runtime_disable(&pdev->dev);
>                 return ret;
>         }
>
> -       ret =3D devm_snd_soc_register_component(&pdev->dev,
> -                                             &fsl_aud2htx_component,
> -                                             &fsl_aud2htx_dai, 1);
> -       if (ret) {
> -               dev_err(&pdev->dev, "failed to register ASoC DAI\n");
> -               pm_runtime_disable(&pdev->dev);
> -               return ret;
> -       }
> -
> -       return ret;
> -}
> -
> -static void fsl_aud2htx_remove(struct platform_device *pdev)
> -{
> -       pm_runtime_disable(&pdev->dev);
> +       return devm_snd_soc_register_component(&pdev->dev,
> +                                              &fsl_aud2htx_component,
> +                                              &fsl_aud2htx_dai, 1);
>  }
>
>  static int fsl_aud2htx_runtime_suspend(struct device *dev)
> @@ -294,7 +283,6 @@ static const struct dev_pm_ops fsl_aud2htx_pm_ops =3D=
 {
>
>  static struct platform_driver fsl_aud2htx_driver =3D {
>         .probe =3D fsl_aud2htx_probe,
> -       .remove =3D fsl_aud2htx_remove,
>         .driver =3D {
>                 .name =3D "fsl-aud2htx",
>                 .pm =3D pm_ptr(&fsl_aud2htx_pm_ops),
> --
> 2.43.0
>
