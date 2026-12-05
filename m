Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796477815;
	b=jIhSYy0syrk+8drrS3oFD/HBg4YiQRY6rsJ8FmjOcVWolcNzaIJ0a2/pUswpHLA4Mq+2
	 nCCskvFA9/VslRhWGx2T7zdQEDWAK6m1NfupuLEl93FLGkUqAogzMLsGJ1bH9jnij02D2
	 O2eQa/4RPvpoJ513ZhVfi+VSLZlN0qqVQDTfBY3O/343xogFn13xOiM8Xn1daM5WetJa2
	 /5rlHFDXgAXp2SPGBnqA8MISFIN8V5Z+pTgipg2iwziOb3/2hIkCEyuW+B1oz7vjj7wPt
	 uXmGlyxE30RJsgjqz/Bi47NBzHWIMVhN9C0sFUfemQomqBA8Vq41jmM9DO1b/2f64BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796477815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
	b=Z8lh80QCZGpVKsuDhR/fz1GerXBKDH7HCv7NLrV2GokjRZx7LhAeFKsTJA1KT1ysGOo2
	 r0UdMItgi2zs7heW4wLFNNMDdoYzOExYbhFPWR2LZ1tCwik9YtDuuZE09Ssm9eq5GybhW
	 KTrKyZ/qT/xSbWIye9HmIe76fnWnYKzt191YYbsef3RnVnM7MPjSJOCzPd61hDvDXxURv
	 0LN8TkRHjusZ/ITZrxFWCi5MN+Vx1QVYuAnqF81fbhqrc0fk03dKbI0ESYTEsctWn4ujr
	 GAzBT+IApUYg2VCJd4dP9xPhlrdSZc6+qlxqemvP3CQoGSjH/xgzbxgu68Kk/hH5Cpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezKuUkg5;
	arc=fail smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828E9606A682
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 13:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828E9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezKuUkg5
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1739044d50.2
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 05:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796477814; cv=none;
        d=google.com; s=arc-20260327;
        b=pJvlMZjEQePCWXQJIlr3jtwXPSES265n1R6V4j9Cw55yZ6FH+WCIiXmW+SuF01nwcB
         MtCDfd54cpt3nTb75nwdZjplrAtLYZdXJK4jSQW9JSuOsZiekxSAwbqBKOpWpnUgJUZM
         3hoj9TEHpuQ4a7pNp4xuRrx4xw39TMhdhxBK4ejGALcb/PibtQtTrZ8iqhqn1q748pU7
         d87MbLT94YarTxAIkKK8X0/GlbcejkyRN5uPMEu233DYpmL/IcYsKVHBZfUzQ7JwzGQl
         wp0Phfa6gimijau/c8TlATBjpABSN3ZY05/Xif+MrNOuHeZG+hMQLRGxxGVuRq45aCqU
         enSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
        fh=NEXjxQLbEqeFlHpEQKeXiA7SAkZuQO9dT5d2pwIj5vk=;
        b=NGNwpns66t3snbQdq7hNCmaOjChHeZ6L23uZY7qKGoitl3HF6THsspULUkcnnU07MR
         AR/DeI17c8KDOlnQMV8PGv1Mj0IUDAVc46hE8VdLylqGdgedkRFXhS0OW0oOAgtXHb8D
         nWn1Blf34xKsoJI28FIec4+pLvO5UbFJ+Ohp6S76zc4S2GqvXicMPY/2bgRFni+H3sYD
         +haMXRKwIbpVynUXyYJ50IMSP5kKB3pyczmHUVV4EqTVvCFRP70sqBQlvMQTZ9WN/4nd
         EfTJcw0zdu4qEtTF8OEyeKPIC82rA6fmj2xNWPmNAzfzTFPQgSADZlRnzU8jYqBzj9Yq
         CbPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796477814; x=1797082614; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
        b=ezKuUkg5Ly1UZ/tGJKWI6uBC1u+4nKpxzHLZ5tBp4YXDquuZNmxzOEQGk3DfIkPhw7
         8/ONB/Jkx7AylsFIceABkAnyeTTWFhIxfdwyX9otUWINZDYoddTTqvwy+yFBqdPFNi2n
         Fpi0hWN0nELfCtGq9DIqTgLMZA2OBlm/15NpyU1bFCLHdEwUUJf9id3yebPRkq9XTgc/
         OQK3cn7vhV5Vh8WfoGYjFCgbjfh3D5dzavcq1tKmcsIq0aG0RELfPjHUE9v5tNr2O9TS
         LsqN+fa78a1VyPAQMaDBa7/dgw63GkFabHtSIywQmqqiY0inULqrLu+1Xl85jBNQeSro
         pDdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796477814; x=1797082614;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dw2JqX51F+sLzOFRgCKfvjEzu+QAtdw3zyAYHCa6MWE=;
        b=GYXy/yA+0xhVIHA6Aq/pz3VkF3+R/RWAuoRrjzAbfe1VceVXbNcViircapXf7D5Ahj
         KBWZzlJ+lkPvNW587G73k0nznDCzPtlI7rPBZfZ25keQnupUmzsVWPESFy6RGx1WJKSt
         KhMK1QVCb5rCPlUk8TosjrANofuKZXxoz5G2Mf9G2fknVIORa5akqj+5G+f8sK3g59ZP
         aSixWgVyctwBUKYVGaFxm5HmNMQv83Gp4Cw36y2oClpWLg26fceew9/sLYFWx41VrUeO
         mto4vQhLAi5iP/ElzbJG/3FrKNwTQALErFyTHr8i4LD+NmFiWtY5co51L40to3ACxvAg
         EYbw==
