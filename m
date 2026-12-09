Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819977;
	b=PeQoeVu07i+aiUAjG4LkH+VTJIyAl1qcW1MDnVCvNBgO3jrfsOU90ttriIAmMLjTMvdj
	 zCZeMe3YiV6EHMloo3Ol4X2zWqcWreody4BUMJ2pYk6L9yhT/muVchtW9n+7fp97psyXF
	 r8NYfzxSZHW10qd14zbUklOirZKW01wfQ7P6vFQPOWgspbN2Puw2WmfWhxAcUO0BeW72v
	 xZEYrZSqH9jPrFJyEiVaewr8bRMwitw6D/ciThL/WD0Mp6ZZJiPxMJgv41hg9N2tZjwhl
	 G+I+QABIm2wbAQXTLMX2VOie+CVfVo6ptEebYJ+dl4TqXAQmxWsWbt+9ZQOo9KTmshQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
	b=33UR6DKau7T6I+cfkV97HpbcteWytSOm7zWw2jBMnNeHKcE97oYYDMYdbVm3HjZ+qcZ9
	 ozJwOzeb2RG4vkIcMsXoaZK2/LgvYk9q4VY8y3t5BgvmNbGNQYKgFC/mWWRgaGVI7OQxn
	 Ay5rnN2Io8kZ6ojSWLQaW8eX0hSuet0AORHU0XDoOzmdaZL5C+QEaTA9fsl0GZe8Mzm/X
	 Bc3iW24n9t3WwxDYotpqBk7JPYbWrmH0ZgcEfblf/h+qPDLx/VwAld4u+GPHT7KtvG7kT
	 hCABYD5EWlEt3OsRgEGpX7LOgl6ao0jF0jmSaz4BCkVgOSrmpFLVcuKqhT1PlzucG7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XJKiTtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB88606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 12:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XJKiTtT
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so373809a12.2
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 04:39:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819976; cv=none;
        d=google.com; s=arc-20260327;
        b=CfZfCD9OullSJ8AZ0RJD47wMAlGv+jsOJGD4hEXsTd46WFOd0G7+YI9tMBnx+NYB7T
         xDD86irXJ5awiFYEe+Vm+pT0jeWZr9uJUeLP0xZxsH7v6JSDO4I3mM289ANq2K+KXVIQ
         JjI7DnceI7Zm7l6wPQJjeRuducYOVqe57MOLKH4Y74KXloCLIYMPrdb8N8YSB7V1lCbJ
         wtEC9Q2MAu+6eKQnVrZdkzv0/50xSttWn9pDkDtvhhG7GmfgNi5N07EescsT07WcFfrY
         OiEwuMUPU2fupW3hvSLzeauPr8l5K0EIEtJtjvG1wrriG1dtzSSixqe078wGNS6/aJFg
         LLLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
        fh=dKRgwCZHvFBMD4Ee07ELZQd+VvkrLDmJ1oea3svQT/0=;
        b=QIJVZVYx8Iw9nmYZkYaqcm0cpMn7JH7Es2Pt9HDhVkFy5z4M64+IgUCfjXo68tsHuV
         8p+7BcWsNge8VG67VNTrznEDCSlF0JqgGzuRET3PufcEFskObW3B0SPvRbFwR5GtdNOd
         j3UdgNK4rjXDfx4fmI0KiJuhanD94CQ++pVaJSiOrW1PS0i7NPSNqOtubwBRPN45nc4o
         Q9NQnFD3XyTn+iPgk/XxALrm/EcPCB5uf/I8U64o3wUQKALG24KBD0xRuoF0xucfnM21
         +VPQhLLw/TcgZ2efNU5wTmDgbQJC2u6bOqXEv1VTodU237508OwktSdZt1pOur7BJgjt
         ASfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819976; x=1797424776; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
        b=0XJKiTtTXmJ3TARC1Amf4ui1i1bb0YgEsvpLrQdXrPlZecY7r+gChJ5jc7Z36Iy1UK
         iJl7pqN1llDJY8vKVeBHu2U2LfmcXGQTgzaSbLcb1PBBemsdZbdJCgK2unDb/ZX5FkUc
         pl3pvFjr20dPlHFOfIuIkFnXvkolhcm/08BN6pkumqEi6OKFcbAcReMVj/Wp8MWJrvHc
         3HccVT6nUWEdYIekWjLtwAnEmeWjEGkDpYa8E/lrmw1XlcamEJOJph1Ft18bwYb6Fx3i
         BEedF0OJVIKnfpvJKjrOZRneLLcIg+j9Cn6qlK5IpPtlWtxEAmCGrKgMPlduEF9toGJU
         8HVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819976; x=1797424776;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+rcw11tiCQEi7M7xbJgRvlFKY1P2xPGZ+UWVMXrJbY=;
        b=0mX5yIfxp+7T1/Dop2W0UtCTdpvkjeofcZQ/4m63So1Ty88GgGMvV+DKPHXJ9vZa5e
         9H1ZoCIonHUPAgjWIbxHzSunHK+4GH9EdtPrxehB0l4L0PUX8A84Xi1SlcvX/dwDwpel
         M1jnrGQtS5bgIewWTxW7iRd5VNXs3OIQ/08c5F81EJsZsYDt3ic6V5hrFoJchRyGLqOR
         Vcz7jYna6rb1DNk44pRX2wrovUrTkoDlty2u3spD4ruvTfXckTNiyMNyb7TYuxGMCupo
         Z0PQKrmgWJyW2jUaSkNUcY6RUVMbrQ2tDVjhChHkQv63gst18tBoQY5MpppaZpztnywv
         RfWQ==
