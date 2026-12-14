Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262146;
	b=e/2BuvAwtG9gSau72wHNJXcLbhrHRCdpqRPBFdhkRfSE8bMIKOJ5l/cbVCqS5B2iBgoD
	 9dwujMOvcLxhkMzNhh1Ap5WsBy86xevVyvdPLI+cs94J/nwRouvnO7JmsvjsjS8wqKk5/
	 hw6isVn2dzLqhfcquUn1TnSp3TRaZKaqIZdQNuFSvpPS06kCrvo1Gi5afdeC94EMMGQZQ
	 aCbAFw44wN/UJrt3ztrieavXick5RFidQ9BG44cKnq2h8s8B1yvvxbVJe4qAcNywffvh1
	 X5bL6RdzrQSErZQNshTL1eUnFs7Q95x6baoCPjmaTsM7Ka2/dbbpNWgf2dPcWCUY/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
	b=pmiXJuZSzAa3Da5HM0pWXmdS7/KTYL3oeSosLmyO5Mpi9xvQOODYIdAcc+pH9IrGawPv
	 VvamBiFykXV7+Ek7oyzjkTRE4z60XSJei8ce7zRR4PTSJZd4wpujRi7fpE4MfQKsk0bhT
	 1Ahl7Z69DYI0Tlk4XvQlCqfgiDaFzYYhWL+Bxg2YGLFW5P5eVhbf8Yxr5SpqT1y0tGW9a
	 4Is/sZ3WizihGstUoBr0lI77Q3gn9EcE+0x1j+ClUuEtbsnegHjeTddxURESR8pGtiZvb
	 w19RD6kh7pBiSrmMy+bLr5aeZjGOuRFjDfQG1VfySoROodiiBGozTGMBn9/DolRlcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxQcnuFE;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B76606A329
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 15:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B76606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxQcnuFE
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1954402f8f.2
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 07:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262145; x=1797866945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
        b=sxQcnuFE2KNWU6sfQ7o5VCUNZwEwn3Mf4g7Vgm/yVmrErSzoLk2qNuj0f6EvXSxJSY
         DX5l3tnpY25dfPfmRdYnr3Kz+fwemS/gGeRiG6Wg3w8jyaWw504RoVsbEt0sfDiBJjQi
         0opcL/3pCVR10Jl0D23UhnjjRHCnWWH7S91FztXdLqHPqcO++x6Ym8PbxcIxEHQ9aNz9
         WAyh5vIKlntl1j8XrYiiG80h071dMsw5TXMfartgS4KGT3p//Td0Ssj3iDJ1PpmPejig
         3MdUWhcyzLM7f983SxDh088YcShDqXc8yCFoJb6fkmquHyk02M9f21LOD1O8URdx7jWc
         G7mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262145; x=1797866945;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G16HYiXiy13xRhEsLkxNl3cZyAxDm4VoDJBoRNbBl6Y=;
        b=04Av9TBvdsbjzRpLtAiECwqq6AEu0qkFlII9V5CRkkxyaB431Of88Sza9xGr0EPDki
         fUbF7jrS2/bKerKKgJ1kop9h05EgxwRh+jG92VxI9UWFFTZ2dEY9+QJZwDER56tZNT3X
         kAjMKjE1ujMaOTp3Q80bov15vx1r8+TwBMp/Hm3FTdqyo9AS3nFSsRKrBFOoyUratyOC
         CMpZmRorqUnCT932hG03YvDGqOehOTPZwvwF/3fyu6kdmA6jEa3od7ahDviq9KTDOLOD
         bYlZe2v4TLUX3r+U6EeMFRhQuk+oCgLAQ65JdGWnOtdF73GEWZLl+aqIftEY5p5qcNv3
         Ru5w==
X-Forwarded-Encrypted: i=1; AL+hErF2ARWkIvGY21BEJTRlGmHySZHl7p0cgGRNxfCTHlKLgt1R5WYoxdpQB59QL7nQ1ekWcLTyJqTdOC+VHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ofISWywbAOGXetHRCZ4Ks5iNghN4JJrv9w/AT47CYAaEyU72
	r1RyabAEBQbUh8FVDORN7JGO607bSqFuf3QXlB/1cw38e3FcoZaG8vgu
