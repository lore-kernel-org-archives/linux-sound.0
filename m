Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264733;
	b=rOLQy563gMwEdpMkiuwnuLNtsNg+ya6/YtkamOzeiJYemz7X4fFKS7UXET674chZVuuj
	 NiUqFpzx8fqRBUBQlI3vSpSnnBog54dLwIgOfJ1YReBZshRhIrDqGtCMiJOenfNGsVluN
	 TCCX+lSUDeVVeq3xTWaMeA8Hb8PbSaBM03BgpU9SCuwE5Ymf9+RZfXQAKHV3hXSYm4+rc
	 b8qyuHlc1LBZpKCLdSYoyS5pduwimVRKHuZYKXxBlKxJiun+HUmvpFsQ6ZJaFv4rZhKTX
	 ixKWscWDafrQPwDYVFWpnSbu0J9VXcfdG1+CHI5fQyc4pQyA05KW2UpuNWhpqy7EuxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
	b=s9zQGVlC1w6gNjQmipgFgIWyyb0axCbGc0vP40/Afr0yjRVwNZaK9jEqKLtCVgcGtT9j
	 p/8DGuz+yw1k/Z7ZeBPoM8zMktBp82TYwuBEftc8xcCasMLYoCLe1RfDdBY9qN7qjJbiV
	 hEsXHKnI/eUAEDpXEv6utW/h1Z0FQdAupdVEEaG48acWSLlBzNjgmsZ+AKU8CmMRzUxY6
	 RKelPRM/8zxWeunLJkzbZm2rtQZ8llJJkCmBFlc+8MMzVbWed2uy8Aa/daY2HlQqlSGp1
	 YcYgJGZtbzJopoaQDjsQB1bFPfjY8LwGnQXDz42yBa9X6qthTUNSeHtDKC4Lzi0v6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3012vRa;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CD5606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 16:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3012vRa
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so2048343e87.2
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 08:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264731; x=1797869531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
        b=C3012vRaM+nSoBfmVSsg14qPEALfLFJB8kwOTZYgZ0d3cnNx7sSYvlqCYHbYxkzvLr
         NCHgVNK/UoQAdUYRZyHGR4nsTiHNEMYJJv7SJ4ejSB0hY/PkC6MzrvuL8t/GjoRDY9BY
         +usddDRZ9fn1I+YFj4JnTSZqqrylucL1ml5cBE86cWU1opCYLe/14bsVJ56MIC5W+BNo
         +cHq0/Kn+sMNgARaXvhbAd1pKuWCNLwRwT5T7BbwlXROk/gZMryjbGIFU+3xN1G1axJs
         dlFtTQFywPRRj+zz7UIkn7ijZ+5bea931bihsapY2s70UB1dPFZKcVmDFCiuxvRFrhK3
         887w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264731; x=1797869531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9h10Fvy+pD6BhRb8YfVT+kH/0v7U7yf3Y0XPnE069OA=;
        b=O40Kej0rxYy3k7uLwxj39T/dxesUECipoob3QrZofxuuVB7W6AEvb8gIBT+SR2vH7N
         Pu3rBgHwO+puPt6r0JRhDyl7mzzGq22CbgHJU7FgdeAJsMF+y4KnHjGLeaIYB0L412kY
         bS0jEZ9Tnmr/KXdwnmFi6/1XHfHmAizouJk7j/9BJEPlTPyBinMYAjpLGIKfm8h25VsM
         3Jvw+KQz84by+sSKXExd5OA8I8gLCleIul907t1lH3krLVfcGXZe7zKgrfAOCueEfla2
         +tWiNJ2CmmdrEsZfZF+L4EG+ucC2wUG9UBr0r4iK6M/jZmZ8qukTUXN9iDyGUTL10elZ
         g+pw==
X-Forwarded-Encrypted: i=1; AL+hErFyw6p7v1/mnO7xskuf7DmYpWzzzvBnHTtoPViQrBDhyrUrEJxlb7a9X2VZHB7Jl/aXXxgPAX3BFX4dog==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0cfwFP3jrbXBJHufsTx3h/IN5XE1XjvjBhFFSYX9PjJCJIbO3
	Dd8q7JJcJS83eRK2f+yZSGYt1PXOjnIMKC9Zh20zkU3bPZd6vplqXUOSTka3wwDbWt8=
