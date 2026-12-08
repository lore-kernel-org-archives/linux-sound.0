Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796715852;
	b=UzbRO7jDSJpucJYRyaaSzaaMP7YanyBYJfbnApgazfgfV4Kw3vnWZvdFB5az0lhzAcRW
	 4pD/smSXkJQQPJwZ734zWSqa41BJDH30U7u56j0OE8cw1dQvcdHeGIVW7dgbP+X0rzBE1
	 U9Ukd4wsTY48Sw0svFqpSNy/kHEZ4n0B3Udgh2B8/TD/KyT8Z2zYYzM5MHuq5fd0g1WxA
	 09ouwd9+6r3szLVr6zD7QWnbPFAct2Sm5qHMDl5cgjEFP/LjHbpiG8qTo35lpW0+/2xvq
	 1gOIRHZxWL3mU9pCsUbX9wbMcvkd04pLyNVc9OpbTLxC54bXGaLg5nJJGjVXCMIMMzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=X/FJTaMOGt02DKuj13SI+BUtFnGPwTvpbXBE2L4ndbY=;
	b=feQNmHbc4+doMc5oPJSKTXEMEKAUJ5nxwXDzuDtABCwNyUy9aCevbgeJP4dknGd97ho3
	 Ka84XSEnFp4KODc4+GxK9/QGHTrhEL57Un1XQX84KxPYOYPhFoiiYj7cKs7ZLN2ES+nUT
	 7CmWPQraVZbmMvYrcihMzdaXPYAqYh27y8phVUNt7NoeI1/nK6dksoLgveU5SM7+PTOMX
	 9yS8NlsTOXnuB+P2hu1I6YbCIDOTr13SEsR1LAzsvpZy302l/R4gdwpIfEL8MGb4UDViD
	 9Ldp/vm0TBt8eMVOs+XzMyURs2Zd4dCOaFrMfuKAKd8oHvrrH5Cb28YmB+Aglpc1pQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPpuZX4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2D5606A68E
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 07:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2D5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPpuZX4z
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so356283f8f.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 23:44:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796715850; cv=none;
        d=google.com; s=arc-20260327;
        b=Z6DR+RT6xLH/ioSXA79WaIIQFNb4Iy+/cMXSIXgQQ5wXJ27yBVw1z7vfO3xZ/8OQW5
         97GNbPiZf2sjrETwQi2RM8Q60dqjKOpZrAHTtr1xHmB4XKkX8xSEHUrwc+undgub7J5R
         frYFRMwdALj3JH2GjItMxIPxtYb9UC0bkp2NhQy/DmTgkEdh3TpKDYzRvWWDFgm5XN8k
         gUvZ+KqRm6ZibtndN+gWXK3DIKCty7UMJ7HS8Ixz9fE4EGMRuCiHfU8O4oUS1t6bWx6E
         1K9e5eCUL3H5zvxDi4LLQH2l1vzBrcwL3VdCYsO35KEk0haR/rkASHymU2OVesqH/sub
         ZNxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=X/FJTaMOGt02DKuj13SI+BUtFnGPwTvpbXBE2L4ndbY=;
        fh=vvIs9bKi6VkxdGrSULTs3BJmTDwj80kjGjI9OcSGqsM=;
        b=cCjBdewFTCkfOO2x4tP4/tG64V8f5IwsAhJE576VY4KCGAzdvSyKkwSNS8fvHqcpxO
         sbD7TeXfztYScCsVYLT+QEzHm8o6TO9WWxIwjIU6BaXhGdls/oF7mzhwsW17vQff9lIm
         ZcGE7Zhh67tfSpu02eUx+Qo/nZ4158Z+wiWpmOffz4DTTkJdm9q0pdAUVB8RVe7j1qZG
         Cx4KVm003TVK+yNoj/OtGcQJbl5U3gq/+CaEHI5358CyeG9evCAdnBwhuSHERuDfcTmy
         rYtvTW5aCQuPX+c/zhXX6nA3xXV7gwnMGWTGAiYToI/pxN1t8C8EPQHWCywe6m5E2SFc
         fS2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796715850; x=1797320650; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/FJTaMOGt02DKuj13SI+BUtFnGPwTvpbXBE2L4ndbY=;
        b=tPpuZX4zRE9sDpdRYNWOy4JBQa2tyAjL596+HnALu86MIUcPYrsFY0HIgSPckwAxtv
         ErCIr/RUKYWWVeLmq9h58UoU300wCWckHCwJw5XINF4s/6vS8L+JpgY0kW4wqMUNFAmw
         j2VPRrDiCO6kfQxVgakWCcuh4QG0aN/74QpH45uzLIpb6p57qlzBbXcv+sjGWRBecr/1
         4mMT+3C4C9qreQpkA3XaUrpoQfgWeVsIaJKXbDDHaBqxTQnH9RV5ukBpjRA5X8UK1BRR
         CWdqBGL633ha+2wrDywR1QnKyPOZJZwki+ti1yRaRMnMX6m2neHDjxmw2wOiqo+MgZXr
         JklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796715850; x=1797320650;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X/FJTaMOGt02DKuj13SI+BUtFnGPwTvpbXBE2L4ndbY=;
        b=kRWBPA2Hqbcjke2QP2G5QvtNZPaJsHcc6knyvhpj27nSToGYhKWbTvq5cwtjFAyayP
         G2z2k0nomJc0s1xzcV/zwvQ7crHZ1tfCvs/e19OHbz5H20IhPobje4t+B+0sfbbG61S6
         DUOJZEZ+rgMsuICqvM9ov27ruBQllXGjbd07sNDcvBBhIQE6/aOS9rvnmEaH9GzguHS+
         RtEHUknQwGKNjeWmLoO2NiyYfHPJdAA4HAj0utyeHAjdtTrlTIvrCVKWcaALv+MFU10W
         eAWs5A1QkVLoA7byRnp20Vu26qxfUMTuMIZo4mCpYNWCKT892fRBcm7YRNcsW0O9xs/j
         zXWg==
