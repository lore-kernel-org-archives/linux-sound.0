Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797829621;
	b=OFCJciJ8K5C13A0pO4kdHw4C71CHEkq8BOTR7ytvfALCGGstwdc9Huc04EoL6AyfA0hf
	 zOx4GqB+m6XEB3I6IurQRGr7QMnjjsuLMQh5UgYtXEKhwjkmAj7q2ugLnic471ugv7WKr
	 DLG3JQG8q2kiCr9cCGVmaMXA1ZLxVRF3vlCKb9hKSSMRTQgsm3hxTVs2FoF4B4DhG+UpG
	 Mocql7F4N7g4AddHIqMcLsR9B067txuRZX4l8eAgijk0KmbEYFbW209MOMD2mUFKGOEKN
	 5DUpPFboObpe35te+kMo1417Lqdag+vWnYIMM04tYnmTSax7FNXyEE7CE8vpcpXEJ3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
	b=CTPO0g9HqAtdKgGicIWrbZjQM1c/IlSqKWZj6l19hiqvj1cjAIaP4nDPgDWt8I8g1ISw
	 7UacUsgdroalaRNuMqSoNf2z3PGzGJLk80PfEqpUuEMyYmmDQ5MxQKdQABDhv83rMpjSp
	 DN/6XPp5aDlPqYLOUjmzetBRh8EqxtD+L0h80IFoCK70ZT14cln0gmTB0xeu/hJavMDZ9
	 vxFtfmfPx0bCjAA3PD+D0Q159piCwOyPm1+hqIKTTJ67ZD53PKwZGpzTWcOcSB4zMPyss
	 DTG+pqsHFkKiIbW+SeIYZ/3QovMP2pPHdxAWxQ2NggcE+pcKoGUU4s/ZokFh+RE8uuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A89606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 05:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V++xSQ5A
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2131688a12.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 21:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829620; cv=none;
        d=google.com; s=arc-20260327;
        b=eibkucC3Xn7WJGFbtuQkhYPPxaExgMph4cAfPpE7Qy8sVcvBSoUuIXq1pin2LJ8XxL
         S1DM+qNeDUkv02TRoXbzfEMdznXnX/UmDXIMxOxx0Kq8KCinMUqYHptQmTxiAqrEn039
         IywlPOXEsCk/t5mVYOBqGfRR8OP1eBymiT0ATbeXWg4xo486EC+beuNtW8t6Yz7NGS4J
         5o76SC0940yi/1GzHJ+TkMrbqctBXlH+wKI1deLHbF7sqypFdEL9hGWg7AJBIwdRDYb6
         e5YwfcO/g89yHQuIflECMTaEiPVUIAE5/IVaUPDMBUsDI86X2AEXFcEda90dRFTEFnh0
         zbbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        fh=WQQdfS0NmQqkKlVEpVoTx93rWd9FOOyXeENlcJlOhME=;
        b=UcCgKxwWFEhSwwDlVDt8aJsz2Z9k8m5ZLnUT8GGZO1bJLRPS0o6zOI9S4Jhux7wID4
         FBzkYDlzG96ckSAic+63qyPWmv14mEoZUdIO+DtyM5F9kp/oFTA7JSQQp6vCZTb7rcBm
         6EI7dbX9ndzq+1Dj2m6Imkafv2KMJUpJN1zPzAg8BztdwDFsZyOfjBY5DX4i6yjMvtu6
         s/fs42Z58GyEm24a3ENOm3smYyU7IDfc5zaG59YMfzpcx539TjtblH34DYqfAAv211ba
         Mpx1h9LgCm/kc5mg9/8RbwWsWOg42AiElpwxj5omBC2ViLVg80+UqDPxhOfUblHHgXWl
         LrAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829620; x=1798434420; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=V++xSQ5AOUOnRtDX9cebad593MSM9HpalSr9NT+IbUFNj7sL09lqkOK6nEOieP/XVn
         QqxpRHsuRUfhXTL/xmX/+qAyscCl+WIQIcLLAM4QZXvoRdobFIsQVl16OBKXalEVqyhv
         3W5LqnV6lED7LGljj8EI3w8jEIYnx7Aelel5GTNjw8sqncWrscEoyc9pajjolpenNyUh
         +DhgMi75RCt9SrRHhaJO5q3i9ivbBolosK3qSt+QYeZYxxbOPmZfRW7TU/toDQHqvh1M
         Gwnt71bTaraCvIALni8DY3P3IT38ejmt0JNwLt+MC/JCUik1vcYxRAZElE9Ql1OF4VC7
         xbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829620; x=1798434420;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EmAXoPnvcgaijvo1Bkiv5ga7XKweRu640SolkpPzT3A=;
        b=n8uJ6XPjeJMigvTA2H9ogIFGLbDRbRE9sCuxEKYAvdiycTkIH0E4Ivey4l47ayncH+
         sYd+iD2lGFNo47LJpdvQIlro2PyeC92kWSM9c4rlQ3YnBYOO1g4D1N6/nE9JO/WeiLFA
         wDLmR9rMb/WxOPl/fd2vQA6ovV3msxlf79VI6Cxyqi6syEH6CGuAzIFURLc62fwuFdNw
         zlNt4Pj4IsxRU06PgijKRuqR87NQgJCMF0GVCd8EiVpy8kWGafT72uOuvP5hOY2i6lfv
         GkXHi6I6Euf+KTqa+AjAJRgJT/YEog9zrQGLj/obd/jUe/QXnYwphteCle/SrkkFUxr6
         CSog==
