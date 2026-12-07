Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682296;
	b=v7RqaXELeVF4j0dnvPXkou7ZsPyiQqs8kwyNq0hOtErGAoc99YVBs2Zwlsl/NvgR4YWG
	 m/1nJIDpPkMIFoSgXnBroIeoriQDhAPKpFGaEPYDLAEdRJi+6Q25ScaJAbwDFM0FHyHmw
	 AIpVjKUOBoKXGRSZPaGHvQQMV2yHtNPocPAddP1Brhzzu8DpJIFO50Z/wjIxKlqTqyvIW
	 94vFTbO/kP1ZjeyNHNg58GqVwFuwqXp9ggjIa7cBB4M/MBEKNCjNs5XIPXiF/lVczW0x/
	 h60bn9iq68AgwQ7LXdVv3od6k5VxPd4K4d2i2jFKBBcFjTU6P1YgnmXe1i+3xj+3RgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
	b=pPv0zVTU4OqwysoZ/SspaK6MG2FuwL1Mq5lb6ZG2L4ldBkckumxeywglYplYpmNTh8S7
	 G7xkigkwOPn81nVILh5RiMipM5s3YDQFYwASRaCfOeC2fWDKnzTvm9McXRE36Fe2WmaPq
	 Ru9IW3F72Kmn8/263+LOEFEbGlGpyzUv/RrQmqWYirnpyVbiPy8qA/Iyv1Wp5Bd/Nqa95
	 J89O6fYh/VU1qU+MPu9vI9XuIchO7QKzaYHcf4bxccHCNYOM46ShLVbsPRMzNgjptPq2j
	 whtYnaREYwgas1Ck0aKDJc6S7jlTibsJPuOStaJwnDyOtOzmAs5k4DLxXHynxAHMZ8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TzmgmIq9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1604606A339
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 22:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1604606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TzmgmIq9
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cded3aee68bso161146a12.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 14:24:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796682295; cv=none;
        d=google.com; s=arc-20260327;
        b=dq2O6peuv6NjGja622S91WsIkSyBCpVH2dqoapoqxHa7N0A+uOeE2+S1+D1KRGZ0z3
         bAAUrW2FGA/v60hBxAZVw5fOimDR+JzPaIiZri/lsqyJoJlLjepKjSP9WphnidJ0rjRw
         lG1AQqChUFgSNYC55dgCYLXUgqbfwbjnn+vuezJVbQzOh5QzwQ0e8emQeWCj4IHRyX0Z
         RbapxkdDABP3qJIttnDhYeVhQ0JhBk7JEs+nrXIvB8tUH+hrdtF/ffLTfA5Ee549s6Oh
         wjchtG8ybT9/TMpf5L9mGWq7W+2Ei8GLwXOrVFfKXR8k1UM3GDKnvuitJBKAVBY7NiB4
         QI8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
        fh=D/fVugoh2MI/htR+Dql8sI7RQSkzdydB4/GwcvjIOXE=;
        b=d0MvT/6+uWIotqPGM4TrEARpbmGo75qiPBEsgbYooQVVAakY8YLuaixdEIir9pCY7q
         f4hX9AkKhUG+5PLyiDho2DUS2WBC5eV/6TYfzhhCIKUx9yFcaPvcQfDCXmUar3biNPww
         Av5UbfAmhEnMW5pTb65A6g1ZqRL3wwN0fGFS0YBkGQaigvQLmH4JvmxguAc4a7cws/wB
         eP/CbEUeyMP7b1g5yNGzYmQFLlQvqzGyXOfDyBuwcQhf1kd6b7B0my+BWTDxO9cpYV3L
         W4DFdXfOy+rsoUfq5zlpCnDCVZuc44UJC2D5Yrse++VohPCZSihsYUzwK6H+apERNIVp
         ggWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682295; x=1797287095; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
        b=TzmgmIq97QkEEe3PxE42JJRnoKKSKs7HC8AGfEPlVmrM+Udw6e9Dc6Whff9EQZGUnF
         sq250gCLb1HnGahEdj0lMiq66NlurMNKSDMSftZB4QdGg0iMKfF3fqe1pVXkxkzDVKvh
         M/hLNnqspgS+t0w7hiknN0pvCix64EkzrMws3cerAI1a1o44WB2TWwg3twEl+aKpgj51
         E4deWdGJGbXI2sDVxa/TQxziaVmHvVjj4KkAfJ+gqkmi/tLXRb5J81/vSx3WExqhL6z9
         oKCENh2TFbbd6gcKaqLgXt0AvQ0XNbAYU9VoASP9TMEXuyTf+tbkrzwvyD5g92wIyyNZ
         3E8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682295; x=1797287095;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
        b=vb79oArJXhpMAGH13SUdZKoIVDEcN+LWSHsWD6C0KfLcLaEtC9plaV7bxHW+8AJ8qH
         vtG9Jgsp+KC5gUaLELb0Eg+5hK1si2B8CHA7NTENKBaT8hkWxX6KYFXRGRBgJFj076dl
         pHSmdA0DT3/3MFnsLAyNbVh1YAE3Mtd+5bWkWstIJnBLPf9whFP5HfkqHXbkcX24AAdg
         i7PCuT3dr2IjiHMDhlqAKDbxxkHph90KXnQD4CjTj0AdvEeEkmK78u6hEbrzo29XSYqC
         /7nc/WKzIssBAY7KGfBH7wAXhljGKLrlNLFMMEUFi+zxl6qLGpxAQ7iFKK+7ET/t9GPw
         EJXQ==
