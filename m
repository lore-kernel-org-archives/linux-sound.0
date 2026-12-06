Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577475;
	b=4XDkj+ih/+VosDz7cGpKnZ6ug2pBHI8JVBHJcFlFSMY0C58o++zTvpNeyY7+igLYXt2L
	 yE1Bkf02YzpHTYP8lN9ITB8WbBtrNIU/WTJuxH74J0gr3LDK21j1AFI9AE6qYAVLeD33X
	 6HUKgF51hdDKZtu19RDlUwntcPmvDLWG0nfmrLDye+BkY/aM0xEN5k4VR3y1kP1durmG1
	 Lq2HtfyzdMsPcn82EovkyOtSzenUyryS4Wv8WgZ+nVLa4bNQw9FGqh3grie7uI2qBbg2L
	 yCjfTwxBJBbot4Bzx5KyOOMnbJ9HU+I/kUxYp3NHIW7oWZH0KFjjFk6G2PNrsRUqEvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
	b=JSj7SDp01wThe22KWwWooGbapJXo3emch0umbsyR22XEIIMJSdv5OrSiK7gblIOTKNvV
	 WwikB7oJzlU9yzQEn/8UCOhI/wXNSVzyhp9xwjJwJuC1L52Uk9yvo7IGn2/H4QgfvsFiQ
	 nfiOaERsNKhuXk/PP5nlVJtzbCa0NVgxFhJHYByuOc9vzKpsGxiCsNrHvFNsbdlyEpjIC
	 +N7oGCUEms9bsIuu16k/VeYsSg7F8X+gjC+/Oo+oQdZl5LYL8Oq1d5MRgTHCdqMbKEt5S
	 ka4SKNEm927Ar23Rp7L/QA/Sf7Ykiakc9mOTe99vCtE2AHMeZn21kuVvRYSlTT7QAtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybY0KP9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919FC606A32F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919FC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybY0KP9W
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1835728d50.3
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 09:17:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577475; cv=none;
        d=google.com; s=arc-20260327;
        b=MZ0CErNZuin/BWBfbgOffkVHtvdi9v530ZAyK2BqSheb4Xb5vNyh6FknkU7zjGSWoc
         oIBMwRp4NHLJIFoGN4QU5QaDjfrfjcYt7vYms0dg/3bisOMUuNmbRt/p88t20VxZRibU
         ioISkkQ8sFoO/O5XrJ9FDTqrapOm0pKA4b/ctCJu9bj+Ec6jOGxd2trND1+3u0m7s4AL
         Zn+upKFCLU7AWgIFZzbJ/yAYIS/ph2nNVKvR3DS9R2fBT/5L/op39nM8nM3VXBZCUWlt
         YtqyQQxXh9PgdgBakbxezmi9l3ZVZ/LzpD8J5SFZWCncNH4GQ68ggqEmmx5DVS7s05X6
         50wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
        fh=NEXjxQLbEqeFlHpEQKeXiA7SAkZuQO9dT5d2pwIj5vk=;
        b=idUCKFU+15H7yUkUi/XGI50EyfrZ7YLjd/CJ7aSDtoxgQ5tNMJsJ3lXmVr3YThepCf
         J/RmC3q+mHvdge9bxthJbvWA0yyP9HeWgvj7qGioNkrRTAe3lJVQkTrlLVgBFrfhAYpL
         OTokspB3Wqn3s2ZmdXtSLrJj62Qapv42/723JPnEnq7wGuCPDM0zzTkocnX3uGy1pjIO
         eEjDGQin6kdSHQILFPqJlHjrPyXTHedzxkazuBDpIIE8vTTiAC0oWk7Vw5cSon3FkEeS
         SkCVn/u4F5PA67dr9MqkqaVqZsV+I15nvGPLpoYzRMGXuxDqi//MDxDxY/A2j+gqGJ4X
         /a1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577475; x=1797182275; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
        b=ybY0KP9WzZVDh5Jz1CNj/K2gudeIEZXNH6iRlcmVleJLcZ+q8WcMZNDuu7ECYHeh+X
         Csvmu/b0oriVhJyeFdSrJc2gjUAxXpFX4iYEwnrWAgjiTjcSapgY2tDSXAyN6frciB6f
         qHJrz0VFF8turHn01M20zXqZaorsPpTZdu82jgf3uWxivip4ER7jk46JvTfVRfp0NRP4
         WPM9YMQlFegQDJ0qEEM07skFA7SY+CUsiH4PsOzPmxmTLlu311tSyatO5jtIAStDzZSx
         hX0cNiuYDeI+I59EdrLhPbO4UxUbR/8qgLw6FUH0U0J2XiNzPYc1dGHRnXAwGH7vyut9
         v2SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577475; x=1797182275;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vB7+C1AJlfLaJuJq0t9BMSXhi4ogT6W4pFvq5mbCo2s=;
        b=akHpspENWSwuDycbsYaZHJonxC8OKZ3axFaq6oZurFKCnOf2wDFa8/FdhI6qNjKpIG
         nsj7GbdEfI2omAKIdZl8hSvHdLVOJlUPCqrdx+sgGL7lEcIaUURtyfu9mYSGAOXoMoqN
         xeAcWjfQ1OMSWP1kXS8tMWvb4SRljXNXg9zDLEbvZb33k3oWpP3AtZAGnh1uSBNG5/tz
         w3SCNki4rz8iDidlGnfsMOsO7A6SEy5qTUKPZEfusitG9kcHakURwypI5E+NWcC83b6b
         I7bSak9gqQSSkNg7fphq1vJ8bYDvQ44XKo2JjBdqW4o3Qa0CpPDCKawKbIw1oOuYOtVb
         7pMA==