X-Forwarded-Encrypted: i=1; AL+hErEBfJDbzI+3ciVlLayPAe5mr+5y4nyvgAghrN4bCZ5/cuRaiBVb6i1GJtCZj/LwPX5PT9+TU8Sf3qMhaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2Fa4Xsq3JpR2dmN020gjGAyDuOHTlnY3rwyZoNYwHCYOurSLU
	i5c5xsjBNcK7YT/E/8p2q31RUBrHKBRLVgoTjhCpz/qTT9xNCw41UAZSMr73ewPYbB/jRbeDvCA
	7hZNzPVJlD/C6NRZobY0NJ6l/cddDLzw=
X-Gm-Gg: AZFdTZfyJsq4m+3GdGoM6rlQvakFRV0Z27dKxYnpzTxtU9e0F4OgOTp00dcozAMMoCl
	Kg8gMgIBBKJaohz0eLCCVUHtf0am6OEtcm9MCbSC9VaLNzYlIyXCGrbMw/zTMjCRzDzyGInVwmt
	tpewyhS3dulWTXop8PBvArMiWOpa4T5yhuTtu8VcebihwclwpKiEl/vQzat8xv5l+Je0k6L1BrJ
	mXyjb5mmVgoc0op/IrY6IwTig2LAjMHzZjXVsfjh7VlvxE1bIj/YeQ2zy+4C8xV/rDkTYv0/b+Z
	9N58kxdBCub3FGGAAjf6m7JPt2mBQqLZq7ne5/ijy5AbciCdR5ZbK6g9at1p986EyWwvd4rCUxi
	1GkQtM8kVWXKLTras8I9KvFp5x92Q4kOaD8842gR5GPPb27B64A2bdDVjTFWYr1UzKvP7i+My3O
	iYdcLZwDeZTbDYCCDS+rM7BEtihSkrIfbAS4T1bkvT5PHZXM7/D2qOK+qbSfn7DnRwkmRO5w==
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id
 adf61e73a8af0-42cb399a957mr4945480637.2.1797829619950; Sun, 20 Dec 2026
 21:06:59 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
 <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com> <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
 <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
In-Reply-To: <20261218130249.1221076-1-venkat.yadlapati@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Mon, 21 Dec 2026 12:06:48 +0700
X-Gm-Features: Aa3M54r8ioGfjmdSd6dcQH1b4qys2k_QjP9hTMuxtMdeopIchIlmUscqmfpusrA
Message-ID: <CAABR9nF6EEUwfVK62T5nqZy42Dvur9u23bFYq1Mo+gQjmVJJqQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

Hi Venkat,

>
> For v4 I can catch a typo where it actually is, in pinctrl-names: at
> init, dev_warn() for every entry that is neither a known audio state nor
> "default". Would that work for you?
>

Sounds good, please go ahead with v4. I'll review it after Sashiko
has had a look.

Best regards,
Phuc
