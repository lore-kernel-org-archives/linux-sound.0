Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408537;
	b=TvrEL8SxWudAV/4fSV/ioFUomWJWoHiC5l1SsE/Ebj2XIyJ6t2Hri6KACCx7OnSEDjxI
	 GBoJoXWhI/WH6akpu5dFj/gRERaY/R7D0XjDJkskr7mwcVwZQoDdSpE7weKDrhaXCp49S
	 uBCrA+6yWtL0Gzu6vEsU4NdxznbaVstY9nmwaUVNp5LssunWtED3E1IKnSNdnz5meeYIv
	 jnM0w337PlJgJRZSgTMsANovp2+Ty6vIUcKvGaw0kYT3Rh/HmCgJon13nHHPLA5m7FUpT
	 PmSjxuI6P6h959HWkawMRXUJpOjmWWRJA4p/4K95/EpC17+/8eHOioBhOpCDjj5GEsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408537;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UJTxzeEUgRurrMCMJOXBS8BfBfp1erz796HpklDpO3k=;
	b=QiCeJdm1ZuqECLSaSqwL1PSfPOvA+X4j5OYa/R8UW+Qc/c1yyt+Crqb8rYmPjnJcoYo7
	 0NRpbdfDt9lqhF3kmJVg0dUeWLVkOSkkjCqBnwvy8+RHHGaS2IiJc0Q+Ff4FcXjzKMKmM
	 hnlWAl50S3AZuuiD/E/0ZHqbIy1zc45eEkakL20N+XMA2muhMQmUdFzGiMmlpnkyruggH
	 l052p24Xu5O4jsKwsYFyJQF9flVthiG3kUnWqLIRp3QIwO5J8hYfOO171T4kBE8NLXA33
	 Ik5dG9WXv/spnM7nzHTmI4UUdotweZMNthhIgY5dvRaW2MKYusyENbZ2ZXxEcfaJQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UERR13Eg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50319606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UERR13Eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203D01F01571
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408537;
	bh=UJTxzeEUgRurrMCMJOXBS8BfBfp1erz796HpklDpO3k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UERR13Eg36dq9T1zBN/4EtF+ESmKj+yWedw6geoc9zpSgXpfaNbFn8qztFiAxLliV
	 rfUGw9maZ1DQiT0MgA6/wZiWVdHN3ISb/JQzZ+rSL47uE/ErlzabWUigOuQPINCYXl
	 iWxCbelHiAL/89bR7b+WUUBwd5JzJZGEsdqvgYiOPBh0B6NuxcD8BxQf6bJgknxUXF
	 w8QNU91Z0x845PcCFfKO4J0KKc9F/zGP+GFPeTR/hAJnkI0UjkjireXa2BD05sNjzw
	 jyi1mKxZbxpzEpFKz4LjiCbBP2ErZ505i1fMb/qJlfn9U+03N5AO3nMfJpQw3Fe6Sd
	 DdAof6YWdUHkQ==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso17974801fa.1
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 00:08:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFLqS4peEb+kim8hm8Y/V1NPGqXDB/bs2qMewP9oVXNNEmgF1ZdIOkPvFJfBK5f3x86edwEabo2MOVjzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqf6Ryw43Y5s01Xy6HWIJAHOZLcHrPtWKUE3IU1x6XQ3Bhht2
	OE2VrBEPIuhh1Ae7QnVwRUQxv6Rwr2q7v2CbJ473z1aFvC0y2fqY6I8ko7mV/459UkECQyF0+4E
	gWBqd/Gt5y8pxwv4UG+Zd/CmltsqIh38=
X-Received: by 2002:a05:651c:a202:10b0:3b0:3eee:1f41 with SMTP id
 38308e7fff4ca-3b9ca2c9ec9mr3982591fa.28.1797408535843; Wed, 16 Dec 2026
 00:08:55 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:08:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLmMaEXhRKSC9qkSE6OptBDFAyjmT7xos-dRz4cuDYwpZQ@mail.gmail.com>
X-Gm-Features: Aa3M54pL6eaJCYmDtoL3ogBY34MLS25pLj00WAprzhkWqFgf2gBkhvi_zWsx0Z4
Message-ID: <CAD++jLmMaEXhRKSC9qkSE6OptBDFAyjmT7xos-dRz4cuDYwpZQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] pinctrl: Fix firmware node reference count underflows
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
	Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	Herve Codina <herve.codina@bootlin.com>, Christophe Leroy <chleroy@kernel.org>, 
	David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Nikita Shubin <nikita.shubin@maquefel.me>, Bartosz Golaszewski <brgl@kernel.org>, 
	Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

oh there is a v3.

I ditched v2 and applied v3 instead.

Yours,
Linus Walleij
