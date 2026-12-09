Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796799555;
	b=IqO7+fRMTyhAJUWd66bZNmRQnM8MOyyVHAvvR31j7cnYS6kbb60ucJ6dQdvuElwjo55w
	 1JUbojSakaS5eQJ0Yl4R3GRRbHjjwvwt3+1bxiqmacfAV2oYTmNPKzUL4XMoKSg+h+3vF
	 5WB5+7YvMs1+MCKoxbkPCAfmk143n8tdWuvR26g5iQTtEOvWg+iiDzgQXxCZknWqpfMCH
	 +mCVAb7/VLg6OrEHpXkOs7JdfwHh/modiKQQb4a8Y9MVR1LAZT9OMYSVnJ0RD+PUEwmlg
	 IEUoxroY0sGgs8wpE9yknWPK8MWuN8YNwygHTgvILt1c5Q/nmuSQTXEq+w47VLfq4KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
	b=lwF1+rMfJh9yGbDG6yxCa7KEiP/PG2tIvJYPegdpB9prEVuZ/gp9MwScmMM3bYubBgJX
	 /nKYaY1CLPUdBnYYd5plp8oFeBCP7xYNt2K8kVcq+fYQg5YlU6A67LnO48nu5lXTrr6B6
	 YbpSYC6N3++/fNxXACBkC3DxgyM8pv7oGyDKkdEERDVCsrfM+Tgt8NzjRGX5Ju2zUfgYz
	 k6ExDI30tAVgQqnvTelDYo0A+RLjrdG8ZrCNz9MJ61QCbAGFI8jUe538DYYP1v9Q6h2Gh
	 MKwKsyxOFI6Nk/MCA62xxEqnXQl3y2EwVrQJsHmqSLEsY6M3EQyTMwcdqxViPoIGV7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBHZYGir;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C986606A338
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 06:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C986606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBHZYGir
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so246544b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 22:59:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796799555; cv=none;
        d=google.com; s=arc-20260327;
        b=OCvuTAO6K416J6MLgftPWSCLgdMndw2IuWJdYKHot2qjyaF3PWnwGe8gLvdMNs0rna
         8vXkZ3edAvvFrZ/pF08a47oF04BqLdkyz2xtoR0DlPGH+l1pnc0Rih5EPaFFNzO42qbn
         sdEC+UEfYCBd8t9GH8JzR7M/kmF3toAME0ImrKiFiag/IAQMYvTEV/aj3YQ1CtPz9p82
         TL1nlB7sCzdXESR4U6O780aLRvvquw+yvLNMXBXpEFcTAWCJ/M6vuPLX08ENw0WHzCg1
         xd7gf/ERIqYrmKGQ+iszcZgXvaYo0n2BKQ0EPOx7yHk99se0Aarlnus22npaTT5uBCLM
         pEVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
        fh=nUKlGLT1G96UIl+E6zubzK3USUBrHUMclEO0O5vho6w=;
        b=DBUkQvZ/xOuPoFnPa1TGgh3FjFqthgcTfi5cCmBG1EoBg5YdqVG1eJZPTnYGOEqjKj
         06QgcgJHv6Xffqx1/GQvssSCTTMA5valw0OfjdzafL8Dtr29etXq+1VQ/0XvVIMXZvH+
         Y85ygu3q88MHP7YB/2bJz+TYIdVVBA6okYrsp66qtcAAm/bYH4TvzmRpaTef0KVJQg5D
         qh46LIcY/rkDc561Md210uQCZAFei6hbqdBGRzJ7ITRIWB09r3R+FZni7BI10Bpuny0L
         IShgaR9hXHM9pD2cI+9TjytsQ7TYbX0Nj2xOhWdmpAy/MhNIoECaXIHQL15oak91s0g4
         UwIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799555; x=1797404355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
        b=xBHZYGirZZj4uqnZAmtjdMZhpiuvPRL4oXIvY/T4LInN47ooLKhHdR0t/xW9hZMVzX
         pIlIK9cl+JxlqjRxE8zcPtiFpYPrKWNyBURBqZbQ9om5N557Bt7vtwROaVz6EewDSwDD
         VJYLZpie/ZLzdtqEBRtcYsmmeAOrdMI9w9A1nBCyHhtGyDw+GjurRbRXDXwBok+0ptfH
         H0AIhX0t86GDhHq5zK5P/2jYev0qxjiRrdvvDRGv+LTdTG9iNCiJq4QEwPO8+enCvK0e
         sUIb+zCeVrzBg8SqYzttYKYFULBG79iKn8Ixgl72oFdfA4RAvWWXf9VWjkvfbX2dUKhJ
         KMVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799555; x=1797404355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ad3SqE+jxvdSdr3dzLL9+PWkPCwnh25an+IiazjHEr4=;
        b=GtWTaEVS5ZjaRqTKW8nr7MTbg2aZ/xfMN+jC+wC7BonFighWw02dj72ym0HMHyDJMj
         KejK37jkpDO3N3JIwQ/K3QT+RAg1fsiYT2fNVLZcpl4Dx3YLcW377Yebf/YHQrvXpRez
         kdTx8QAd9vMg/KUVURyJl6IMad/hIf3eGbA8y2ZHr08EOE+ZSVA3/BIA/WsSqDS6ktTs
         1KBQi7bTH0WKJOwECR45qN/FTxvf6sjqURnw4wyrJBd17UUCISsIKq5i3MFe7BAdoqfV
         6hg/DPGv+wXW4QDRIHn8KykcY3Jz8ny9fH6Z8Bjz2hMH/GSqtjHYftrT0xMApdvoBWRP
         YnyA==