X-Gm-Message-State: AB4q+uGNcJG1yZWhfeJfMQf9ZrFP7lbYwjwuWq5xZAuttmGTC/ng5N38
	QMd8ptHtW+gpSOO2cSL4mrBabuGMmcdiNeyCCwJl46/elJ44x+Kg0WvbTZVvRReadzeIjSC6Ex7
	gOFK86ImFHsvoL5lKMpCViHLKS++vPWc=
X-Gm-Gg: AZFdTZclzXyPOPG3+f5OgaCHXCvjBHVT0sUSagFIOOawS5oJbEQwpYQN6X4bIOVIXFF
	JABX2KvYOT4k7riaZ7Yj03IKRHO3fww1BGfk6zfn3XCC25EwmD8+vumwuWlbuwHEWLGP9xKGkhE
	Xag3N0T9TVqn0BDmX5T+psRFdFYtg+LAS4reAOMTFsYVdYv/7B+QvyX+F5tW46C01vhy242qhVb
	F02kx8MmNKxNqJAlkuOChKNch7L1EHf4k30i5ifS1BzlAMMhXjsIMERc+rJ+4OJvHZl5YRBEiyM
	7T0B+tqWOwO6qhYxH77LOEc2lhfABc9mU0Lr1SCNVgnNodUAi5B9vLTaNR/40rNDgN6T0KUdoys
	r3ZTb5wKknOG6X2a5f8pjJSrZmKNw1rmeQw==
X-Received: by 2002:a05:690e:1241:b0:679:b192:5eae with SMTP id
 956f58d0204a3-67f724364bfmr2874104d50.24.1796577474602; Sun, 06 Dec 2026
 09:17:54 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 09:17:53 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <db2ec08d-f9af-41d5-a361-208432c201c9@amd.com>
References: <db2ec08d-f9af-41d5-a361-208432c201c9@amd.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 09:17:53 -0800
X-Gm-Features: Aa3M54okT9lduxP3TW2mRd56ej8tNMOQZ-3Zh8ATq3Z74Kwg8qzzTQVV1NDlOZs
Message-ID: <CA+gYdc2jwb4Yt7Xjm1KENw+oQupprh4nC3Bppcf7XxAOd=Urhg@mail.gmail.com>
Subject: Re: [PATCH v4 1/5] ASoC: amd: yc: stop the shared IRQ before tearing
 down platform devices
To: Vijendar Mukunda <vijendar.mukunda@amd.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mario Limonciello <superm1@kernel.org>, Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vijendar,

Both points are addressed in v5:

- the defensive !yc_pdm_data path now clears the write-1-to-clear status
  bit and returns IRQ_HANDLED, so the level-triggered line cannot re-fire
  in a loop;
- devm_free_irq() is gone; remove() only masks the block's interrupts and
  the IRQ is released by devres during the normal unwind.

v5:
https://lore.kernel.org/all/CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com/

Thanks,
MuXian