X-Forwarded-Encrypted: i=1; AL+hErGKUjn2odw995TwfNfCORvefQn0Uvtw0Ve51C3FEwCqeIlYm72xaJCljUFpjFJqUemH24WCJ8Cfi242ZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8f8LZoVuo+3iZmtrSYiFGBKYpLtiOS58vDcWmry6pevkFR6zvn
	SWnCJ090m21QBoAC5YcVD1u2xmcnkwt9+1LfaWcmdMQG3sjFLBFIIEH8yMezqqmrtSVeS+wngfg
	qZktUCFhuWWjDRUmsZiD6KOWLmeKWSoA=
X-Gm-Gg: AZFdTZc3RMC/NAn+m0zOz0OvvRbHGN4shVWl1RnukDbUB5u4+oCD5D592eJCdgKoXzx
	W0YfhdhYqDkcw+GD0ztXkKoDWusX3Lix467asZ3SgnFNtNiEb1YipPftOUqFn5l2NjlP8ZAwiMp
	mfhCFHPR3S5a1p9SPWyELlX5IS7DpnILdJCSmBoRGbS4iXDtnQdJGQ51cWbCmnPthaJ6ffhBk+6
	7cx4DhJY7U32AokFGLHbc+vha2DDnBdNdz7x7MCP8jagR+8SH5GG8jB0N5fqUiMj3r5KW/n3/Qo
	pFX1B9Rg0s2X+yfOptmV+ompYBPWzD0oNJ8jb+RRWVXzPyzExC9G5hzrTyJQr7nX7PM44QBbdf3
	UQ/EwQmbI71NEPi6b/W8zt4ubh2jmG5mpIQCDFS3+zx9bKY5xf+huvyY2ulF/7BNtxxNt5CDwpw
	LssY8jufQM1oLLwoCFRmtnXaUyozuZ1CcU0Vu6nCIpVJV0NNytynI=
X-Received: by 2002:a05:6372:4590:b0:3e2:3392:5421 with SMTP id
 adf61e73a8af0-41c565bcab6mr3103228637.6.1796819975882; Wed, 09 Dec 2026
 04:39:35 -0800 (PST)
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
 <179674396735.6344.15699340291425522161.b4-review@b4> <CAABR9nGF6sz62W0AEOXq4Fuc589OUtZeSarB=J8RXNBNqzak-Q@mail.gmail.com>
 <6dd23314-8b50-447e-a8aa-1b3aac7bd841@sirena.org.uk>
In-Reply-To: <6dd23314-8b50-447e-a8aa-1b3aac7bd841@sirena.org.uk>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 19:39:24 +0700
X-Gm-Features: Aa3M54qOJ0xswaoits8Dm7DTeSBxgMQ9SUeikvV8CylAKsL_uv-dyZeiCRsJNXo
Message-ID: <CAABR9nHzAR8VZBimLS0qyAGENcP3O1fBc3_T2KaiMvJE9vvAKA@mail.gmail.com>
Subject: Re: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, linux-sound@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

> >   A) Keep the current approach: struct msm8916_wcd_digital_priv stays,
> >      but only holds mclk, with ahbclk becoming a local variable in
> >      probe.
>
> That sounds good.

Thanks for confirming.
I'll send a patch following this approach soon.

Best regards,
Phuc
