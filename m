Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562593;
	b=2qPNG/TrDk2HyshDR9Xz5BN/yd9B+nBl17dfCOeo3JXP/AQ0F8dwIXRfVzHcnW2yv7lC
	 POginKyvho2HRaCrvrctSfH9bnyXyrGBwlqiJi/hn9NMNoiZq7Md8jRpylm8V0tS/E+C9
	 fXv0mes3jB0nsoRNNEbFyalzc2tFpHOJaawAr42cy0kjysA0vbr0Pxw0rxbUYvjO+q0pe
	 WveKHDYT1ulCt+f6h209vVuH1lHRT4usQRtlL15zLuNC/AEV6qu6cYsK6VjAeejq5DjjQ
	 0hAWrCBQruHNzouC1Lqu2TTLQfbTtnwBeNccC3pTsQ0TvFCnBdyMQ6jvfYm9rgor4Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
	b=TTIUqorXw7g6trqwcRbmHhmrdG9Pg141IjyQ/mEl9pgYSbzyWZtuVrt4qVXe7nkKK0OS
	 8w48Ou115yuSRopvRmAJPqdxJbslqIjKYTd2/oGJ8+sDe8o0vZAWyXdBawUD+Ku6kEZ5A
	 YRjoYHK6UX12t/WZfXgRLT3Ld07pGaYb8W98FBMm6MlPSbeQluqwqIDiukRtQdrc+Gu9K
	 OXqh54PCObo+Ris0mnVzAe0AcctLqzC6ihXIDUeXn79xjOL2ynFAdkJfSohokoamu4ah7
	 bKBNu0gFuM/EOwcsMaragw2EVpuPoMjKK3Mf+x+CYFmLoPXH1U/5arIYU5rIc25j0Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOQBtarN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDED606A686
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 16:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDED606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOQBtarN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so42258025e9.1
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 08:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562592; x=1799167392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
        b=WOQBtarNokb9NGy9RO/ra9xGrW0WaO9M/s9+ubwIc2hPbOUDg+NTKZ8u6eOZWBBSPW
         fEpMj6T9hsCiZTrlJBRod2BkP2Ce7T0O9c7FK0ftxiZ3Ge+Cv0EwA63XaH7d8e/7a1np
         JTcmKPDapLY54shIgi1CICY/74xFX0Uh5TFgQygtIp9823Gm11u8WhCDDIPrPE0BaZTN
         wO8JOfzXtBKYespIQhqfVhXJ4IEO/rmWdeisFP7DLYbc/3kLwUM8qTvN1Rb6SVCvMt2O
         ZTTSFcANCBNPzk/jBdxeGakK97Y1qGCcPfydfCIJPK+f08Udc2rKHjqdfTOzsnRXtDS3
         IzeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562592; x=1799167392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
        b=LHn6NUJqrLtN1d+9B5ovu2twg9zI0FrhB5mgJbIW6sHlK1aAPwehPGWWxvSZdB1Ywd
         AwfEKd4to4h3Mh0WNUU9xbH3sU+QcOW4zc1+0r5hHGnaKVXTjGcHNG8ZqO27OzBBxwUp
         2oZud2BKezSf7kIsBo9WadOB7HrCTwdF9PQZ/KJBKkmFG3N1mkPG8IlbN6fTYhIqYrdP
         I3ehDC35O7aPM/tBrxaIq3YTiZ1FlylP/tlOuqiJYH6uTjaUGDgZFfuv61ywQcLjo0ST
         CEmlhZxiZEOvMfvRKklTX7NupF1pGsdS1dW1IeJ0FYXDxC5tbhukok4SJRQuixtA6ypg
         P0Jw==
X-Gm-Message-State: AB4q+uG/BbmFdpzyRcGU7Szby6/F6UdnR7mSOt1P4shwzCh3+gKDowE7
	uKbblAmiUurJW+7aZEP8HjV/J9/OTFwYHpBSqxMEtr+ZWoSI4xs83Nj2
