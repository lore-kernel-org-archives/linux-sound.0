Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797664278;
	b=OX0FCmAR/qrZozMAeWk9Azm1OeLJjK8VR/yaYUIpqSrmIlBarPX9rH2U50a8ypp9pqTK
	 Z9Gl8UD4T265bsaZTY1wLKJOKAlcQJ6yv3S3J/2M4Vr489jqJu9VlIVv6J2ZIAfZjcE/7
	 2khUhj0tu/4Oz7KIkRcBUinT1Kz9jwgDOrfT51Vs6fV+LRuKAsy4CEmxDSPiSZN/fk6NV
	 KfSn14ouQTuN/WdUof7VK7PgPnnxxb09THtxmKGn18SQK1YV+ley2qpFrY0NqDe/dk2ls
	 9v1KWJ2FgyZhrIAyW1p3lK/ad1ox+f6298Dp4cffMN37b8BVJXMKHNvyWYBYq6EZBLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
	b=olOTIey53LvOIYZPwMQjqVT0krNueOewrP6NDq+mJAoSZwo+zwPzm9WdKl1SCJfv2XgO
	 YN2rcu3gAXv5NS1PmfPi5xv3XEpVDM0XS8EY0cRnqM/30R52QN7vhajS8jDJOjdiabfZy
	 KeJsBIM2fa+YOB5yfu5Dqf2OmPk1lAZIGjFU2WOukMKvKDQCDMya20S/71CcuSNpUsvDN
	 fsFy3PNUccu7jZuC/Fx6UDIhpsA5Q6l0+T+xuWC/XOy1VMoK9Fhxb0uR+br251qL/dviW
	 +j1PridgyaX/YxGl82AfVy9ZK9D/bej3CjSeSxJYMSIfi/pNfxI8zNB15tOJQkL4Glg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdEqYemW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16A9606A32D
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 07:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdEqYemW
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3411489a12.1
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 23:11:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797664276; cv=none;
        d=google.com; s=arc-20260327;
        b=A6XZRLK5dU2OTzK3+Ug7daJ/zbw+Ra+ZPd3n6bQeZUE5KiNjANEyTDH01VQ/ZRrfcp
         FGNP4ObObJHMRtkjRhHy45SMBrm/drdhoS/FQm1Kl5RjcfvUhRVsVDe3kuykY8KuIT93
         oHCnFcLvBGy4CQJVN4umf2SKdV4eDkUPX8qtNCX3LHEK6PSjnuq0XrB8E3DKXL56Dm+z
         8bymScWEZ1BU0oDT+diVePmF2XGfHk+m6H0ezYAXbNHcI/uEsxHw7SbPBpjugeuqdCF4
         azqM2MYhU65WlE4G9/1T+OY0lr+3CgLhd2OSyAbR28JOo7GeNy6B0fTBCNtqAAMdIo5K
         yLMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        fh=UL6U0euCtuBgjR+VaRz2qu5J8ArQQQLmgFoLPIbHTOA=;
        b=kN68Jb8izOe1UTVqEAlVpmLuz7i3S+2dCoeqd9GO4bhEMGF2d4tTg+h/b+hodFcBNA
         txf5tZt/9rGC4EXuRb4UHp3kRmUg74/jW9SI4BInk47wvROar4e6AKJJgUtS8Wr06S72
         rLJIfDU+FPyYsQzKPQ9qjrNtBmTMVj3Yr3qolAe/tHDVj7jeFAus0kKUqR+lLEZxTMOj
         SI1I2RB6zlXfA9AjqWvA6kTWc4i+u9nNvdGYvHGPtmT0k0tCH7v+5RTqWqvYTmgZ3IfT
         4E1LpvK+2b3fsYaAiKsGdDLCuJsJG8OoKXemXAjWwFX9Io+lgOvKOh2XukWMqWFxhQ9L
         2/SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664276; x=1798269076; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        b=YdEqYemWwk4HpgRLnS8AHxOiKHWHqLoORLDLW7BScluAFq+giUaoOdV+JIS8hFitRM
         zeRE5pIe4H7rUmboAsQHCalghdlWcHt9d5IBQIj5ASFeHmok1e80/Xt+4Uh+YyHh0hhm
         +svi4y02V7oU8iR2Odiyh/H3R3LfXJjceAl7dRQBoHhxDBhg/+uV4JIFi/SNoEopgNxL
         2SpuNIT4KRHEC6/2LdsM/J1qKQ+czW6XSHfAUi7fKX68BSSOV6gzr+68+0YFSauJN1q0
         JXZvmNGBZmQp8UDcdvPUkR7ud9HWCDEUTOFWN7bxt7UC8A69gPPy4J9Az4fSUrn1O0T6
         RRuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664276; x=1798269076;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mp0op9cV6OBgqHdVDTyDkgkbTh/5GP6wLayO5qCcqtI=;
        b=uMg/MnGJqXM9QLSFp5MHnvoFGcTEZn76tGOzejEEOkjhdeeGVt4sGF75DoictYYhJL
         CQQ25wa/BpIQWYL1YRhJIncmyrIaO2vgbQSZDnMSWawMHp0yvxrYoC+0m7QqJCzJHFIZ
         6LGZDyqwIUlx39S7pCKGitnJ38tHUBKEmkkrOLSRL1bGS72QDO1jWhPVkZtQ9GWq3kfd
         ofw9gq5GwRiQ+ofomdmioSt6OD6LSA0/E2kmnIasWd3ccIKwH4UvA5b/oRBLeI78/xyM
         yT83I89xstJoTUSwvxzCLQzCEH4oskZJeF5uXEpdBRoZblAI3dtBM9q3ZYDFzoxxBHdS
         7MiQ==
