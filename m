Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796091110;
	b=kMRRLBlKXeyx4QKKy7RKNv1Y3h6fy0x70pC3sJ2Bz0m20C4KozNdrjJ2GA9+7/qQln7x
	 T9gQ6F/zM5l0J7nkM0NQMmdSv+0rALG6KF1UhCgUrhY2Iw+48X/JRZwOs2AefheYRk//m
	 LT162X6/EY9s6HTYV0UoUyP0F3GaPBJMEJ23ch2lpwwsRpUxocwNtL6afjYlmwZiBpDsu
	 EjtYi+awo3NulsCurymgM3G48O6U6tTT5grK0rYh96VTbsNGbFt5WmRk5DgxrppeApanA
	 23JoaK83EuwP3m+laSGGX61xBafzzKil1fYcqN03rbGaGmQ+/cKW0+9GXx0ClafUueA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
	b=WxIt6+cxfnOFTFMRMhnnmhQu5RPV6O0/YzG+ew+EefAtcVzhh05II47haMrUwcXiO8Cg
	 U8BYpJe3qGmWkxu8bcYFhXmsEVXo8NmxaLCko0bpeONAU4fw8Y1pgwPC1ee4axgl6FOfz
	 BZZFX7Jqg4pHSLLb3hmNeFPnxs+I/kWjR+cEGmx0fGkibXLyQCU1H6oGER1Mfh3AdTVSn
	 TDwtOWkKbon8jvj4z9HYD7V5d9BaFMtoI7Y6raLk1xSDqqNMwf5zlruCfTKn8K+WxD75X
	 EWV91erHdZFtCBlAl7UD9f3KS3SS8HBpn0JytJzU+qs0nqTZUWxjdbNSwu/weCDcDQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdFkI8xg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CFB606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 02:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdFkI8xg
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6660498a91.1
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 18:11:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796091109; cv=none;
        d=google.com; s=arc-20260327;
        b=gNQ62EPFvYrZCWKRq7n3cKWEj0z2JJ2O2RKEPXjemoytVOXqbZ/1MUec59bnc847T+
         WfBIpZYGU7HEIhS0BiE/YhHABbktqwxHrG49PsOsrPIimVMOuP/WKIAzDQ+sJPocJWg9
         MkEiHM8JIvWpBDi0IfHmV+xllXrmh1J+C7beaUylXHfZsN661yiUmGTAbbI1cXiqtPbk
         vU6xqRkQyGLlShnqxHhVVQo9wSwRwGzuMDf7xbVoqVU60jVzwyKygea7m33eCFfXXecF
         +5X9ZdvvzNeGUUtL56qQbSdw7gABtXObv16uRmX7MbMIFckBsOQTHcoX8yZGoZ+i3TwS
         tb3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        fh=rqdNWLkxwJbUAoveKiwh5ghE+QQMus1oJLYtMxdSUWI=;
        b=c15OjOcY+8xG3rBEzA+nr81j+JpinkeZQNRlGP4ixP7f9k+ImJg3lF2a9/vqFjeWws
         4GwvGovGKipmGbI2dxjGKl1dKhTtou07+C1B+ntplCPeMjzObOoHZ71dZ2TrfYlGQtaZ
         0NxU35a+kr9mcdy9+0Wl9lO3nKWfCv6MxZCMDdgMVJKFrxvX2FFGy5rW5Bip+DZs6YTs
         ZNHu+5O8Iqr04nuThO6S4e4muRM7e8l5EhiT3lC1Wauv/wIsHW4B39uSYWSK7qZ1eVd9
         45twgcMi0Svz9n1SXLJLVvT/ObgsMsr8lx3Z78VW9MYbGpZo5n+4WK5odxYspnH5cTPf
         0NiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091109; x=1796695909; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        b=gdFkI8xgMI0UORa2fbznX22qs/DgZQs7fXbCq+9KoC3DrqJss0Z5SMRMfHmnGJ8az3
         dNBBUz01wo67LiSTzXyoHYWusxJBraafNiR2Bam0RUPUuLx5Bd9yhzyqny9f7LL/74h3
         JRO8onD+hdNdb5QTAeD9+Mt4/ysLcoc6oQ7AMVtYAH9nAaF3Oc1dVd/EEDUbkjIxoaFF
         fACX0Iv/u/qJun2uVY+eklCvcdxhhQF8qsAEgVTFku5jiehTh3hB/9Xjm9bvCw7r06Qs
         O73dp7G7c28BHA92E+uhczI9MBxp+TbenNHZiC6JV8AXnU3jX/+4XYr/1cEBiHMWpgcB
         xzKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091109; x=1796695909;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mt6LaLcHJ+7HJT7dwlBRU2nZNyOpqCJp1BsGYOf/ebc=;
        b=AZT58XP2Qa0BI31qa4yqCng7JX93w1ZjcaJUV6Ey67Dba8YhMy38HWNTv48LAHBByv
         P3zpFgh6UIo4RWN6v8nm+1jbFFY1HfwSGnzeJ9cJ7ohtokU7+l2MClhJ4bzWrqkJOBW3
         HLOyqt1J+oLh9ZCfG6A/52w7jXDPTLESk/lfMOO8jF7ch8a3D98CwcSoV5GUcWeo6fIo
         b2q8PWd0gDLU6tgXC+4bF806jY96AJEYbxoBSFTwyRqI4Uz8PtZsmOQOgrN9Vo0ZUmyY
         mphRyxuR+HOXjBpe0+iUkjWQ7gEi5HjyCPpJZZswVcqQ1xtGbIS8lnFHoqwHjlhPuUJy
         LccQ==