X-Forwarded-Encrypted: i=1; AL+hErHzTfsvkzdYGlKM/7xEt6Hl0FQJWbeLBDV15XaxxvqsnQXRTMzD2TBLSPFRq7ZBLhQfkE/ntz0SBU93xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4G00dbSyaJKT1Paaahf1j+Lz78fH+kD1qbfrncI+Qhe9LZxRi
	gaR4Ynnr6t4hZpnnWjuKTGOjo4GDYWlmyp209sOeb0dqtZ2GDD9FtUajwUddlV2JHURAUtoM771
	Lzi57b7z8HZUW7UoKC/7ZDTi/F/7qF7o=
X-Gm-Gg: AZFdTZdm5qMedWtvK6XlYWdPkcYHTXXyCTfGpZljYzErhusT2ihnlJIeSSKwW8v5NVa
	ojjqwkP+r5kRL4+13g92G3wKHP3elT0yLIljF7W59jR20BvZ4VEDpDltFdrQl4ASRU0xemEX9eT
	mLllepen+NN0i16rL2Ngj7S6zD09cORmRq1P91zttkPTILC8B/1apWVvDqrIMJ2b+YhuVmE4/Pn
	K1Chtga3YbBcimzRCavj4/Qzbsqh6vtVNDBdapzbUklnR5Y6cgqGUWvORhi78IPJRHLahwVsHWy
	ETifL+vymCudfPdB0WFXBv3RHrK5xmKmn2u+PpfGR4Yz0dUwfLR/xapczZ+NIG80l2yni5s6LBC
	W8T5DVWtWfacSpxJBlnXB0y82q92vaGpu99MWoDBSSH8pO5TA/nEZP0vrUVe6L1Sd+OWnWqZZCk
	Ad81iGewtHK8M0guIZU+VV3HWpmdF8UmwdQ8xx6N891n02LoJ8MZA=
X-Received: by 2002:a17:90b:4b11:b0:3ae:3e9b:5265 with SMTP id
 98e67ed59e1d1-3b84bd607bdmr506265a91.26.1796682295118; Mon, 07 Dec 2026
 14:24:55 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-3-phucduc.bui@gmail.com> <axa66pNFekOtxKrR@opensource.cirrus.com>
In-Reply-To: <axa66pNFekOtxKrR@opensource.cirrus.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 05:24:42 +0700
X-Gm-Features: Aa3M54r0jGL_HWfWh_0IlFEEBjPx51HqGUQ8McVK4dTSaCoCAeQZywFnTqE2P0M
Message-ID: <CAABR9nF8qV_-L1zTojOPuY9ozD93K96VjSC5vV5Dw0aTE5u+WQ@mail.gmail.com>
Subject: Re: [PATCH 2/5] ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Mark Brown <broonie@kernel.org>, Oder Chiou <oder_chiou@realtek.com>, 
	Shengjiu Wang <shengjiu.wang@nxp.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Support Opensource <support.opensource@diasemi.com>, Linus Walleij <linusw@kernel.org>, 
	Cezary Rojewski <cezary.rojewski@intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
	Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Myeonghun Pak <mhun512@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Wentao Liang <vulab@iscas.ac.cn>, Tristan Madani <tristan@talencesecurity.com>, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> This isn't quite as simple as this, you would need to refactor
> how the supplies are handled as well. I am pretty sure you can
> end up getting a unbalanced disable if the pm_runtime and error
> paths clash.
>

Thanks, you're right. Reworking the supply handling properly will likely
take a few iterations, so I'll drop wm8962 from this series and send it
separately later.

Best regards,
Phuc