X-Gm-Gg: AZFdTZd+UHcsD7y0Oa4Bd/7djkLR4g3BimgL6+5ofg4/l6NksElTwbUDAKlr3yFpzfn
	T3xBMsTHEsrMmrfCfc2MFgY8bJeCaFyrMf4NVL1J3yT4SlnMKQphls8x4ECho3MnmudXtlp6S9z
	Hzewi+aWtVIMLzg7331Z744Llx96WD89yAMxIgwxRh0n+bq/KVkLD+Y7Wpi1X06YIaVmUoiosQG
	1g1+ITVnlqfxduxGWcFtI1qqcpVzVnL4xft1j/Z+NbbSHQMjomFw1+MykQka735my68Haz0DaOT
	k/ySD3/3wD80mXH6iSzAjcrYlXPYl2yZLkFLRa/3u8NiULpwPIY1m46E7Oz9jYYH4fxe0azasmg
	oOJh2fHXLQkiTq1mr5T/OYQJW1svAfRjPAWJiMLWibXOIqSiD1lf2YtlsVX7jYujqFPOdwV38L/
	Dh/UCnEStabW4iLbviLZv/0n5zu+tDrYR4uNfiMyemRaeSyNQemq2tQO+RUC+zZ8EcTuBP+i9NS
	+07Z29Rwl8PfqODmENWVw46tivrCu0ZS4hYstc+s+0zJMfXXKdzvCXnLVwc+SEkpqA4vritE/Wh
	BztWbkL0nIGkJYyCZJawpjKLez8KaghEZ1zse83MdqSE4ujCfzFYpCksF6rM
X-Received: by 2002:a05:6000:288a:b0:498:bc2a:8f31 with SMTP id ffacd0b85a97d-4e557c7fbd5mr11186944f8f.19.1797262144772;
        Mon, 14 Dec 2026 07:29:04 -0800 (PST)
Received: from [10.25.77.218] ([74.221.138.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm11085183f8f.5.2026.12.14.07.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:29:04 -0800 (PST)
Message-ID: <b0a0bb16-e6d7-4916-a958-757ca2bc7d52@gmail.com>
Date: Mon, 14 Dec 2026 17:29:02 +0200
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
To: Mark Brown <broonie@kernel.org>,
 Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
 <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
 <ayAB3ZP2qu7jsiwW@opensource.cirrus.com>
 <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <1fe88db1-d9ec-4806-91d9-ddd9ef3b5419@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/2026 5:10 PM, Mark Brown wrote:
> On Mon, Dec 14, 2026 at 02:49:01PM +0000, Charles Keepax wrote:
>> On Thu, Dec 10, 2026 at 03:56:27PM +0200, Laurentiu Mihalcea wrote:
>>> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
>>> +config SND_SOC_WM8962_IRQ
>>> +	bool "GPIO interrupt support for WM8962"
>>> +	depends on SND_SOC_WM8962 && GPIOLIB
>>> +	select GPIOLIB_IRQCHIP
>>> +	help
>>> +	  Say yes to enable GPIO interrupt support for the WM8962 codec.
> 
>> Apologies appreciate this is probably mostly my fault but I think
>> it's probably ok to not have an extra Kconfig here. I think the
>> other changes mean this is now basically a no-op if no one
>> requests an IRQ. And probably better to build a couple extra bits
>> in than have to worry about maintaining the driver with and
>> without the IRQ support.
> 
> Yes, that's probably sensible - I've already applied this based on your
> previous review, if someone could send a change to drop this that'd be
> good.  Not the end of the world if it stays.

I think we need the Kconfig though

the reason why I added it was because we need to guard the GPIO IRQ code
for the scenario in which GPIOLIB_IRQCHIP is disabled. If we don't then the
driver won't compile (because struct gpio_chip doesn't define the "irq" field).

What I've done initially was use GPIOLIB_IRQCHIP for the guard but then I realized
GPIOLIB_IRQCHIP is not user selectable so the WM8962 IRQ feature would never be
enabled unless some other driver would select GPIOLIB_IRQCHIP for us.

Another option was to make SND_SOC_WM8962 select it and drop the guard idea but
since we didn't do this for the GPIO support I wasn't sure we'd want to go down
that road