X-Forwarded-Encrypted: i=1; AL+hErGFmFKBY1E9jh1PKASeTl/ZdMZrBGtFTnHa2C4aXEf5TnsHaPcpZtAWXLmWnR5T2+PIC8Gp/JDMeC+9fg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ef4BU+LmN1H15CgAbTBE5nhugnE4IP6Z+2IpCYz5TDkv+zZbL
	jV/LAy+XILy4equ4K4ctjqK8v4hVg8XRtKI+kNDY4kOQKfCOMClGt0QjktFtr4pIvCXizrkrb1a
	hstT3qoZ7+2KtMrxKkRzPHQbvsvUitzo=
X-Gm-Gg: AZFdTZfFTHxU1eAUKxlX+cNdPaBoCoiqhaI1PhfTuFw4o7MQfGdJdIOCH+PEvn9XHwr
	wPZMWvP8xWdH5+XpE5UfwgKbjyopqyNIS2BrgI9Xg7Ez7G+qSmbN5PgE1psANRuQqzE9Jf5C6on
	XzR4Ku/xVV71JKDPe2ILH9H8tq5CHvG6TscvFKu4w7Yegv9B0w6xWUp1xgW4fQEdIVF1RH1tdB0
	dNorwRRqm6WeJRXEIKOCTnyNVBBfghexED7bfyjRAxjeM+SrSDA2r5KEWpKb8xkMNhKzc9uxPVp
	K4H9lMeU0xVfQ37HLyrBQf/dyI/f0myq54KYvuQpmmLyO5EOzHT53KagZODC/o+jw+eI7FGoStd
	xnOLKUzRs1l2EI6Ai9MJlQBNRYO+XJf4UFXGO233SwheTezABera5JKlvQQ==
X-Received: by 2002:a17:90b:3e48:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b40a611fbfmr27037191a91.40.1796091109008; Mon, 30 Nov 2026
 18:11:49 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
In-Reply-To: <20261130184125.1824415-1-manuelebnerli@mailbox.org>
From: Shengjiu Wang <shengjiu.wang@gmail.com>
Date: Tue, 1 Dec 2026 10:11:30 +0800
X-Gm-Features: Aa3M54rqA5DKpEoDHm-t78vXiO-Vt5FwBaykW_KVXZMUZom4aZUfB40jLX978fk
Message-ID: <CAA+D8AMAuBQjbyLWxroEP39AEN0uiDyn63AoE+Njm6P5QNd2Ew@mail.gmail.com>
Subject: Re: [PATCH] ASoC: fsl_aud2htx: Fix kernel-doc
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:41=E2=80=AFAM Manuel Ebner <manuelebnerli@mailbox.=
org> wrote:
>
> Add 'struct' to kernel-doc, fixing:
>   $ ./scripts/kernel-doc --none sound/soc/fsl/fsl_aud2htx.h
>   Warning: sound/soc/fsl/fsl_aud2htx.h:58 cannot understand function prot=
otype: 'struct fsl_aud2htx'
>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>

Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>

Best regards
Whengjiu Wang
> ---
>  sound/soc/fsl/fsl_aud2htx.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/sound/soc/fsl/fsl_aud2htx.h b/sound/soc/fsl/fsl_aud2htx.h
> index cf292e3ccc..51e48ae603 100644
> --- a/sound/soc/fsl/fsl_aud2htx.h
> +++ b/sound/soc/fsl/fsl_aud2htx.h
> @@ -48,7 +48,7 @@
>  #define AUD2HTX_MAXBURST         0x10
>
>  /**
> - * fsl_aud2htx: AUD2HTX private data
> + * struct fsl_aud2htx: AUD2HTX private data
>   *
>   * @pdev: platform device pointer
>   * @regmap: regmap handler
> --
> 2.56.0
>