X-Gm-Gg: AZFdTZc6dLi3XLuoEwH8Y9iQlxm1eJ4GNTGgM7V55afOGsSoYzRWv+OAEGE66nKxYmQ
	5iAfCStDtkhfHV0Zdxnp8hLp/LR4WH41VIH2nVyLQbwBinSte5aZ2N1bXImAeitXoVrb4DfLxLc
	VceMdLiVin8fTPPhlcg69TLyRMrTK+Apsr/QDzQedAwjhjua7aGTQj25MUa/qYUm11jNjw01oh9
	he2oXERdLwDK7KiBNwpAGL2O0j5QGzsn25nHGuawAeOCILAZ11t3lTtfrwarvP0cG57dk5G3ZgZ
	CtX/3Oo7F/rHWxao4VeAXt05OL8MEIGo0JZFaaG28/ujAD9zQAheHwdnGQUX47oWj5tCAslFlfq
	9uwDHbJk/3BUtMjsshsY5sCiwx4gJ/UDYtw51CVNlqrZsJ4F9K5aEQa5/f0PVond+Mi67ik31LG
	StDZvOxs/PTqVBGvLg4V0E2es8/ns4yfzHX+8FUSCKYWtz0+JeQFUPHV40MU06dr1tQ1sHsJjZN
	Er6BNZRK+t7UUrKJ88hChYIOlEewe5E7HGBE4cufORsN6B+5lV3Zl/Ftlbuv5ifn4jvZcrd5esQ
	e/npELaEnpsoFmwuOoH2SgVWJ/uArRbwE+oklues3Di5qMr54+4S5C3m147ASV4=
X-Received: by 2002:a05:6000:4b10:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4e4e6c7ff66mr13189532f8f.14.1797264683006;
        Mon, 14 Dec 2026 08:11:23 -0800 (PST)
Received: from [10.25.209.85] ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm11293187f8f.9.2026.12.14.08.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:11:20 -0800 (PST)
Message-ID: <50393f8f-8eef-42b0-9765-d02caf9d0038@gmail.com>
Date: Mon, 14 Dec 2026 18:11:18 +0200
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
Subject: Re: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller
 support
To: Mark Brown <broonie@kernel.org>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
 <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
 <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
 <a1dc2470-bb83-4415-911c-92ce6e0ee79d@sirena.org.uk>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <a1dc2470-bb83-4415-911c-92ce6e0ee79d@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/2026 5:47 PM, Mark Brown wrote:
> On Mon, Dec 14, 2026 at 05:29:02PM +0200, Laurentiu Mihalcea wrote:
> 
>> I think we need the Kconfig though
> 
>> the reason why I added it was because we need to guard the GPIO IRQ code
>> for the scenario in which GPIOLIB_IRQCHIP is disabled. If we don't then the
>> driver won't compile (because struct gpio_chip doesn't define the "irq" field).
> 
>> What I've done initially was use GPIOLIB_IRQCHIP for the guard but then I realized
>> GPIOLIB_IRQCHIP is not user selectable so the WM8962 IRQ feature would never be
>> enabled unless some other driver would select GPIOLIB_IRQCHIP for us.
> 
>> Another option was to make SND_SOC_WM8962 select it and drop the guard idea but
>> since we didn't do this for the GPIO support I wasn't sure we'd want to go down
>> that road
> 
> Just select it, practically speaking nobody's going to care.  We don't
> select gpiolib since there's stubs for it.

ACK. In that case I think we'll also need to make SND_SOC_WM8962 depend on or
select GPIOLIB to satisfy GPIOLIB_IRQCHIP's dependency. Otherwise, from what
I've previously tested we'd get some Kconfig warnings during compilation:
"WARNING: unmet direct dependencies for GPIOLIB_IRQCHIP" (GPIOLIB was set to n,
GPIOLIB_IRQCHIP was selected by SND_SOC_WM8962).
