Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793234;
	b=OoQEOpm704GeRPbgWiC01SdpMdKcEFRxjNph9E0OKfA5AG6nsgvXgFyOqSEifRucvdyJ
	 NDlc4MlivQa1qoxjfZtQeC+uJhgKvBvnIxZvYFZN4ary/Ta8menDNaZISmPlR7yuNujf0
	 zS8V+DSbkAzGtRjLUK4OzLZkffFCNOugLSC9n9Eg/Mr3sJeJ11iUMYQjmsq0r9N3NnxBp
	 Oz0SoDVXb1pPN+GOmUqHFntze/3ls1hcoEGAzGdNiOk8FTsC+3/9vJLDT1TeWPSrgKFqH
	 YdlG/rMUYFquZ7E9fpWlfwT+2I2laWtzw6+UhxkYp8eu4WCJN2dPu/4mtzzHB6hw4GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
	b=bOqW6l5+BvkR7fkSvTHPNJaut/UtZek2eMVMBSpov/lPXJ7McoAfLZ77NHKgzRMwgmf9
	 bL7hpFA8zOJrKt3PVcGObAhQ8nJHcH+y824FRWLzFvTxUBVXiLPA9xF5BeHwprzF4CMtQ
	 y45XfcVm2qhQ3D1cwfYzXjP8A5tPyFFw+6mfd97dRgCQ9QeVQFZvXq8KkGG+rACSHsmw+
	 WigHw0vvCsHGOVFEOk30s9u4hTyTBXxhOoU0wWR5xFZbIkN2x7l6iT1u3EOrgfMQZJALH
	 YGNSkZ5V62lqQJHHQlWoJqMKsxBA9MuCI2GQN5ZSFpAESOwueL6vee1ITKrEYnk5lGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClAtu66O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3B2606A320
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 05:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3B2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClAtu66O
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f1a4443407so2014325ad.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 21:13:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796793234; cv=none;
        d=google.com; s=arc-20260327;
        b=ftHipolf0FMjPy4mEOUnR/Bb8t3W5VnuFRjFwu834XW8mQPJrfquusBKUX8cmghaGP
         08JDL3BYc1hUh1Dak4bGoPHPrQZBJMXl2qNIsmlu0dYkWEautuaV7bAOqxsJ5kGaCuRe
         N3G8UCSZAqE6thZ2BX4I5LfIvRtEY0UbNal7DV5yWnLZUx/mzfHdkG7CffACgfLS1EZO
         YyS35shDnHXwUE1JVnnlJQ2asuGjPsLQwvVw7fwBcHwnt6I59xY+feSEqRIJrvoo+hX3
         8rGegrboWeo7sW/d0SXJnmLshJvDPLOevclP5IiunVotxJZ1tHjA8XH4EEJbptrZ3lMe
         pSaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
        fh=Aa1zGOEmqhyX4nPMsxowKIJVWJOFVpwKP1mseOII1BU=;
        b=ks8R21GpXr8rx9OepE3f1wDqHXuMmZAnYMz3HVnNaRNvvZ3yhtYxIi4rg+JBVbdjXr
         fD0DmfNxnb5ntnTxIUw6CjvOQw9UK9iWe/d+geLIkKuz9y2ZrL18vK+uqWpXE9rUZCcK
         LR8ErenCj9jvF1PbhCiXaw4EULIsJfS4b1pjw00IjvfnSjjYkr2W7wSu4Vd7GD5OHxqZ
         I5SLIKxYC79uhW3swy0NCln2RFaC+ipBVfioiRHHlhJneW923fdCZZrKolceY968Qj8T
         d+Qpg+I0LC2vM5SbbkpvFEntL2DKGBWxradRMfYVTLl5a/BmMpqpO8oLFbNFXoIyHFBj
         DWHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796793234; x=1797398034; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
        b=ClAtu66OpyWDNdgwLqHk6rLHthZagt35eCyvzZpT7K38+wfWHK269whZ0uLIJw1XrH
         QhH0E+NJzT8Kfq4JvxNm95v/Ql4yC5bSSklMyuac+qKWpRQBnnRuOxyujPvfuAGCN68B
         YYrlYRhRd9vy4l8hJe9MKOGEEkauzfKdg1nYgghPpzEo8j0UB5KMvhlJiDrItEOdI/V5
         3NYF3e5GovGoYtVQRKRPKg6/u0t79pRKK5LB8iOsVC22qcV8n4wZc7WCjZef7OlpPy33
         jC+74uOEpm+Mu8K5JcCqtg9JAAd0CWtggbyEqazro8rGBHBRbs4om8gSf4hmBl1W25Gj
         hj7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793234; x=1797398034;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qf/P5MWdjNikYpI63Vj5Xv1vs2LVxcGuA2wkLECLHBc=;
        b=I4hzu8kqYHd3g1yV1r5ken8WMaFPR5vYHW/c8bq7lun9ybvvSYneUONpjs5YDW7noV
         JUW2d3hQDClQeh5SQfzCueKryx+39/M8dEl1UxcEneDCVvhzfctabPf4TB5OhBMnR/HG
         5jE//cYvE4tQrL6B/YEBALIWmbxtN6XqYi1HDviVO+Ad8PeZLwd4jpa1RArv4UPOf0aO
         KeLBlGB+YgLUilTsJPrHjY2tluKYHWn4ktb9kH+N7+W0NuQ0e7qO8+XIAVFkkEzmqB87
         cB6phmhod5gSwZezGVgaxMN0z0GqzFdNtt4WPfw3CxWp8Xy1nGGlOsbh22V3TcSMJqQ8
         bUpg==