X-Forwarded-Encrypted: i=1; AL+hErEht5Ybgmkz2glS+ynfDjOayRLNHw4wAFyNMY/e9llMSvHniucQmKpXK8i1O1dBpRBzgODrP2ZHmDX53g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsu33M2/0GEFyj/12Pjwx/+SJA1jcp/ABcMNELT/YBb/Vfh4jY
	x+romQmyk6oa38zntCTNGvix4/eMyttSFdMfgABS7zPa7gQ1G/0Q3EYFRbS0TKvAvMEOVtOHB7E
	QCO2blU180CAewuD4HxsjKIRLvFM2B2iinYoF
X-Gm-Gg: AZFdTZcm1epAjV9Ny9iAQh8/zSsSj+V17wCYKV1omoqQ4tHbULLLEP35OuNcjs/ck/8
	lOA1Nq0XYo4TfwUP811mym1TS1QoC9tptm9SWwmves3llIvbPbILuHjhaysSeanxx2c3bUyoaF8
	2SuRvyCDsMYvbRvcd8IICZRomLz8tUA7xOl3POwYxFOOoLCSNpPF/6qmwqQGyDfazn6ZewzBjWC
	tLuiKa0q+3MJ7IrProwI5xmtCjtFP2v/ni6367Wjy3gZuAltL+AitB392PpFSo0/Opf6YPI1EBa
	jNzfiTS5517sERTCdAg5D1j6NH9RDNNhByxWolExEk+GlOQ6rXMH3AdRG3dOblTrL60qpA/WWNz
	VBTn3QhMJEvDBE+KsQetdtDwialMvG1dRBohe
X-Received: by 2002:a05:6000:1865:b0:4b9:15d1:46c9 with SMTP id
 ffacd0b85a97d-4d1e23601d0mr26824764f8f.5.1796715850507; Mon, 07 Dec 2026
 23:44:10 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-firewire-avc-bounds-v6-0-7a37a140790e@gmail.com>
 <20261207-firewire-avc-bounds-v6-3-7a37a140790e@gmail.com> <398181f9-33d0-4012-8ff8-42334706b678@app.fastmail.com>
In-Reply-To: <398181f9-33d0-4012-8ff8-42334706b678@app.fastmail.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Tue, 8 Dec 2026 15:43:58 +0800
X-Gm-Features: Aa3M54oS6cBnrN8WqtDhMU1_SHIJar8qBzSEgKs7bx2AtjnCcn57FRS8DJJDQ84
Message-ID: <CAHPEe=E4GUxu9Me68RmOuSpF37t6CW3=sOJ7Pg3kZ98LqBfFaA@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] ALSA: oxfw: bound the stream format entries to the
 response length
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Clemens Ladisch <clemens@ladisch.de>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>
Content-Type: text/plain; charset="UTF-8"

Hi,

> > +   /* The entries should be within the response. */
> > +   if (len < 5 || len < 5 + format[4] * 2)
> > +           return -EIO;
>
> I prefer checking whether each format entry is supported, and simplify the
> parser implementation.

Thank you. In v7 check_and_parse_format() will check that each entry has
a supported type. It will check the rate and the channel counts too.
snd_oxfw_stream_parse_format() will then only fill the formation.

Thanks,
Maoyi
