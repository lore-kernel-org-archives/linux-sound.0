Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796794466;
	b=PphI9iFAXkZH6IyKw5KxPkab3ZbuD9Abupem8c6tH0bhaw6Mkc8V3m1v5afazdcsxKbh
	 n2gDHEbWpzesiHzrdURTnr8XQb2NHpasU6xiFhzeIaEmdH9tbI+6VFtPKTDR/HXzr//bp
	 FTXr53RXJqP5IYSPsjkYGWNEF121GQ2QFgscdTvAojejBZ11m9jcLj+jkjh7DTFfBN9Np
	 CKrysDymhvhnPrmkmbghEblzYnY4BgfbcdsvYrJVxFE09lQNEOpGn2Ecnlide8yu5Eg4W
	 ZhlQH+Zb6CB7jh34XXfeLxodAF9BkcPn8KeILkxcFbJVpINLU4F2Ty/Ulcd1yIuIlQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
	b=y4YSUsePxyZPt32iJuBrnew3/CVIsZjOg+Nn0y097K07Rr5ID7qtWyP+JNNEWnCubNzX
	 BfU2ADvRUKXBfoAdQMAp4JnP0e2DJXgSpgx47n6dT5cn1EK+2OuH0yUD5Jk7PT4mDIbrp
	 6omLADfEJmP/qF0DukuG8tvEWaI6JuxsQ6CZEeaY9tskOOree2jtEHzFpjVgVe41HXG1S
	 2RPQQ1Gd2T8wWN3ENsLAwVIkmLdZeEHVuIrFLB5npvWjq4vLx1j4hNPtWQNuZvxpT+ZMg
	 oHZUYi+lwqk2GHgjVucobZZzPIPiBPdFsb30aK02q3vKUdAMFOYWFbcsCKWBnNlFZTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HofFCWPD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B16606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 05:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HofFCWPD
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0213202fdso3486325ad.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 21:34:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796794465; cv=none;
        d=google.com; s=arc-20260327;
        b=XvlM+2bNMlNw8jF4bI2PUyWiJ9LFQ53N8hiShJmUBbddRIIS2q/czXjmcXgYrnAAzT
         /yGkHDpYP1Mcq5zRKjxtsYrG5XWK6QWQN6GuHpz71mTtnxaH4GdNLzAyNL8TreFV4wgJ
         Mtkji5ptdVrcQTEeyT37R+iHjYhDNomarJW8QgW/+ob6Nc0Dwon/ujNTXGIf+f/+S30V
         VFnoz6gKv94tKf+FT0X5Odeav62RP9IeQg1Hpsu+jjgAZcYJZrUIcnWXFIj/avsATLhl
         68ZnwEpTPXjYXNZqkmreP/BF4OiYwzG/+yjyo3u6A3SiFFpCFviEpuwkTx762UgDiOvr
         qAXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
        fh=o1VsgNk3416epLcEMHV0UeYEIdk+yGNUjpPk+7YiYNk=;
        b=Jy/5avQ6B8Gp5l6GEvWhoFUH+x3xQjLdGHSuqNDAc/3D/qUBZsaOvtoPqiKlcKAc53
         dBZsUShPbHi4948RzcB3kFsZIw0ngdxnkjT1zKqB+DLy2frZcHefgYaFhPB7J8CGa4RR
         j8GjGjxFFJqmWSkzdGJMrbmk/p5Xhj8S5BTT7Ucd5MIPW4VgdYIMxyW/Jf/H5nuWy4CV
         AbyKHxuospLhEe6uYKyI0q4J2LP2M/F7Ms3uKOBSfEOMo7F8OrSxvvq79gl+X80ZvdoX
         g9i7yQkLd2vBVu/Q7M2QrEunI7p8LAs8U+b3iYvKJ5IUVtcROAKvBCdqLKEHla7GoJFw
         dYAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794465; x=1797399265; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
        b=HofFCWPDXcmp7hRaCe2DPsxjQG2jOt8EJyLjArMOnUp1VExBltu8F1yeomOHdn880t
         m00oNLGfUpx/Nv3povxZbJ+usI+heFYipERL21C479j4DAAmKVaiRbkebGLpEBJsUM14
         QSqi1EPYCbMmj5GcOfMlSzXTlnZ0KhOI9bspDD/RAvZKf22kHcqw0G4V9ev+sYDEkwxj
         lQ8nYvr4QvOzIUpwzpm6vhwSwziQVODcuDhK9kr3//pi/BCQoSUtUmYBFoJjlZxEVOCZ
         hzpbN8dNxgoYH9escR5XEzAfCgFwNGpe0cGLBBfCr4NW+Uqd57VZT4Vfgt3L4degWAYe
         zobA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794465; x=1797399265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O0+m2ksKxjP72HG/noxWnmj1cXEmyvn6KIWYHUr9dcw=;
        b=CqNVU1uCh15WALzAzDy76BpXGIC8Je/TjSthyGzwceFIQfCPb6kLy4rmt4U3Z9RQ8z
         8Uw237QrQgwurYK2lMsud80/6c90X4Jkc5Lo3AKJUwrxeG6LTtpCy2HWoOSc28uWXmWn
         OjTeaGU1LgyAPNCYbNc7ruhATj1mNXdWfSbxgvmtbk/YLzwDDA1GAGY2IIN6ECYapp16
         SOgKvtcIF+4S1XJkkF+Cc+6wZKmNm2g9eUATyvaccQhMLX/MiGUekxLRpMa+vr7UHzye
         V11PznaQx220sx3D4gRhO+E8Fegc49J0xGdYwtZCKYdVonhGnW6X11zxU6iPpawxoK95
         /JJA==
