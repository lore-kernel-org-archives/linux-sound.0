Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337105;
	b=wAHYibk2e5EXd5yGaQGmkNtht63HANhHNRIhEX2aFagB4OycoCuZOG9ABcLlVGiq2td5
	 uISVGUmXd8WafHSQulcLZO2wiVD0WmQu+lcDatEXrZEsK12a93VonHDFEP3QJdlsvbQOB
	 dmwu9E6kY27SwuqdPyUm5D1H1fWWf112NNZe/TLbiITv2vzIy4qp+eafZeGl32lun19rJ
	 dzEqtmub0W+pmoDHpYiQ8Mki31fHLknDlpA3axcfcyxybTWQjBcmqNTdyY1gV1/50qPD6
	 Ez0sZYB6G+fXdMFL/zs5ETWVVuXqMplbigsxhl0HppmAOqJUVxDDRcOlBxRzzeDENCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337105;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rhDTZBlb3ueBpXNLv92Nq85nthJSRY17uVD3XXZWvI0=;
	b=mB4wOBJDGeCeB9d7NuYHoTvWT6f536A1WAFDMtc/z0HSf3sUxe3bOuf5PpEf8r6jAiCd
	 BGNzfoQLdWeu8x1niOnVSV5HN5c5oMlQauBCWvN0ibaDtJJZHK93ub491UyaZeRswP4CJ
	 bFc0w3RWn8JlGQW+Pc+eA3ZiehCnuH/yPwKocAvZKF0gDFf5s2DVA6MUWw0m/h5+N3Qkh
	 Z6GerS26fPa2nhRUkARBjOWZI2F4AvCXxL4761+4aS8bxMmvM7qbZZFq0ffC/vYqRyRnN
	 I0go9t4x7UdeL4a/LS2leAeavbP4pSrJYuRLJumvD08vudTe/REYDded2CaesuHzONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FMc3On0z;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C553606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C553606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FMc3On0z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797337101; x=1797596301;
	bh=rhDTZBlb3ueBpXNLv92Nq85nthJSRY17uVD3XXZWvI0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FMc3On0zaCiHE0Jp8M5mtwZhX77tOnOdE3Zf/WUNQJna1+rCt9e7fMVHQ8lX4i9D5
	 XzYA4R1Hh31LjblTHHCaQIswPDXRhVS5edusNZc9+caG85SQYIbrKtxO3ZRE5UDwjx
	 quq+1ubuwoJT7fNe2474ugH65pY70aJXjhIEeIUFMGyhse8GOi4O5KewHxck1e7TPg
	 jzd8teCjavNI8I56y2nh7n9RaP8Lfwq6ZJ1QlGjV1twxJLLZRD7XKNAegOKi/ddF9o
	 3Jqcd8PceSf3zhrL5r+Br1DP1/d2M/ghzZNT/n08XP5Jt4x5XV9hyznx0Ygq/sKtTc
	 brjKTcQu0gKgQ==
Date: Tue, 15 Dec 2026 12:18:15 +0000
To: Takashi Iwai <tiwai@suse.de>
From: ilobilo <ilobilo0@proton.me>
Cc: tiwai@suse.com, perex@perex.cz, linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC
Message-ID: <add202ec-6c78-4571-b03d-782e628d3e55@proton.me>
In-Reply-To: <871p7i4uul.wl-tiwai@suse.de>
References: <20261214222214.256122-1-ilobilo0@proton.me> <871p7i4uul.wl-tiwai@suse.de>
Feedback-ID: 131802977:user:proton
X-Pm-Message-ID: a398b1281bc65b30ebf107f01421f9671f8d5b79
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> Please give a full real name (or a known identity among kernel
> communities) for Signed-off-by tag (also for From tag) for
> upstreaming.  It's a legal requirement.
>=20
> Also, the patch couldn't be applied cleanly.  The line was broken
> mistakenly?
>=20
> Please resubmit with proper tags.

Hi Takashi,

Thanks for the review. I'll fix the broken line and make sure it
applies cleanly before sending.

About my name: "ilobilo" is the only identity I use for
development and I'd prefer to contribute under it. It's what I use
consistently, e.g. https://github.com/ilobilo, and the address is
reachable. submitting-patches.rst asks for "a known identity"
rather than a legal name.

Is ilobilo acceptable for the From and Signed-off-by tags, or do
you need a full name? I'll send v2 once I know.

Thanks,
ilobilo

