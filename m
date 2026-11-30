Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007849;
	b=GasuAFtAw5WICsLJpfNMVy7DTVtpT4Qkr46Qe4WFLEYXYaotqq7DuxVneCbPmORAHyCB
	 HsDAnHjoRRMzY/exm9yA4QRcw9o6VlU1UfwhAx5nsjw8JjSz5GdxiF0Z9XjZcZPD65fF8
	 uyPyXrORm4pv4nghMdX/2gOgDEfCmJilEc0L5/ku3q9ObEp3lMz2TSgrcke17aGsi1swL
	 QKi0127t4HzJEKHw+hsnmo3K4dkRuNe80Oazz1V8QyEC8ydagM381IWolOTnTQ193kw7b
	 b2IQDTmAcX1vvlbi4+XnGA4UQt4v1nDA9wt3ASYe0j3p0KwPDl0XHvkEsaF0DnRfD/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007849;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=h4ncqr2tzKLriB+MrydewJ/KZmSxIvhCfUvmVnG3hXI=;
	b=qLDNoM4RFYFtUWaxPKzioiPeWFFtA9rEBtibJEs9ynXvpGqUP9o2l1vYj+YYKom1ZK8F
	 aVD4UQKTYsG8JjdsElC1etQ1ggK0A/ZDAWT2MrHO1zBw9bS9mMDQs0uoIr5h7LSG4r9Tb
	 GBuk18uG2ULcnClbAA3AuNKazkmkLwFQdhgnkw8yRSCpV5y0SZ9J3TBNApGfHZZ1lbaPC
	 GAK3S2xxn7UTeoeaC0uNOf9knVNsE7nTuTWCfEQfQEiymKAgytS9RTzmvIpohpOOQm3Wn
	 kM75NZFomVhsn74HG+jx8VNG9bskjgf3JdqYyOHbcy7+C3uWTbNTpQ/vs5W7t3BlAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yJEsJuF8;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0F0606A31C;
	Mon, 30 Nov 2026 03:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0F0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yJEsJuF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=h4ncqr2tzKLriB+MrydewJ/KZmSxIvhCfUvmVnG3hXI=; b=yJEsJuF87/axMqQanykJswUveL
	2vGIdvhXIeQHpTn37Ph6SVawag7o1+9UxK694FSxS+ZbD7NN/9oR/SnE4mSum8hwEmr2VZ170tpXQ
	xzqMUWNHxVEnVg+VxyTOJ2n09bGN3yIsuEoQyX2qHOk5WCdyGG+dRxW1/bdixI3FlRQyuVA6W4A+r
	KeRoNNK4m9qOUwoAbkQmypmbWv2C3N6crbi8y2KYB85cClTI/Bqkl6CyJu4tXBuiDYxLrn2acIJ/p
	r92WrnnYs/Y+W2Sc6ePztI1zXjJ8SALiRtmtmWqOZPKP8ZQcrLgCgsz4zp89WGGLhjLes572R3uPP
	MQAE1FdA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrgU-000000033FG-1Ruu;
	Mon, 30 Nov 2026 03:04:06 +0000
Message-ID: <1e4547cd-79c6-4db0-ac5d-49491564d4a0@infradead.org>
Date: Sun, 29 Nov 2026 19:04:05 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Documentation: sound: fix "binded" typo in utimers.rst
To: prashant.aithal@gmail.com, tiwai@suse.com, perex@perex.cz
Cc: corbet@lwn.net, skhan@linuxfoundation.org, ivan.orlov0322@gmail.com,
 linux-sound@vger.kernel.org, linux-doc@vger.kernel.org
References: <CA+tAuhOUpc47+NrhND37GnKvH=zLDntWs4o3455u08-_98_Rwg@mail.gmail.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <CA+tAuhOUpc47+NrhND37GnKvH=zLDntWs4o3455u08-_98_Rwg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/29/26 4:17 PM, prashant.aithal@gmail.com wrote:
> The past tense of "bind" is "bound". Fix the typo in the
> userspace-driven timers documentation.
> 
> Signed-off-by: Prashant Aithal <prashant.aithal@gmail.com>

Acked-by: Randy Dunlap <rdunlap@infradead.org>

> ---
>  Documentation/sound/utimers.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
> index ec21567d3..c9280e972 100644
> --- a/Documentation/sound/utimers.rst
> +++ b/Documentation/sound/utimers.rst
> @@ -79,7 +79,7 @@ So, the example code for creating and triggering the
> timer would be:
> 
>      /*
>       * Now we want to trigger the timer. Callbacks of all of the
> -     * timer instances binded to this timer will be executed after
> +     * timer instances bound to this timer will be executed after
>       * this call.
>       */
>      ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);

-- 
~Randy