X-Gm-Gg: AZFdTZcr0DG8ZX1YBvjcYZvo2rie6BavioF0MRMUxcKZ3GFzlmHTgqvosuLLCJJ+A5j
	MI6i4bc9idd0khXta56+AYAiZfExmFb9YKbeTVmfIzEgbcbcPCsbrM71tUcTEO99U+pF+uVorQo
	Nhg6NKQIMPmGIBDFqwQ2gTQd98dCI1R7Vq9icGsp5riyfGgIVOJKu/FyrCTeczuc2yAXcdvztiQ
	YnCyJhHECW9/+2HAkhNrO4aPACD2RaG2tVqCabuJcfXzuIFpi7GMgsasTJy6tZ8xlvmAcl0jh7N
	kDbKd6RnMGXObqfleAmBLI+3+9LbqZe5SV/PvsMxhHb2+9Ohk4JC8ql+cr7Feefy0Jjswkd3+2y
	L7G3dUi4UfwcIkWuKRRxXF7t99TRyAPoxC8+4ysC+FX3+dlWiCo3Ajr8oXJLmqzaYIXRrc8paIm
	EftPB0+qvbhhrXHeIUnLNRLqkoMle/NNJcdbtQ9S5HX1wyLy3W/0IXVW/gdhPWlYgXcNnd+F2ZY
	PtpR6BurwA40Il9lXLW45OAeV1yFGYq3DFdxXIl+f7fslpikHBrNVEOG89H1+I5aumUD5SvKtds
	t4DsAKAX8EYCTUDEcTbadBX+GKEImXrdJBvWvwmIVFCBpMw=
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr377629805e9.22.1798562591616;
        Tue, 29 Dec 2026 08:43:11 -0800 (PST)
Received: from owl5 ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm852183615e9.13.2026.12.29.08.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:43:11 -0800 (PST)
Date: Tue, 29 Dec 2026 17:43:09 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com
Subject: Re: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
Message-ID: <azPjHXTFUF-SqCct@owl5>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
 <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
 <sashiko-outbox-291740@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291740@kernel.org>

On Tue, Dec 29, 2026 at 03:38:15PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ASoC: mediatek: late num_links truncation skips SOF link
>   cleanup
> - [Medium] ASoC: mediatek: static card num_links not restored on unbind
> --
> 
> commit 15280a826d32da357508bbf8f37332631e506967
> Author: Gary Bisson <bisson.gary@gmail.com>
> 
> ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP
> 
> This commit sets card->num_links to DAI_LINK_REGULAR_NUM in
> mt8188_mt6359_soc_card_probe() when soc_card_data->sof_priv is NULL,
> omitting the AFE_SOF_* DAI links when no ADSP is configured.
> 
> > diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > index f07aeb6371083..0406e3bcaa407 100644
> > --- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > +++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > @@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
> >  	if (legacy)
> >  		return -EINVAL;
> >  
> > +	if (!soc_card_data->sof_priv)
> > +		card->num_links = DAI_LINK_REGULAR_NUM;
> > +
> >  	for_each_card_prelinks(card, i, dai_link) {
> >  		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
> >  			if (dai_link->num_codecs &&
> 
> [Severity: Medium]
> Is truncating card->num_links inside mt8188_mt6359_soc_card_probe() too
> late?
> 
> mtk_soundcard_common_probe() runs the platforms->of_node loop and
> parse_dai_link_info(card) across all links before calling
> pdata->soc_probe().  Without adsp_node, it writes platform_node into the
> static AFE_SOF_* links and acquires any codec references parsed on them.
> 
> After card->num_links is shortened to DAI_LINK_REGULAR_NUM,
> clean_card_reference() skips the AFE_SOF_* entries on error or unbind,
> leaking those codec references and leaving dangling codecs pointers.
> The SOF links should be excluded before those loops run.
> 
> [Severity: Medium]
> Does mutating card->num_links here leave static mt8188_mt6359_soc_card
> permanently truncated across unbind and rebind?
> 
> mtk_soundcard_common_probe() saves orig_num_links, but only restores it on
> probe failure under err_restore_dais and not on unbind.  A later rebind
> with mediatek,adsp present (for example via a DT overlay) then loses the
> AFE_SOF_* links and fails with -EINVAL in mtk_sof_dailink_parse_of().
> 
> Registering a devm action to restore orig_num_links on unbind, similar to
> mtk_soundcard_restore_name(), would keep the static card intact.

That's fair, in order to properly remove the adsp links it would require
to change the common code in mtk-soundcard-driver.c.

As it becomes a larger patch, I'll drop this fix from the series in my
v2 in favor of enabling the adsp in the device tree. But that means that
the adsp isn't really optional afterall.

Regards,
Gary
