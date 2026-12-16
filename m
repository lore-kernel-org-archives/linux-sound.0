Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386068;
	b=2MQCSYgo2Zfg+8IrXY8jFRP8YF/wlXJDPhILx09NMZT/2nt4nvMgl6u+zDWrej8Iexki
	 EW1omy49QIUpvEWcBiApBWT2hXTQlIw1obOeV6Jxv9CcGF8WK2ml52VRs24iLSoBkjGG4
	 Hl2rophz/+f+eS2Bpe8l5zc8nxeHNSvFdk0Up8zV04yQDIUbqyu7mJYkXsYOJj0+6lydq
	 UK4rCHvSzyObIlA6tdlVA/9p3WaqoUxUtNT1c0nree4a1Vdrh1fLRqgjp0uapzcsQzqi5
	 ejdk9PKoMcd/0T0OSlYRZ+lbxgMZaBwO459IbqycU0tqU1Y6tnTb8kylJRdPivYiMsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
	b=IVC74uLipdgVByY3bKQumC3yH/jZ/9Qm7Kgnaoro/tQxvcpZzZqRjNlfLEpsDDrLnhC8
	 vEVWoXckCHidws4lWw71nOiF2hdz0AgHawJqk6JabjP+tNTO7FImYREKFKCYgcssTf7aO
	 ZrJtMb/LNfLFEzAxyPddvvuvYBEyNZhpn7hWG00zDvWaBUwpKiTaZi8ns5ux1Piyi0n/J
	 rzqWYLv4wYtP+5MnTLofkXTHfN/L0eWSlcsUfnltiPyAiehi5CXf98Rynrg3Q2WIQH01f
	 IXIlpRbdYXI/gRasqjEzIKeNo+eZNRv3HAiqZxxIqROmt3+rPGj/5F1GKfy3QM1mMVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzTkBq5U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FCA606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 01:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FCA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzTkBq5U
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so925338e87.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 17:54:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386066; cv=none;
        d=google.com; s=arc-20260327;
        b=TvZ62UgP5HJTmk79zC5mH+dUj4I8YWNVG866K/wIpCU3TH0pZLOdXIg5DiM4GDBiPA
         UhlYWcF55n2jeX2dN7bEdOp9tbOpxBNrXlvZsGlGnFCCtbI33LNXpN+8eoE4mfPkL0nQ
         qWvJWkCEKOpxSgO/xyLS/FIv18dKIcSoDNk8QesFOgpJSTb20Lm/2ZZKI1EQD1HfUU0V
         YLjLFFuX908EorvQnrgPXTx4OSwEjaMHzU7P6raNZ7QpXGPLfkqahM99LxmvnG5/fwJ4
         Ac7YIIh4NvnlkbwovLNa+Lm6mKB5l9T6OjEQjlSCR9Un8ZlfOlEJUF4wui8uhWalO3/c
         UpkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
        fh=CPx6ORu3xOitHtPIblVDjhhudVv4tgAVxnpiP0kU3XU=;
        b=gyedB/+TgW8gf9e2MKX5j8QosiirgoRKk8p7XPV76xOFr4ADy8WEmUAT4u6RBPXE3M
         8/GZ73/Aa8AS7XkIvezIkLU5Q9/0BW1HBxrGyIX2WEh4p0GAQeUCCv/VLC38tFjxa5lo
         C+l+HO2XjojS61CGVgErqIhPqcWh7pkG+o+gvmbQxLUC1dyBGKIV2Z7MTAAzsIHOgW+w
         sVAAVEuU2+WK35ASYeiV7NOaPVEnMd+NYUgAo+3IsulRCj3Jf4qmSQl1ctMJfdrKXsrH
         hxOaBlEFCAZhiD8gH5LZEkBuQdh+onq/8bCyzBpQ+R2eA0LPUSx/VHvTzmJkcp5EgTju
         okCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386066; x=1797990866; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
        b=FzTkBq5UNn1e11ysBiigh74BZdkz7o8Cldn6NJsPmMCnL5KOz28G2h9YIHJt9/I/up
         2Qvlaue5fLot5fruq9jT51dEhux2uDazEXFD+3Cmd6to9brftl47p2zQatbnqewHq9I4
         pGez4yS7gTozTRf8JnIOtEF++ehicWhAry7DsR4CWGZOPiaK6kb7w+HwQimLJCiWXosW
         jFAf73v+xlVaANPltOP+yuX9ZVnJCzWwlWi6rMtuPZmvs7dvyS+fFTfeuj0z+JFEtFAV
         +uyHKC7I4PN28z0SM7M+YxyNg02pKCqtlFyBqdUabHr3scuPjjOV3YtAPO9nu0XoelG2
         vutg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386066; x=1797990866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HvXKvkClVTWhjm3v8qExTDw5yj8geCrDLXYfMVEgmjw=;
        b=ATzBNWyHs4NhvzBeoXnVTaSv29/kmJZF+UnstRoG6HVX7JojpTrZst/BzecUh6wK+3
         /PSdrOF3boVkR2AsBLyPcACTznsOY1Xy1fwQ6uMEHQWymlgRxQV6s40FxhXSBRALdixn
         ZMi7/AUDTZrZtvoCVAhr3MeqqZ8zzW8sj6rQN10DR1QdBu5SFth0ZHY4jIQy9I1DCt7c
         FC4RHwOVGJbHVc39aFV3bfkCcw8+r7YQ7dL3HdIioR407Dim4yUum43eGYvZK//AgwTe
         poSyncNjlh4JYhjndhFtX9Z0E/ag1EeKlYIfTFZfuO3y16Su8bNGiV97tO+/d53dzlR/
         Nj+w==