X-Gm-Message-State: AB4q+uHXnwnb3j35O/dUJvnX8duUqbJ91IK+xo3BCN0s1DlLsKxG8jFJ
	dhkDCtccchEwtQaiOt4MkXdNJiAIgkFZ5ZLIIOosjNWv0/r+UbIXDV/flcNkK0Ko30oVm8fuJvJ
	BtRHt9ORiEQyI2o/UA7yJGKLT9bptXrU=
X-Gm-Gg: AZFdTZf5n8lvsfIk2ErXQu4qg+NuB6JhFKATPHWzWq4R8HCABQBtn4veZYmHP5YqZ5N
	w5Kg1t3pTikMJEWgRjMERZc54TKsk5vJR1E5njK3eWF4/awdv6Oft2Bzy/EjMshKcZagNVO6L8G
	5jbps+KyuxPkFTgJN9wge2IU3uf4gyNtDdlg93bGyrUHM8hsUbitNEB0T4f2Jnu7hXaNW9K9cAV
	ZkTU90zo6uAkytzqA7eVIZAgNMzmIFgpcov2G86ND8O4ryrdtOJ3K/4c+sRki7C63OBLr3ZQWjm
	UFhT12cyv4BevG+jX3czf/xyTIzpEz6rCU3s/RYQF76g35OUiewNodmFRCKvkV0lUJ1tMzvdIK5
	Yt9eyU/Ci6jkDiOqNjasfyQurSB/+d6RR+Q==
X-Received: by 2002:a05:690e:168a:b0:67d:a676:2623 with SMTP id
 956f58d0204a3-67f7244f236mr2749890d50.98.1796477814604; Sat, 05 Dec 2026
 05:36:54 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 05:36:54 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <938c3025-deae-4fdd-a262-184052392f35@amd.com>
References: <938c3025-deae-4fdd-a262-184052392f35@amd.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 05:36:54 -0800
X-Gm-Features: Aa3M54pxFMhvfxMeODwUcHTGONrL12NknSRDPdvYmTUq056OkWoFNggvMU17Bu8
Message-ID: <CA+gYdc040oMOPWYFTsQUbjYW3fF0heE=d1oMxgcEbi0xOpFs-w@mail.gmail.com>
Subject: Re: [PATCH v4 2/5] ASoC: amd: yc: share the ACP6x DMIC board list
To: Vijendar Mukunda <vijendar.mukunda@amd.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mario Limonciello <superm1@kernel.org>, Venkata Prasad Potturu <venkataprasad.potturu@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vijendar,

Thanks for the careful review.  Let me explain why the check has to happen
before the PCI driver binds, because that is the part that makes the
placement look wrong.

acp6x_init() is not a passive step: it powers the block up, takes it out
of reset and selects the audio clock (ACP_CLKMUX_SEL = 3).  The damage to
HDA happens on the other end, when acp6x_deinit() runs from the runtime
suspend path and gates that same clock (ACP_CLKMUX_SEL = 0).  That is the
CORB timeout described in the cover letter.

The machine driver probes only after snd_acp6x_probe() has created the
platform devices, which is after acp6x_init().  A check placed in
acp6x_probe() would therefore run after the hardware has already been
touched, and returning -ENODEV there cannot undo it: the block stays
initialized and the next runtime suspend gates the shared clock anyway.
The bind decision is the only point where not touching the hardware at
all is still an option.

That is also why the table lives next to the device rather than next to
the card registration: it answers "does this board wire the DMIC path",
which is a platform property of the PCI function, not a decision about
which card to build.

Note that the final state of the series does not export anything: patch 3
evaluates the predicate once in snd_acp6x_probe() and passes a bool to the
machine device through platform data, so there is no cross-module export
left and the machine driver does not query the PCI driver at all.

If you would still prefer the policy to live in the machine driver, the
alternative is to keep the PCI driver from initializing until the machine
driver asks for it - a small power-up callback invoked from acp6x_probe()
once the board list matches.  That is a larger change (init timing, error
paths, PDM DMA dependency) and I would rather not fold it into this series
unless you think it is required.

Thanks,
MuXian
