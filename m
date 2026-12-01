Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164555;
	b=awjM/DnFFHKebXYDTSfYAA+F1ym+oofttfFd8y2e40SsoYd/wUaPTZI+ZV8s9RWOQVhU
	 yHbPXzC0z1hhDI5pFTGbgCNBUQxZsrsrjQAmNdM+syHNAEmH/f9ReqN3gjKUGtPgJdMR3
	 SQnv69ojm5ispWdDEZ6vKWlSKWce/MyU9inBauoTsyjd9jG0LhEfjBPwp2z7jf8JXOWlp
	 YgBd1D9b6fFs2jhCv63OFS9Ygn2BoHFUvX9h5jMkqs/vxpdwrr91ia1QyNXxMGZok/7ql
	 2sDsoT2BZACP+HBGkAmUtm69g8B9Gr2MFSni1AngXbs8ydCF+oC5b3IRsxFu24usE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W8uqrTqzipUAyJYrx8mfzg7xK0kLaRUr/8g53ITVbdA=;
	b=VbSOTWgICGGIoSZg8qx0coR1qbbs6Je3YU8wJAQ7EAxtCjkpKsybzHRSXw2ZsbsxcTb5
	 O7VvviGqdgB9I+N+P8T4wht5U3pS3sFOJfJwr8BnX3A6Ai3xax4pPLyG8ImIKD3PQuedg
	 RO6QPBB8RxQdgDKtaWvY2TpgJVh0dKwT/eiYcqlOV1Uwyy1tqLrmJAn4dn+W6qb1FAN+b
	 fBEbC/pHdFi1emGYmxfHIdKLTN4G+sLQcbPY1JIwgjNo5mseUxAGkE7m2IfId+hA6Bpo8
	 qocTP4roWuU1673+RVS7ut1x7IkoReGuwv6wuyizzTW7HSr7zK9gAAzSj0JjIqZZDkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yB6M5o43;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BAD606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yB6M5o43
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so127360615e9.2
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164554; x=1796769354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8uqrTqzipUAyJYrx8mfzg7xK0kLaRUr/8g53ITVbdA=;
        b=yB6M5o43fAQDDegXr0qn4Z1049odhr561ZiR0EWTSGQSSb2dsk16qOmUiVuS/qANDC
         Q6J2lvd7hzTjq/VsVaTF1Oz7Vbzzeod1dipi2fVZKDnbDUpSll3SJLvEa2ffNcc33/fE
         qvkv+vepOb9luHa+0e1fYpldWJ6dZZuSzHYdR2p+Ts/rG4kaiecJCIptPiAgvLQWw2LW
         iy6Z34MD93tkuuBmRahR6QaPDMGbrlUwMmgVXle0LOd6GxTqiTzNgiLeIisoQUtxxfYW
         qhLDnl/T8Mh678CLV4oVcarSjr/JIA7F3YpvP9nCg6Rpm4qO6RUPtEWjubLa1Y5+BYo2
         Vn7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164554; x=1796769354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8uqrTqzipUAyJYrx8mfzg7xK0kLaRUr/8g53ITVbdA=;
        b=XX77zKRYjjLYKww4XU6o8KbvqFinxvDPRa5N3+yXjjLo6CFTze0QgG1A31VjY21pjh
         vX4+wvoqSRTIlSiU9J/xjgDj9W2MFQpwOo+kh90RfrBEELe9Z+Sdhvrq1rgdw3nEmc+1
         6iV/zchCAzrpFZ/NFkFnUt6jT1FiuP/hiUWiHU7jJoaQAch5iCvs1BRBrqWe/2f3HJLX
         au8cFmmvboiOwSFyWe5Dj8y8DV0cNJQTb48vjszOb7teSo/M8bhNSTvBhYfAlZl234h4
         nq0nQedAj4RpPhotr8p6urU0+bKOFiJwkEYzKRRo6rNIkywmM4DIU9D16a9z+Zmkxca3
         utww==
X-Forwarded-Encrypted: i=1; AL+hErGQ9/eju99LwHsaqhJtRaRid/e0FsLzveHLopI8kw0iZOCRTdabTFxlzT33ym/nApizEkltrpQL18lbqQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8c9ITg2RvJ70jF67i80EQg30Pa6ixZAn4Z136U0odmTlBnDCfL
	QF9h808Q3YH2WqvMNYgKZ1tmkz6A5hgDtGx7CmsICyGwxTiCap2yuunc