X-Forwarded-Encrypted: i=1; AL+hErGcoZvJkCoDY2LmTvoArHzUG0OaveBoL9UEFOWeLjCvyUclJ6lQuyS4p4LfwEK8DE0y8Nxd3Yt929uwow==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7gxx0ECtbt0cziYltlu1yOhAE19pMWuzd8jusJ0Q6lrxlo7DE
	+OInNY8YisnZpwJxWYDZZoi/tkjGzyM1okGJ29+Pbls4mYaoJvotRRIuioF7gIZ1lCXr7PtcV/Z
	LnZDN9s7L2E4V+dxI5Vtt84bI1rKIPTo=
X-Gm-Gg: AZFdTZexZPbZE5h3IzduZB50jRFFAw6zBRphLauaAFyJcCBClM9mfZHYfdYusSYGPGx
	+55kZ00Ig179uLX3kddGiQOFnA0x5gZTqHjZ9Dx83OuEtHG3/o0Ruw3oQDr9NTwS7zMMaYLL9b3
	eInIzCK7wfJ+iVUxMC3XBW0ex3+CRSjJw0eahE+W4Mc9SX1Qumt7Nb7k842MF252lZC8RnZ2jWP
	rFbLuy3GcimkUDf9p7L563TQCzV97YGLvOmQ/64JSynyhkYeUXoxjwhcAwKiygUY8D5uQ/BMKg2
	pBccP5mq163dxnu1RZRJ30dGFlNHzoSE/jG8Q1uhx4QCGqMPJn6WJDz5S7rg85gAD6+Hj1MJM2b
	RjVDQR3HfO18Zi9GtbBXEFrrg+IK01ZZkE1UX
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id
 98e67ed59e1d1-3b86f32deaemr2242580a91.31.1796799554701; Tue, 08 Dec 2026
 22:59:14 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114322.491638-1-phucduc.bui@gmail.com> <20261207114322.491638-3-phucduc.bui@gmail.com>
In-Reply-To: <20261207114322.491638-3-phucduc.bui@gmail.com>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Wed, 9 Dec 2026 14:58:54 +0800
X-Gm-Features: Aa3M54o_2IJXwj1dy893FQSQUrltM4fYKjnhJmuf1E7AUXFXxl0O-xyBLIgtETU
Message-ID: <CAA+D8AM9Ph++eQsvhmw7n-Y5CHvRakbvLbP+05idE8iYEpTe5w@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: fsl: aud2htx: Simplify probe error handling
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
> Remove redundant error logging for devm_request_irq()
> and use dev_err_probe() for devm_clk_get() to avoid
> unnecessary messages on -EPROBE_DEFER.
>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Shengjiu Wang
> ---
>  sound/soc/fsl/fsl_aud2htx.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
>
> diff --git a/sound/soc/fsl/fsl_aud2htx.c b/sound/soc/fsl/fsl_aud2htx.c
> index fee8da3f3582..b12bebf2f105 100644
> --- a/sound/soc/fsl/fsl_aud2htx.c
> +++ b/sound/soc/fsl/fsl_aud2htx.c
> @@ -212,16 +212,13 @@ static int fsl_aud2htx_probe(struct platform_device=
 *pdev)
>
>         ret =3D devm_request_irq(&pdev->dev, irq, fsl_aud2htx_isr, 0,
>                                dev_name(&pdev->dev), aud2htx);
> -       if (ret) {
> -               dev_err(&pdev->dev, "failed to claim irq %u: %d\n", irq, =
ret);
> +       if (ret)
>                 return ret;
> -       }
>
>         aud2htx->bus_clk =3D devm_clk_get(&pdev->dev, "bus");
> -       if (IS_ERR(aud2htx->bus_clk)) {
> -               dev_err(&pdev->dev, "failed to get mem clock\n");
> -               return PTR_ERR(aud2htx->bus_clk);
> -       }
> +       if (IS_ERR(aud2htx->bus_clk))
> +               return dev_err_probe(&pdev->dev, PTR_ERR(aud2htx->bus_clk=
),
> +                                    "failed to get bus clock\n");
>
>         aud2htx->dma_params_tx.chan_name =3D "tx";
>         aud2htx->dma_params_tx.maxburst =3D AUD2HTX_MAXBURST;
> --
> 2.43.0
>