X-Gm-Message-State: AB4q+uF7HRqF6ThYFpEgoTepUmtpjW2tvB9rUXXHigsv96vUC8Am6GM0
	oUT4jvg6aJGA3y/LhLYzq3rEsM3919hZb+IEiZ9gistLy9CAsPgjaIWYz+7EtBbFmukAh1RuHU9
	C1UYerF7ke03HyDBeVcYhOjdNpJW+YoUb1aUydtKGcrjI
X-Gm-Gg: AZFdTZdV0hDe98xGccd4Z9uxvEDDbWwF09qTzuNltReT5lS/TaUqGE7w4gNw4WaaF29
	jnbbI6GEzEuh/1fa2uzZ7+teHIqI8ZgnYtD72DmNM+YJbLXtqgv4gCbJScnmMKTXOGXKsRARbl1
	WBOvyDsczlAEZXYcBAbP4AMpGC6ZAu9ipN6eagWU+n+6q4aoJtEJr68a2F3cPEkZRqsIatmB0Ew
	cJsHoCwFpavpn9b4B5hGxk+4+ziYTeBUgvkxOo2a7KL/4FEbdMWp5i28b+G+x93biwR80+Nom9w
	RIG0zqx15jLBW3C1HKLVTLqIBOYve/GGSy7fALIztsRh/Qya6ZZ3mYd9c5eHgDT9F6wJ7mm6fS9
	6SkcvJbkUKM/J5ggplOCbO2FFPIEyS7MKJMLOIOyTIZ4FZzn4hmQmZ/ZXbohfJEfVE5CskG8kn8
	OxusSvwAg9kTLvAs1qzVgLJhJs7vhuQVugNyBy
X-Received: by 2002:a05:6402:2101:b0:6b7:221c:beb with SMTP id
 4fb4d7f45d1cf-6ce5e5e9868mr310870a12.0.1797664275874; Fri, 18 Dec 2026
 23:11:15 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218225909.8647-1-realbloodik@gmail.com> <sashiko-outbox-278752@kernel.org>
In-Reply-To: <sashiko-outbox-278752@kernel.org>
From: =?UTF-8?B?0JPQtdC+0YDQs9GW0Lkg0K/QutC+0LLQtdC90LrQvg==?= <realbloodik@gmail.com>
Date: Sat, 19 Dec 2026 09:11:04 +0200
X-Gm-Features: Aa3M54oTW_nRa77dECQjCa6xQLLCGROFmqCbe7LnwsRv5WPQv_Kqx-XxuF5fViw
Message-ID: <CAJP3crWEd20zk4uaEZy+yBbeMdvOG89x+Wxzwbudz2Ze5yfH6A@mail.gmail.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for HP 255R G10
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, broonie@kernel.org, Vijendar.Mukunda@amd.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 19, 2026 at 01:06, sashiko-bot@kernel.org wrote:
> Is this new entry in yc_acp_quirk_table[] redundant with the earlier
> Hewlett-Packard HP 255R G10 entry?

Yes, it is redundant. My machine reports DMI_BOARD_VENDOR
"Hewlett-Packard" and DMI_PRODUCT_NAME "HP 255R 15.6 inch G10
Notebook PC", so it already matches the existing entry from
commit 00aef6b609bf ("ASoC: amd: yc: Add DMI entry for HP 255R G10
laptop"). I tested on 7.0, which does not have that entry yet.

Please drop this patch.

As that commit was merged without Cc: stable, it would be nice to
have it backported: on 7.0 the internal DMIC of this laptop does
not work without it.

Thanks,
Heorhii