X-Forwarded-Encrypted: i=1; AL+hErHTHicwTHKppVmQxPSg+2qtw8p9dDZEAK08CJF2ndW9PJ6w25ozy4IiVLSgUkr17KQnQlefYvwY2DFptQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVrRDFhi+/bWqmsQtKiP3lBRHZEAkyEJ5pUA0Nd43wplAzv8SQ
	ufbpG5f/aQ5WoNIVmwFOvFoksrp2DHiyo1fJKBcq3uj2QUJfWq8kYK5wN7nh+L8smUKgNFyEEI/
	ucGf03BhmJg70y+G8CLkIUunBJaUj+oc=
X-Gm-Gg: AZFdTZe59T/KQ8RJYDGQPan0frIkiX+YBSYY8DHsEfAY8oWKJR+sBAA9nU2ez6FFNk/
	boskF2KdI/Oudsz3PYYhFsRgcxDsUbLLc47fgV+iutm+dbCef/dgFQYrkzkXwWwtwtV5Ey52KRi
	yPh7s8ClmlrjhfEzTyLBfn5LCj/bkc1utmBgK+9UueF1bPQC/dzWLz/HQ8Haw0iL2guyy4/H9rA
	MFAqVD94EOcIQ9+3HKs2zqP1Kt1Gzr2XLpaJoI5CgjFr6MKociinb9O//u+yLWodo9GLuzWaAqJ
	4r5dhRN6XkNyJl5AYPotD2/eQxaXecgd9bFWIT3YLtidw+EBqqFF0Ggb4NDsqfh3XccI2mmjs0n
	H/COz0vt68Wd8avF+xxLIJX1k6xRcMweEcDebCPKUt2nhadAEMsIqnBnviX5bJSMgWP+QXFKxR6
	jnkjdA8b/mupsmt7xNyd2j4z55Uru5nJ+4Q45HSgoWsJVe3GIYYsh4BL956Zh7cBvbKiaIjg==
X-Received: by 2002:a17:902:dac4:b0:2ed:2475:e40e with SMTP id
 d9443c01a7336-2f42c57ca97mr17900275ad.61.1796794464975; Tue, 08 Dec 2026
 21:34:24 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111514.59108-1-phucduc.bui@gmail.com> <20261208111514.59108-3-phucduc.bui@gmail.com>
 <179674396735.6344.15699340291425522161.b4-review@b4>
In-Reply-To: <179674396735.6344.15699340291425522161.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:34:13 +0700
X-Gm-Features: Aa3M54qquWST7cUaQp6RI7bxSWgP5LijojBlNZlCfjyuegKfNd3KEX3rQWIkAis
Message-ID: <CAABR9nGF6sz62W0AEOXq4Fuc589OUtZeSarB=J8RXNBNqzak-Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, linux-sound@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thank you for your review.

>
> > The clocks are only enabled once during probe and remain
> > enabled until the device is removed. Use devm_clk_get_enabled()
> > to simplify clock management and remove the remove callback.
>
> >
> > -     priv->ahbclk = devm_clk_get(dev, "ahbix-clk");
> > -     if (IS_ERR(priv->ahbclk)) {
> > -             dev_err(dev, "failed to get ahbix clk\n");
> > -             return PTR_ERR(priv->ahbclk);
> > -     }
> > +     priv->ahbclk = devm_clk_get_enabled(dev, "ahbix-clk");
>
> Given that the clocks are only dealt with during probe we don't need to
> store anything in the private data once we've converted to devm.
>

ahbclk is only used in probe, so I'll make it a local variable.

mclk is still used after probe though: by clk_set_rate() in
msm8916_wcd_digital_component_set_sysclk() and by clk_get_rate() in
msm8916_wcd_digital_startup(), so it still has to be stored somewhere.

I see two options for v2:

  A) Keep the current approach: struct msm8916_wcd_digital_priv stays,
     but only holds mclk, with ahbclk becoming a local variable in
     probe.

  B) Drop struct msm8916_wcd_digital_priv entirely and store the mclk
     pointer directly as drvdata. In that case I would also remove
     msm8916_wcd_digital_component_probe(), which only re-sets the same
     drvdata pointer on the same device and is redundant. This would be
     a 2-patch series.

Which one would you prefer?

Best regards,
Phuc