X-Gm-Gg: AZFdTZcJHcBq6JYUMpsOmuczUSTvyjf2MHisUu3JSV3tKxlIDMPm7sBGAJbpEKG8d0a
	HYF+Q/bwOxpgGmuwem6j9tp0bfVDFm6p2mavnXC8y+7jYel/0RGqaMjH8ILfw+QIvsPNJ6FKF95
	Lr5aHCEuTeuHxfSS0ZPLdPEyM9MLesugP4nHEEQi54TIZx5MUgkh1qBYrVygRmRdmEt58giSasr
	cXff8kNHlpync86mMeIbfDKrhPIUf9vdBVntXsBrc9lVWIXBDSrw9oCRTwBQdtsflh3ylPrdpLk
	qO1NpKdKJRcocIsPzZQ0cX7Z1+/euPfo2ok0Glm/UgZAosjLkJ9B635RVEYDFDQcjy6onUmbP/+
	iaj//POwxZtJ0oJMKQDUKXUuzAAXnOKF77VQVqJCWUlwgm1YuQNKrAQafDfey7WUsO7bk3siDU3
	nz6ZvO5qjL7eVn/XHh8UnRlJTQ799yeliq9gpUPJ2PI0I/Dj4CZQcT4zZ8iEf3wPJNnaXTbUYs6
	bCxNDcCaaeLMOEkbZ/IZlkp4YCGpSoRUI76Y0T9YmdHdhBmhrulniJt2TALKKOf0EBcdUoMO1yI
	52tZA8DTSDlvFp3liSyH/rFzBY1a4ohSGb5VKyKtE7mZjGS/vXGL7ZVuw2qjT0rNGJDHC5se3HB
	YQGj05nq4SKpdlgjiDzhbhcB4wxSZOBwKNi79H9JP
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr732457745e9.9.1796164553660;
        Tue, 01 Dec 2026 14:35:53 -0800 (PST)
Received: from ?IPV6:2a02:2f00:10d:8e00:f464:a44a:1989:c4a1? ([2a02:2f00:10d:8e00:f464:a44a:1989:c4a1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1414264775e9.11.2026.12.01.14.35.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:35:53 -0800 (PST)
Message-ID: <7f7380a6-a05d-4857-9be7-f01b69cbdbe3@gmail.com>
Date: Wed, 2 Dec 2026 00:35:51 +0200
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
Subject: Re: [PATCH 2/3] ASoC: wm8962: add GPIO interrupt controller support
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com,
 cosmin.stoica@nxp.com, patches@opensource.cirrus.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127170039.663-1-laurentiumihalcea111@gmail.com>
 <20261127170039.663-3-laurentiumihalcea111@gmail.com>
 <aw1dQupJ/MdlTDkz@opensource.cirrus.com>
Content-Language: en-US
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
In-Reply-To: <aw1dQupJ/MdlTDkz@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 11/30/2026 1:25 PM, Charles Keepax wrote:
> On Fri, Nov 27, 2026 at 07:00:38PM +0200, Laurentiu Mihalcea wrote:
>> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
>>
>> The WM8962 codec provides two GPIO pins: GPIO5/GPIO6 which can act as
>> interrupt sources. Therefore, in the context of Linux, GPIO consumer
>> devices (e.g. in this case, the sound card), could make use of these two
>> pins to handle certain events (e.g. HP detection).
>>
>> Add support for this by modelling the WM8962 codec as a GPIO interrupt
>> controller.
>>
>> Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
>> ---
> Should this not have some sort of mechanism to enable/disable
> this functionality? This is a fairly old part presumably there
> are many systems that already exist, seems bold to assume all of
> them have connected those GPIOs in this way.


Hm, I think you've raised a very good concern. I think this feature already

depends on the fact that the user has chosen to configure GPIO5/GPIO6

as GPIO inputs (via gpio-cfg). Otherwise, I don't think they should be generating IRQs.


I'm basing this thought on two things:


1) This quote from the datasheet:


"""

GPIO5 and GPIO6 pins can be configured as GPIO inputs can be used to trigger an

Interrupt event.

"""


2) In our case, GPIO6 is configured as DMIC DATA input. So far, I don't remember

seeing any interrupts misfiring? Not sure if this point is valid though as I might

have just missed them?


That being said, I don't think having a mechanism to enable/disable this feature

would be a bad idea as it would give users more control and maybe protect us

against some weird configurations that would somehow end up triggering the

IRQs?


The way I see this being done at the moment is with the IRQ mask()/unmask()/bus_sync()

callbacks. If you're OK with this, I can try to implement this for V2.


Thanks!