X-Forwarded-Encrypted: i=1; AL+hErHLz93MBFNg8d2YG9qt1pTWmcFHokJBKZz8TSm4TcfBlrH8UXaxjv57Nf+Z8lc8c5mYowZIX84qUmhzeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmX2grdQguXWC5gTrMGmxYgBhT430ZN9AMKjrZCu0w078pdp5W
	dRB2kcjBBcKDKbAkstEcVUNEEHAmvuOlGih5sVY77hVh59Nz+4hwmUIKwdMjAyPAXxZH0S1mpVs
	GpQOWZNFr6jsfCEZQSGeSC9HS8VWfP7CQzHW/z4k=
X-Gm-Gg: AZFdTZd+RUvs37CihZldi1mi8Ki2aROLBsq+qpxXnXxvqP946GPPrLxx6GXA0JzdSX5
	1bLgJWJmjRJaIGjHD2Xc7UCyyjR+/UbVxTLr0TFGcycG/wi/RbkkSS8uMZDK+5c7iNEiY/wGyAU
	kSAkUBnpFiRtFp7MSDoJ8s2BVGSXHloRdmOks5dJbgSbWebYgn9k+GwSDJrXj0gtfnNWkvc2RiI
	nxUL7dFo3g+vVBR+ePDJXa8csX2B0eSNFqj9J0IyWoRG0+/AQhnzKGd/dcJSy5NmqM3YnyMkFYW
	9Zjc0zUSo7d6WJD8oPQI1fwvPn/8soK7gsm8FE+Y4Z9+8Z1+sEBUhRoYZCATrI1GEQ+hUw8QKwV
	rGmz/lFuCtLBkqEI1MORHdUOfR59N8tPMiHeOr+TKAZVTxG9wCaqHhQPrAsKH
X-Received: by 2002:a05:6512:6d1:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c54bede4c0mr307745e87.11.1797386066151; Tue, 15 Dec 2026
 17:54:26 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
 <179681568742.43862.10317206818155894808@kernel.org> <ayFkktCytuwUnieL@opensource.cirrus.com>
In-Reply-To: <ayFkktCytuwUnieL@opensource.cirrus.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Tue, 15 Dec 2026 22:53:49 -0300
X-Gm-Features: Aa3M54rpcxEUR6vwo_4G-xB2NWl_dWPrk6OtgQRUa1BDVC7nPcZn-Tm3Te2mQe4
Message-ID: <CANxzQdHKT3_dk0UYQ6U6ZrWUw56o9W2CY3Kufzb4YLgCqwzhbw@mail.gmail.com>
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Lee Jones <lee@kernel.org>, Richard Fitzgerald <rf@opensource.cirrus.com>, 
	Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

> On Tue, Dec 15, 2026 at 02:20:51PM +0000, Lee Jones wrote:
> > Would gpiod_direction_output_raw() make this cleaner?
>
> Man, I swear I looked to see if that existed :-) yeah that would
> definitely be better.

I considered it but chose gpiod_direction_output() because the raw
call does not apply the line's open-drain or bias flags, and the
driver applies them today through its GPIOD_OUT_LOW request. No
device tree in linux-next has one of these codecs, so I know of no
board that sets them.

If that is not a concern I will use it in v2.

Thanks,
Fabricio
