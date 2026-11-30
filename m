Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054412;
	b=JBJ/bGKEXnQopiEhbBpxrbybb4tELahrRoW64S+wxAmmrBb+hvPBz/+gEI4NELE4XWbI
	 lGkC5e709HO/Jbxq8Scg6GS7lqxxaUX1KMTaa1rZrkoYxG8uRhNDSwkWfz8YdH3DkRWru
	 I4oATzlKQ25KZ1O5+ApaWgif64gZCwCpHVEjCGqy2mAm1fafUvonKLX+RTyWyrgHIonhX
	 0bACvi0cDG44aQAftZbRYjmhEFQv7k8MHElA+rDcZv/EA/GSpVTzStB/L+ZPliR235sfL
	 I0idjtM4ganyswS8ZH3I33XMDe8ssMv1M2FEn/Q7AwOTuBYJx96r7r++gh2nrRxUrMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054412;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LUZFisoqseWUMkIR6UdFUMXp9jSEEvuo5HtVO+2ivOY=;
	b=tdHASuRXr+ODtZiafboDX+Ob3zAyrJHrC/Ty3wH/Dq6lF13426P/Bmv/mVuxrTwSMf92
	 oyrxCD0GrAcFN2WhQenw5g3jqbcGoqA2irOO/5y8NZQLl0w2+93poPe4QWyg0mC5hw/H4
	 dWoB7JucXW47rP/OsocvPx5EFREU/MI6xOMUSZXImT5m8/gOEW44Qu1gFjAKdIHImI+W3
	 CQFZ3PPBFlPNsNaQxGkcTKwCPNcZqMRxprRSnbn5/QSxH6C0A5By9WOCpibFi/RFmeVL2
	 ZmybnuDNdN92m2ZIQELVnEuu6xGW+RLh7A1+GG/G8WIBI4wslaCcB0OYs4EHUju4NpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbfzzHXz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D134F606A338
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbfzzHXz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D2671F00898;
	Mon, 30 Nov 2026 16:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054412;
	bh=LUZFisoqseWUMkIR6UdFUMXp9jSEEvuo5HtVO+2ivOY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gbfzzHXzW/w8NWVLSnD306Qp6o9ReyY9eNXimUitjsalZQrkgSRdbtViCtlaluz3L
	 OpzmhOmy66zvtjUUlDUYNtCT3znFBqsvYv6ccATaLnxOoc1ocXeTzf4gOwBL4bJHz3
	 hJdvaPGX3w9fo7qFnfeaLCApYG8hdAhewso5Zs3zRTR30icA+WqmsBwnyD6bL0nuZm
	 QXusjwXDffdIxbiMRzOOKrTo0oN7cXdcZ/mSrCkkGGOwtEGOTU5CUJwCEG+z248jeA
	 5fnE9NpuXPKgI327rbI4imI+9R95nQOg7nhsoD0OMxH/hIaiZ7VwOMLKub9049NjFb
	 IqwXvcUOQ1rGw==
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: wm8994: do not free the mic detect IRQ when its
 request failed
From: Mark Brown <broonie@kernel.org>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Mark Brown <broonie@opensource.wolfsonmicro.com>, 
 Liam Girdwood <lrg@slimlogic.co.uk>, patches@opensource.cirrus.com, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261129-s2p-v07-v1-1-ed39c1bd86de@mbzuai.ac.ae>
References: <20261129-s2p-v07-v1-1-ed39c1bd86de@mbzuai.ac.ae>
Date: Mon, 30 Nov 2026 16:00:07 +0000
Message-Id: <179605440760.253439.3113018649605871178.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1023; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oso782Il/o7cfUtmr6Deq+U4pahnVCJImT+QkO7HmXk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ553YczPy25Cpft/DjMJ5pLFt3X6/sLbDS2CQb9C558
 v8yg9KyjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzk20NGhj29rSc+XhQ7xFjU
 neDl4HR7xTKRfMflfpMfePKLT/61w47hn2XDlv2HNnzaHOwgbJB3xUf8w8p3m5WYMtx2BU3hX3Q
 ljAsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> When request_threaded_irq() for the platform mic detect interrupt
> fails, wm8994_component_probe() only warns and keeps going with
> micdet_irq still set. The probe error path and the component remove
> then call free_irq() on an interrupt this driver never got, and the
> IRQ core warns "Trying to free already-free IRQ".

> @@ -4301,10 +4301,12 @@ static int wm8994_component_probe(struct snd_soc_component *component)
>  					wm8994_mic_irq, "Mic 1 detect",
>  					wm8994);
>  
> -		if (ret != 0)
> +		if (ret != 0) {
>  			dev_warn(component->dev,
>  				 "Failed to request Mic1 detect IRQ: %d\n",
>  				 ret);
> +			wm8994->micdet_irq = 0;

It's a bit more involved than this, this will avoid the issue on probe()
but on remove() if there's no micdet IRQ we'll try to free the internal
interrupt which we didn't request here.  You either need to stop that or
have the driver fall back to request the internal interrupt as well as
clearing midet_irq.

-- 
Mark Brown <broonie@kernel.org>