X-Forwarded-Encrypted: i=1; AL+hErFh9xJrD2MhBrLLd4VqmDXz4aRDUWDqhp3/hrAO+Zmdemg/16M4PSRMSp+6HMwk/iZpBf2ABNF5wzGZKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkBRQ5zOoizul+2l5fhSM0K7qV3QdnZdbSfHYsG62k/A197DC/
	nnghGepgGiHPuUCYzWMqHF9pfSEUAvLaNW/nfNrPn85zvzM3BNYM64GT6+yVFEZSjHGBaCZs88C
	ieki7VfOTivd1KVBuLZLkl5NKgbGOw3Q=
X-Gm-Gg: AZFdTZdYG5R1Bei9Y+LkFcuD4pC8ZgFiRWS+3tMTdg2Wcq81aAw3V06Su1MUwKN1f+R
	lZXPbC8shOKNB4j8dN6deqbCMwwSGkjGOJqEcd9u/F1Vu7+o9w5t6KF0KvTkELWAZ9AMO911OjR
	G/flLgsjNNsL1KkoyhxF7k0gJbGQ2TbtWCNzChvdYdd8nUnFSlbivCryQldNMb2fibklg48BcWX
	JwXADu1if94I4nOs23HIBuxn1foDf9FdyPrTiJuGFax95kIDbcTTZMpeY8VVrZTLgQ1/8ltMLI+
	SVIJxkm6oyxhnWOhJfK+jwbqSZ5lCNQZ/UOJv4D8M7WE9pbUvp+2hq8liYfvIF7sAU+6GUw255V
	5xHnHKXES6/yEbK1JqFylwpAQv4lmtrBg+cvd87ev9ZnRUr0fzILMBycwIUILOWu6G/u5R0Z1gF
	lTr4sAVd+xRUxmgpX5ytqt/BzgDuHvTidEJ1MRF8zukKWci04E
X-Received: by 2002:a17:903:3903:b0:2ef:e97a:917c with SMTP id
 d9443c01a7336-2f42c33e808mr16230045ad.5.1796793233754; Tue, 08 Dec 2026
 21:13:53 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111208.58926-1-phucduc.bui@gmail.com> <20261208111208.58926-7-phucduc.bui@gmail.com>
 <179673577059.6344.4425470136811015300.b4-review@b4>
In-Reply-To: <179673577059.6344.4425470136811015300.b4-review@b4>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Wed, 9 Dec 2026 12:13:41 +0700
X-Gm-Features: Aa3M54pOqcck27rHZIpsKbFzddSeL89QcYOUtqkwOcgaJ304BBWYWum0m0rSW44
Message-ID: <CAABR9nELc5ZcES1i7GNOdwTTSg2BjN0+1P4ZW-6sYvs1S6RaRQ@mail.gmail.com>
Subject: Re: [PATCH v2 6/6] ASoC: fsl_micfil: Check regmap_read() return value
 in IRQ handlers
To: Mark Brown <broonie@kernel.org>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
	Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
	Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

Hi Mark,

Thanks for the review and guidance.

>
> At this point we've started acknowledging interrupts in the hardware so
> IRQ_NONE might not be appropriate, and if something suddenly causes the
> regmap to transition to cache only in the middle of the interrupt
> handler that seems like an issue that needs some more careful
> consideration.  Note also that we're not checking the writes we're using
> to acknowledge the interrupts which
>
> I think you need to hold a runtime PM reference over the interrupt
> handler, anything else is liable to get too complicated.
>

Holding a runtime PM reference seems like the most reasonable
approach, though I'm not sure whether MICFIL itself can raise an
interrupt while runtime suspended. If it can, returning IRQ_NONE
would not be quite right.

In v3, I'll use pm_runtime_get_if_active() and return IRQ_NONE at
the start of each handler if the device is not active.

Best regards,
Phuc
